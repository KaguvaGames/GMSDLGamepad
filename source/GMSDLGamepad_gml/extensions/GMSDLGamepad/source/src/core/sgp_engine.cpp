#include "sgp_core.h"

#include <SDL3/SDL.h>

#include <algorithm>
#include <cmath>

extern "C" void SDL_SetMainReady(void); // SDL_main.h, which would take over main()

namespace sgp
{

namespace
{

std::string g_error;
constexpr double kDeg = 180 / 3.14159265358979323846;
constexpr std::uint64_t kSecond = 1000000000ull;

Uint16 level16(double v) { return static_cast<Uint16>(std::lround(std::clamp(v, 0.0, 1.0) * 65535)); }
double unit16(Sint16 v) { return v < 0 ? v / 32768.0 : v / 32767.0; }
Uint32 rumbleTime(double seconds) { return seconds <= 0 ? 0xFFFF : static_cast<Uint32>(std::clamp(seconds * 1000, 1.0, 65535.0)); }
std::string text(const char* s) { return s ? s : ""; }

// SDL's checks must not stop the game with a message box or a question on the console
SDL_AssertState SDLCALL onAssert(const SDL_AssertData*, void*) { return SDL_ASSERTION_IGNORE; }

} // namespace

int fail(int code, std::string t)
{
    g_error = std::move(t);
    return code;
}
int failSdl(int code)
{
    const char* e = SDL_GetError();
    return fail(code, e && *e ? e : "SDL gave no reason");
}
int succeed()
{
    if (!g_error.empty())
        g_error.clear();
    return Ok;
}
const std::string& lastError() { return g_error; }

Engine& engine()
{
    static Engine e;
    return e;
}

int Pad::type() const
{
    const int t = gamepad ? SDL_GetGamepadType(gamepad) : 0;
    return t >= 0 && t <= 12 ? t : 0;
}

Motion* Pad::motionOf(int source)
{
    if (source < 0 || source > 2)
        return nullptr;
    if (source == 0 && !motion[0].hasGyro && !motion[0].hasAccel)
    {
        if (motion[2].hasGyro)
            return &motion[2];
        if (motion[1].hasGyro)
            return &motion[1];
    }
    return &motion[static_cast<std::size_t>(source)];
}

// ------------------------------------------------------------------------------------------------ start and end

void Engine::applyHints()
{
    const auto set = [](const char* name, const char* value) { SDL_SetHintWithPriority(name, value, SDL_HINT_DEFAULT); };
    const auto yes = [](bool b) { return b ? "1" : "0"; };
    set(SDL_HINT_NO_SIGNAL_HANDLERS, "1");
    set(SDL_HINT_JOYSTICK_ALLOW_BACKGROUND_EVENTS, "1");
    set(SDL_HINT_JOYSTICK_THREAD, "1"); // Windows: without a window of SDL's, unplugging is noticed on a thread
    set(SDL_HINT_AUTO_UPDATE_JOYSTICKS, "0");
    set(SDL_HINT_AUTO_UPDATE_SENSORS, "0");
    if (!opt.direct)
        set(SDL_HINT_JOYSTICK_HIDAPI, "0");
    set(SDL_HINT_JOYSTICK_HIDAPI_COMBINE_JOY_CONS, yes(opt.joyconPairs));
    set(SDL_HINT_JOYSTICK_HIDAPI_VERTICAL_JOY_CONS, yes(opt.joyconUpright));
    for (const char* led : {SDL_HINT_JOYSTICK_HIDAPI_PS5_PLAYER_LED, SDL_HINT_JOYSTICK_HIDAPI_SWITCH_PLAYER_LED, SDL_HINT_JOYSTICK_HIDAPI_XBOX_360_PLAYER_LED})
        set(led, yes(opt.playerLights));
    for (const auto& [name, value] : hints)
        SDL_SetHintWithPriority(name.c_str(), value.c_str(), SDL_HINT_OVERRIDE);
}

int Engine::init(const std::optional<Options>& o, std::function<void(const Event&)> cb)
{
    const Options before = opt;
    if (o)
        opt = *o;
    else if (!isReady)
        opt = {};
    opt.slots = std::clamp(opt.slots, 1, kMostSlots);
    callback = std::move(cb);
    if (isReady)
    {
        applyHints();
        for (auto& p : pads)
            if (p->slot >= opt.slots)
                giveSlot(*p, -1);
        if (opt.sensors != before.sensors)
            for (auto& p : pads)
                if (p->capabilities & (CapGyro | CapAccelerometer))
                    setSensors(*p, opt.sensors);
        if (opt.exclusive != before.exclusive)
            platformExclusive(opt.exclusive);
        if (opt.androidUsb != before.androidUsb)
            platformUsb(opt.androidUsb);
        if (opt.deviceGyro && !before.deviceGyro)
        {
            startDeviceGyro();
            for (auto& p : pads)
                refresh(*p);
        }
        return succeed();
    }

    SDL_SetAssertionHandler(onAssert, nullptr);
    if (!platformStart())
        return Failed;
    applyHints();
    if (opt.androidUsb)
        platformUsb(true);
    SDL_SetMainReady(); // iOS and Android: SDL expects to have started the app itself, and refuses otherwise
    if (!SDL_Init(SDL_INIT_GAMEPAD))
    {
        const int code = failSdl();
        platformStop();
        return code;
    }
#ifndef GMSDL_WEB
    SDL_InitSubSystem(SDL_INIT_HAPTIC); // no force feedback here is no reason to stop
#endif
    isReady = true;
    now = SDL_GetTicksNS();
    updates = 0;
    frame = 0;
    if (opt.deviceGyro)
        startDeviceGyro();
    platformExclusive(opt.exclusive);
    platformRunning();
    return succeed();
}

void Engine::startDeviceGyro()
{
    if (deviceGyro || !SDL_InitSubSystem(SDL_INIT_SENSOR))
        return;
    int n = 0;
    if (SDL_SensorID* ids = SDL_GetSensors(&n))
    {
        for (int i = 0; i < n; ++i)
        {
            const SDL_SensorType t = SDL_GetSensorTypeForID(ids[i]);
            if (t == SDL_SENSOR_GYRO && !deviceGyro)
                deviceGyro = SDL_OpenSensor(ids[i]);
            if (t == SDL_SENSOR_ACCEL && !deviceAccel)
                deviceAccel = SDL_OpenSensor(ids[i]);
        }
        SDL_free(ids);
    }
}

void Engine::shutdown()
{
    if (!isReady)
        return;
    callback = nullptr;
    while (!pads.empty())
    {
        Pad& p = *pads.back();
        p.calibration = nullptr;
        p.capture = nullptr;
        if (p.triggersTouched)
            triggerEffect(p, 2, {0x05});
        if (p.capabilities & CapRumble)
            SDL_RumbleJoystick(p.joystick, 0, 0, 0);
        if (p.capabilities & CapTriggerRumble)
            SDL_RumbleJoystickTriggers(p.joystick, 0, 0, 0);
        closeForce(p);
        if (p.gamepad)
            SDL_CloseGamepad(p.gamepad);
        SDL_CloseJoystick(p.joystick);
        pads.pop_back();
    }
    virtualClear();
    if (deviceGyro)
        SDL_CloseSensor(deviceGyro);
    if (deviceAccel)
        SDL_CloseSensor(deviceAccel);
    deviceGyro = deviceAccel = nullptr;
    SDL_Quit();
    platformStop();
    for (std::string& k : slotKeys)
        k.clear();
    edited.clear();
    isReady = false;
}

int Engine::setHint(const std::string& name, const std::string& value)
{
    if (name.empty())
        return fail(InvalidArgument, "a hint needs a name");
    hints[name] = value;
    if (isReady && !SDL_SetHintWithPriority(name.c_str(), value.c_str(), SDL_HINT_OVERRIDE))
        return failSdl();
    return succeed();
}

int Engine::setExclusive(bool on)
{
    opt.exclusive = on;
    if (isReady)
        platformExclusive(on);
    return succeed();
}

// ------------------------------------------------------------------------------------------------ finding

Pad* Engine::peek(double id)
{
    for (auto& p : pads)
        if (p->id == id)
            return p.get();
    return nullptr;
}

Pad* Engine::find(double id)
{
    Pad* p = peek(id);
    if (p)
        succeed();
    else if (!isReady)
        fail(NotInitialized, "sdl_gamepad_init first");
    else
        fail(InvalidPad, "no such controller: it was disconnected, or never there");
    return p;
}

Pad* Engine::inSlot(int slot)
{
    if (slot >= 0)
        for (auto& p : pads)
            if (p->slot == slot)
                return p.get();
    return nullptr;
}

// ------------------------------------------------------------------------------------------------ slots

void Engine::emit(int type, const Pad& p, int value)
{
    if (callback)
        callback({type, static_cast<double>(p.id), p.slot, value, p.power, p.name});
}

void Engine::giveSlot(Pad& p, int slot)
{
    const int before = p.slot;
    if (slot == before)
        return;
    p.slot = slot;
    if (slot >= 0)
        slotKeys[static_cast<std::size_t>(slot)] = p.key;
    SDL_SetJoystickPlayerIndex(p.joystick, slot);
    emit(EvSlotChanged, p, before);
}

int Engine::setSlot(Pad& p, int slot)
{
    if (slot < -1 || slot >= opt.slots)
        return fail(InvalidArgument, "slots go from 0 to " + std::to_string(opt.slots - 1) + ", or -1 for none");
    const int before = p.slot;
    Pad* other = inSlot(slot);
    if (other == &p)
        return succeed();
    if (other)
    {
        // SDL gives a player number to one controller at a time
        SDL_SetJoystickPlayerIndex(p.joystick, -1);
        giveSlot(*other, before);
    }
    giveSlot(p, slot);
    return succeed();
}

// ------------------------------------------------------------------------------------------------ connecting

void Engine::refreshPower(Pad& p)
{
    int percent = -1;
    const SDL_PowerState s = SDL_GetJoystickPowerInfo(p.joystick, &percent);
    p.power = s < 0 ? 0 : static_cast<int>(s);
    p.battery = percent;
}

void Engine::refresh(Pad& p)
{
    // A mapping knows the name of the model; a virtual controller has its own
    const char* name = p.gamepad && !p.isVirtual() ? SDL_GetGamepadName(p.gamepad) : SDL_GetJoystickName(p.joystick);
    p.name = text(name);
    const SDL_PropertiesID props = SDL_GetJoystickProperties(p.joystick);
    const auto has = [&](const char* k) { return SDL_GetBooleanProperty(props, k, false); };
    int c = p.capabilities & CapForceFeedback;
    c |= has(SDL_PROP_JOYSTICK_CAP_RUMBLE_BOOLEAN) ? CapRumble : 0;
    c |= has(SDL_PROP_JOYSTICK_CAP_TRIGGER_RUMBLE_BOOLEAN) ? CapTriggerRumble : 0;
    c |= has(SDL_PROP_JOYSTICK_CAP_RGB_LED_BOOLEAN) ? CapColorLight : 0;
    c |= has(SDL_PROP_JOYSTICK_CAP_MONO_LED_BOOLEAN) ? CapMonoLight : 0;
    c |= has(SDL_PROP_JOYSTICK_CAP_PLAYER_LED_BOOLEAN) ? CapPlayerLight : 0;
    if (p.gamepad)
    {
        static constexpr SDL_SensorType gyro[] = {SDL_SENSOR_GYRO, SDL_SENSOR_GYRO_L, SDL_SENSOR_GYRO_R};
        static constexpr SDL_SensorType accel[] = {SDL_SENSOR_ACCEL, SDL_SENSOR_ACCEL_L, SDL_SENSOR_ACCEL_R};
        for (std::size_t i = 0; i < 3; ++i)
        {
            Motion& m = p.motion[i];
            m.hasGyro = SDL_GamepadHasSensor(p.gamepad, gyro[i]);
            m.hasAccel = SDL_GamepadHasSensor(p.gamepad, accel[i]);
            m.rate = m.hasGyro ? SDL_GetGamepadSensorDataRate(p.gamepad, gyro[i]) : 0;
            c |= (m.hasGyro ? CapGyro : 0) | (m.hasAccel ? CapAccelerometer : 0);
        }
        if (!(c & CapGyro) && deviceGyro)
        {
            p.usesDeviceGyro = true;
            p.motion[0].hasGyro = true;
            p.motion[0].hasAccel = deviceAccel != nullptr;
            c |= CapGyro | (deviceAccel ? CapAccelerometer : 0);
        }
        p.touch.resize(static_cast<std::size_t>(std::max(0, SDL_GetNumGamepadTouchpads(p.gamepad))));
        for (std::size_t i = 0; i < p.touch.size(); ++i)
            p.touch[i].resize(static_cast<std::size_t>(std::max(0, SDL_GetNumGamepadTouchpadFingers(p.gamepad, static_cast<int>(i)))));
        c |= p.touch.empty() ? 0 : CapTouchpad;
        // Only SDL's own driver ('h' in the GUID) and virtual ones take the DualSense's packets
        const Uint8 driver = SDL_GetJoystickGUID(p.joystick).data[14];
        if (SDL_GetRealGamepadType(p.gamepad) == SDL_GAMEPAD_TYPE_PS5 && (driver == 'h' || driver == 'v'))
            c |= CapTriggerEffects;
    }
    p.capabilities = c;
}

void Engine::openGamepad(Pad& p)
{
    if (p.gamepad || !SDL_IsGamepad(p.id))
        return;
    p.gamepad = SDL_OpenGamepad(p.id);
    if (!p.gamepad)
        return;
    refresh(p);
    readHeld(p);
    if (opt.sensors && (p.capabilities & (CapGyro | CapAccelerometer)))
        setSensors(p, true);
}

// What is held already isn't a press, nor is it let go when another button gets its place
void Engine::readHeld(Pad& p)
{
    const std::uint32_t pressed = p.pressed, released = p.released;
    p.buttons = 0;
    if (!p.gamepad)
        return;
    for (int b = 0; b < SDL_GAMEPAD_BUTTON_COUNT && b < kLeftTrigger; ++b)
        if (SDL_GetGamepadButton(p.gamepad, static_cast<SDL_GamepadButton>(b)))
        {
            p.buttons |= 1u << b;
            p.since[static_cast<std::size_t>(b)] = now;
        }
    for (int a = 0; a < kAxes; ++a)
        axisMoved(p, a, SDL_GetGamepadAxis(p.gamepad, static_cast<SDL_GamepadAxis>(a)), now);
    p.pressed = pressed;
    p.released = released;
}

void Engine::add(SDL_JoystickID id)
{
    if (peek(id))
        return;
    SDL_Joystick* j = SDL_OpenJoystick(id);
    if (!j)
        return; // gone again already, or the system doesn't let us
    auto made = std::make_unique<Pad>();
    Pad& p = *made;
    p.id = id;
    p.joystick = j;
    p.key = guidOf(p) + "/" + text(SDL_GetJoystickSerial(j));
    pads.push_back(std::move(made));

    refresh(p);
#ifndef GMSDL_WEB
    // Motors that pull and push, not just rumble
    if (!SDL_IsJoystickVirtual(id) && SDL_IsJoystickHaptic(j))
        if (SDL_Haptic* h = SDL_OpenHapticFromJoystick(j))
        {
            constexpr Uint32 forces = SDL_HAPTIC_CONSTANT | SDL_HAPTIC_SPRING | SDL_HAPTIC_DAMPER | SDL_HAPTIC_INERTIA | SDL_HAPTIC_FRICTION | SDL_HAPTIC_RAMP;
            if (SDL_GetHapticFeatures(h) & forces)
                p.capabilities |= CapForceFeedback;
            SDL_CloseHaptic(h);
        }
#endif
    refreshPower(p);
    openGamepad(p);

    // The slot this controller had, if it is free, else the first free one
    int slot = -1;
    for (int i = 0; i < opt.slots && slot < 0; ++i)
        if (!inSlot(i) && slotKeys[static_cast<std::size_t>(i)] == p.key)
            slot = i;
    if (opt.autoSlots)
        for (int i = 0; i < opt.slots && slot < 0; ++i)
            if (!inSlot(i))
                slot = i;
    p.slot = slot;
    if (slot >= 0)
        slotKeys[static_cast<std::size_t>(slot)] = p.key;
    SDL_SetJoystickPlayerIndex(j, slot);
    emit(EvConnected, p);
}

void Engine::remove(SDL_JoystickID id)
{
    for (std::size_t i = 0; i < pads.size(); ++i)
    {
        Pad& p = *pads[i];
        if (p.id != id)
            continue;
        if (p.calibration)
        {
            auto cb = std::move(p.calibration);
            cb({Disconnected, "the controller was disconnected", static_cast<double>(p.id), {}, 0, 0});
        }
        if (p.capture)
            finishCapture(p, {Disconnected, "the controller was disconnected", static_cast<double>(p.id), "", ""});
        closeForce(p);
        if (p.gamepad)
            SDL_CloseGamepad(p.gamepad);
        SDL_CloseJoystick(p.joystick);
        const std::unique_ptr<Pad> gone = std::move(pads[i]);
        pads.erase(pads.begin() + static_cast<std::ptrdiff_t>(i));
        emit(EvDisconnected, *gone);
        return;
    }
}

// ------------------------------------------------------------------------------------------------ each step

void Engine::button(Pad& p, int b, bool down, std::uint64_t time)
{
    const std::uint32_t bit = 1u << b;
    if (down == ((p.buttons & bit) != 0))
        return;
    if (down)
    {
        p.buttons |= bit;
        p.pressed |= bit;
        p.since[static_cast<std::size_t>(b)] = time;
    }
    else
    {
        p.buttons &= ~bit;
        p.released |= bit;
    }
}

void Engine::axisMoved(Pad& p, int axis, Sint16 value, std::uint64_t time)
{
    const double v = unit16(value);
    p.axes[static_cast<std::size_t>(axis)] = v;
    if (axis < SDL_GAMEPAD_AXIS_LEFT_TRIGGER)
        return;
    const int b = kLeftTrigger + axis - SDL_GAMEPAD_AXIS_LEFT_TRIGGER;
    const bool down = (p.buttons >> b) & 1;
    if (!down && v >= p.triggerPoint)
        button(p, b, true, time);
    else if (down && v < p.triggerPoint * 0.85)
        button(p, b, false, time);
}

void Engine::sensor(Pad& p, int type, const float* d, std::uint64_t time)
{
    const bool gyro = type == SDL_SENSOR_GYRO || type == SDL_SENSOR_GYRO_L || type == SDL_SENSOR_GYRO_R;
    const std::size_t which = type == SDL_SENSOR_GYRO_L || type == SDL_SENSOR_ACCEL_L ? 1 : type == SDL_SENSOR_GYRO_R || type == SDL_SENSOR_ACCEL_R ? 2 : 0;
    Motion& m = p.motion[which];
    if (!gyro)
    {
        m.accel({d[0], d[1], d[2]});
        return;
    }
    // The controller's own clock; after a gap, or when it has none, its usual rate
    double dt = 0;
    if (m.lastTime)
    {
        dt = time > m.lastTime ? static_cast<double>(time - m.lastTime) / kSecond : 0;
        if (dt <= 0 || dt > 0.1)
            dt = m.rate > 1 ? 1 / m.rate : 1.0 / 250;
    }
    m.lastTime = time ? time : 1;
    m.gyro({d[0] * kDeg, d[1] * kDeg, d[2] * kDeg}, dt, p.motionOf(p.aim.source) == &m ? &p.aim : nullptr);
}

void Engine::deviceSensor(const SDL_SensorEvent& e)
{
    const bool gyro = deviceGyro && e.which == SDL_GetSensorID(deviceGyro);
    if (!gyro && !(deviceAccel && e.which == SDL_GetSensorID(deviceAccel)))
        return;
    // A phone or handheld: from the screen's axes to those of a controller held the same way
    float x = e.data[0], y = e.data[1];
    for (int t = platformTurn(); t > 0; --t)
    {
        const float old = x;
        x = -y;
        y = old;
    }
    const float d[3] = {x, e.data[2], -y};
    for (auto& p : pads)
        if (p->usesDeviceGyro && p->sensorsOn)
            sensor(*p, gyro ? SDL_SENSOR_GYRO : SDL_SENSOR_ACCEL, d, e.sensor_timestamp);
}

void Engine::event(const SDL_Event& e)
{
    switch (e.type)
    {
    case SDL_EVENT_JOYSTICK_ADDED: add(e.jdevice.which); break;
    case SDL_EVENT_JOYSTICK_REMOVED: remove(e.jdevice.which); break;
    case SDL_EVENT_GAMEPAD_ADDED:
        // A joystick that got a mapping later (sdl_gamepad_add_mappings, sdl_gamepad_bind)
        if (Pad* p = peek(e.gdevice.which); p && (!p->gamepad || p->mappedLate))
        {
            openGamepad(*p);
            p->mappedLate = false;
            if (p->gamepad)
                emit(EvRemapped, *p);
        }
        break;
    case SDL_EVENT_GAMEPAD_REMAPPED:
        if (Pad* p = peek(e.gdevice.which))
        {
            refresh(*p);
            readHeld(*p);
            emit(EvRemapped, *p);
        }
        break;
    case SDL_EVENT_JOYSTICK_BATTERY_UPDATED:
        if (Pad* p = peek(e.jbattery.which))
        {
            const int battery = p->battery, power = p->power;
            refreshPower(*p);
            if (battery != p->battery || power != p->power)
                emit(EvBattery, *p, p->battery);
        }
        break;
    case SDL_EVENT_JOYSTICK_BUTTON_DOWN:
        if (Pad* p = peek(e.jbutton.which))
            p->rawPressed = true;
        break;
    case SDL_EVENT_GAMEPAD_BUTTON_DOWN:
    case SDL_EVENT_GAMEPAD_BUTTON_UP:
        if (Pad* p = peek(e.gbutton.which); p && e.gbutton.button < kLeftTrigger)
            button(*p, e.gbutton.button, e.gbutton.down, e.gbutton.timestamp);
        break;
    case SDL_EVENT_GAMEPAD_AXIS_MOTION:
        if (Pad* p = peek(e.gaxis.which); p && e.gaxis.axis < kAxes)
            axisMoved(*p, e.gaxis.axis, e.gaxis.value, e.gaxis.timestamp);
        break;
    case SDL_EVENT_GAMEPAD_SENSOR_UPDATE:
        if (Pad* p = peek(e.gsensor.which); p && p->sensorsOn)
            sensor(*p, e.gsensor.sensor, e.gsensor.data, e.gsensor.sensor_timestamp);
        break;
    case SDL_EVENT_SENSOR_UPDATE: deviceSensor(e.sensor); break;
    default: break;
    }
}

int Engine::update()
{
    if (!isReady)
        return fail(NotInitialized, "sdl_gamepad_init first");
    ++updates;
    for (auto& p : pads)
    {
        p->pressed = p->released = 0;
        p->rawPressed = false;
        for (Motion& m : p->motion)
            m.beginUpdate();
    }
    platformUpdate();
    SDL_UpdateGamepads();
    if (deviceGyro || deviceAccel)
        SDL_UpdateSensors();
    const std::uint64_t time = SDL_GetTicksNS();
    frame = static_cast<double>(time - now) / kSecond;
    now = time;

    SDL_Event events[64];
    for (int n; (n = SDL_PeepEvents(events, 64, SDL_GETEVENT, SDL_EVENT_FIRST, SDL_EVENT_LAST)) > 0;)
        for (int i = 0; i < n; ++i)
            event(events[i]);

    for (auto& owned : pads)
    {
        Pad& p = *owned;
        for (std::size_t t = 0; t < p.touch.size(); ++t)
            for (std::size_t f = 0; f < p.touch[t].size(); ++f)
            {
                Touch& old = p.touch[t][f];
                Touch fresh;
                float x = 0, y = 0, pressure = 0;
                SDL_GetGamepadTouchpadFinger(p.gamepad, static_cast<int>(t), static_cast<int>(f), &fresh.down, &x, &y, &pressure);
                fresh.x = x;
                fresh.y = y;
                fresh.pressure = pressure;
                if (fresh.down && old.down)
                {
                    fresh.dx = fresh.x - old.x;
                    fresh.dy = fresh.y - old.y;
                }
                old = fresh;
            }
        // SDL ends every rumble after 65 seconds
        if (p.rumbleAgain && now > p.rumbleAgain)
            rumble(p, p.rumbleLow, p.rumbleHigh, 0);
        if (p.triggersAgain && now > p.triggersAgain)
            rumbleTriggers(p, p.rumbleLeft, p.rumbleRight, 0);
        if (p.calibration)
            checkCalibration(p);
        if (p.capture)
            checkCapture(p);
    }
    succeed();
    return static_cast<int>(pads.size());
}

double Engine::axis(const Pad& p, int axis) const
{
    if (axis < 0 || axis >= kAxes)
        return 0;
    const double v = p.axes[static_cast<std::size_t>(axis)];
    if (axis >= SDL_GAMEPAD_AXIS_LEFT_TRIGGER)
        return v <= p.deadTrigger ? 0 : std::min(1.0, (v - p.deadTrigger) / (1 - p.deadTrigger));
    const std::size_t first = axis < 2 ? 0 : 2;
    const double length = std::hypot(p.axes[first], p.axes[first + 1]);
    if (length <= p.deadStick || length <= 0)
        return 0;
    return v / length * std::min(1.0, (length - p.deadStick) / (p.deadOuter - p.deadStick));
}

// ------------------------------------------------------------------------------------------------ motion

int Engine::setSensors(Pad& p, bool on)
{
    if (!(p.capabilities & (CapGyro | CapAccelerometer)))
        return fail(Unsupported, "this controller has no gyro and no accelerometer");
    if (!p.usesDeviceGyro)
    {
        bool worked = false;
        for (const SDL_SensorType t : {SDL_SENSOR_GYRO, SDL_SENSOR_ACCEL, SDL_SENSOR_GYRO_L, SDL_SENSOR_ACCEL_L, SDL_SENSOR_GYRO_R, SDL_SENSOR_ACCEL_R})
            if (SDL_GamepadHasSensor(p.gamepad, t))
                worked = SDL_SetGamepadSensorEnabled(p.gamepad, t, on) || worked;
        if (!worked)
            return failSdl();
    }
    p.sensorsOn = on;
    if (!on)
        for (Motion& m : p.motion)
        {
            m.lastTime = 0;
            m.beginUpdate();
        }
    return succeed();
}

int Engine::calibrate(Pad& p, double seconds, std::function<void(const CalibrationResult&)> cb)
{
    if (!(p.capabilities & CapGyro))
        return fail(Unsupported, "this controller has no gyro");
    if (p.calibration)
        return fail(Busy, "this controller is being calibrated already");
    if (!(seconds > 0) || seconds > 60)
        return fail(InvalidArgument, "seconds must be more than 0 and at most 60");
    if (!p.sensorsOn)
        if (const int e = setSensors(p, true))
            return e;
    p.calibration = std::move(cb);
    p.calibrationEnd = now + static_cast<std::uint64_t>((seconds * 2 + 2) * kSecond);
    for (Motion& m : p.motion)
        if (m.hasGyro)
            m.startCalibration(seconds);
    return succeed();
}

void Engine::checkCalibration(Pad& p)
{
    CalibrationResult r{Ok, "", static_cast<double>(p.id), {}, 0, 0};
    bool done = true;
    for (Motion& m : p.motion)
    {
        if (!m.hasGyro)
            continue;
        const int s = m.calibrationState();
        if (s < 0)
        {
            r.error = Moving;
            r.message = "the controller moved: put it on a table and try again";
            break;
        }
        done = done && s == 1;
    }
    if (r.error == Ok && !done)
    {
        if (now < p.calibrationEnd)
            return;
        r.error = Failed;
        r.message = "the gyro sent too few readings";
    }
    if (r.error == Ok)
        if (const Motion* m = p.motionOf(0))
        {
            r.offset = m->offset;
            r.noise = m->calNoise;
            r.samples = m->calCount;
        }
    for (Motion& m : p.motion)
        m.stopCalibration();
    auto cb = std::move(p.calibration);
    p.calibration = nullptr;
    cb(r);
}

int Engine::cancelCalibration(Pad& p)
{
    if (!p.calibration)
        return fail(InvalidArgument, "this controller isn't being calibrated");
    for (Motion& m : p.motion)
        m.stopCalibration();
    auto cb = std::move(p.calibration);
    p.calibration = nullptr;
    cb({Cancelled, "cancelled", static_cast<double>(p.id), {}, 0, 0});
    return succeed();
}

double Engine::flickStick(Pad& p, int side, double seconds)
{
    Pad::Flick& f = p.flick[side ? 1 : 0];
    if (f.update == updates)
        return f.value;
    if (f.update + 1 != updates)
        f = {}; // not used for a while
    f.update = updates;
    f.value = 0;
    const std::size_t a = side ? 2 : 0;
    const double x = p.axes[a], y = p.axes[a + 1], length = std::hypot(x, y);
    const double angle = std::atan2(x, -y) * kDeg; // 0 = pushed up, + = to the right
    if (!f.out && length >= 0.9)
    {
        f.out = true;
        f.angle = angle;
        f.total = angle;
        f.left = angle;
        f.time = 0;
    }
    else if (f.out && length < 0.75)
        f.out = false;
    else if (f.out)
    {
        double moved = angle - f.angle;
        moved -= 360 * std::round(moved / 360);
        f.angle = angle;
        f.value += moved;
    }
    if (f.left != 0)
    {
        // Fast at first, then slower; what was begun is finished even when the stick is let go
        f.time += frame;
        const double t = seconds > 0 ? std::min(1.0, f.time / seconds) : 1;
        const double left = f.total * (1 - t) * (1 - t);
        f.value += f.left - left;
        f.left = t >= 1 ? 0 : left;
    }
    return f.value;
}

// ------------------------------------------------------------------------------------------------ rumble and lights

int Engine::rumble(Pad& p, double low, double high, double seconds)
{
    if (!SDL_RumbleJoystick(p.joystick, level16(low), level16(high), rumbleTime(seconds)))
        return failSdl(p.capabilities & CapRumble ? Failed : Unsupported);
    p.rumbleLow = low;
    p.rumbleHigh = high;
    p.rumbleAgain = seconds <= 0 && (low > 0 || high > 0) ? now + 30 * kSecond : 0;
    return succeed();
}

int Engine::rumbleTriggers(Pad& p, double left, double right, double seconds)
{
    if (!SDL_RumbleJoystickTriggers(p.joystick, level16(left), level16(right), rumbleTime(seconds)))
        return failSdl(p.capabilities & CapTriggerRumble ? Failed : Unsupported);
    p.rumbleLeft = left;
    p.rumbleRight = right;
    p.triggersAgain = seconds <= 0 && (left > 0 || right > 0) ? now + 30 * kSecond : 0;
    return succeed();
}

int Engine::setLight(Pad& p, int r, int g, int b)
{
    if (!(p.capabilities & (CapColorLight | CapMonoLight)))
        return fail(Unsupported, "this controller has no light that can be set");
    if (!SDL_SetJoystickLED(p.joystick, static_cast<Uint8>(r), static_cast<Uint8>(g), static_cast<Uint8>(b)))
        return failSdl();
    return succeed();
}

// The DualSense's own packet (DS5EffectsState_t in SDL_hidapi_ps5.c): bits say which parts of it count
int Engine::sendDualSense(Pad& p, const std::array<Uint8, 47>& packet)
{
    if (!(p.capabilities & CapTriggerEffects))
        return fail(Unsupported, "only a DualSense that the extension talks to directly can do this");
    if (!SDL_SendJoystickEffect(p.joystick, packet.data(), static_cast<int>(packet.size())))
        return failSdl();
    return succeed();
}

int Engine::setPlayerLights(Pad& p, int mask)
{
    if (mask < -1 || mask > 31)
        return fail(InvalidArgument, "lights go from 0 to 31, or -1 for the slot's");
    if (mask < 0)
    {
        if (!(p.capabilities & CapTriggerEffects))
            return fail(Unsupported, "only a DualSense that the extension talks to directly can do this");
        SDL_SetJoystickPlayerIndex(p.joystick, -1);
        SDL_SetJoystickPlayerIndex(p.joystick, p.slot);
        return succeed();
    }
    std::array<Uint8, 47> packet{};
    packet[1] = 0x10;
    packet[43] = static_cast<Uint8>(mask | 0x20); // 0x20: at once, without fading in
    return sendDualSense(p, packet);
}

int Engine::setMicrophoneLight(Pad& p, int mode)
{
    if (mode < 0 || mode > 2)
        return fail(InvalidArgument, "mode is 0 (off), 1 (on) or 2 (breathing)");
    std::array<Uint8, 47> packet{};
    packet[1] = 0x01;
    packet[8] = static_cast<Uint8>(mode);
    return sendDualSense(p, packet);
}

int Engine::triggerEffect(Pad& p, int side, const std::array<Uint8, 11>& effect)
{
    if (side < 0 || side > 2)
        return fail(InvalidArgument, "side is a SdlGamepadSide: 0 left, 1 right, 2 both");
    std::array<Uint8, 47> packet{};
    if (side != 0)
    {
        packet[0] |= 0x04;
        std::copy(effect.begin(), effect.end(), packet.begin() + 10);
    }
    if (side != 1)
    {
        packet[0] |= 0x08;
        std::copy(effect.begin(), effect.end(), packet.begin() + 21);
    }
    const int e = sendDualSense(p, packet);
    if (e == Ok)
        p.triggersTouched = true;
    return e;
}

// ------------------------------------------------------------------------------------------------ force feedback

bool Engine::forceReady(Pad& p)
{
    if (!(p.capabilities & CapForceFeedback))
    {
        fail(Unsupported, "this controller has no force feedback");
        return false;
    }
#ifndef GMSDL_WEB
    if (!p.haptic)
        p.haptic = SDL_OpenHapticFromJoystick(p.joystick);
#endif
    if (!p.haptic)
        failSdl();
    return p.haptic != nullptr;
}

void Engine::closeForce(Pad& p)
{
#ifndef GMSDL_WEB
    if (p.haptic)
        SDL_CloseHaptic(p.haptic);
#endif
    p.haptic = nullptr;
    p.forces.clear();
}

// ------------------------------------------------------------------------------------------------ mappings

std::string Engine::guidOf(const Pad& p)
{
    char s[33];
    SDL_GUIDToString(SDL_GetJoystickGUID(p.joystick), s, sizeof(s));
    return s;
}

int Engine::addMappings(std::string_view all)
{
    if (!isReady)
        return fail(NotInitialized, "sdl_gamepad_init first");
    if (all.empty())
        return fail(InvalidArgument, "no text");
    // Lines that came from sdl_gamepad_export_mappings belong to the next export too
    if (all.substr(0, 14) == "# sdl_gamepad_")
        for (std::size_t at = 0; at < all.size();)
        {
            const std::size_t end = std::min(all.find('\n', at), all.size());
            std::string line(all.substr(at, end - at));
            at = end + 1;
            while (!line.empty() && (line.back() == '\r' || line.back() == ' '))
                line.pop_back();
            if (line.size() <= 33 || line[0] == '#' || line[32] != ',')
                continue;
            const std::string guid = line.substr(0, 32);
            if (edited.find(guid) == edited.end())
            {
                char* m = SDL_GetGamepadMappingForGUID(SDL_StringToGUID(guid.c_str()));
                edited[guid].normal = text(m);
                SDL_free(m);
            }
            edited[guid].now = line;
        }
    const int n = SDL_AddGamepadMappingsFromIO(SDL_IOFromConstMem(all.data(), all.size()), true);
    if (n < 0)
        return failSdl();
    succeed();
    return n;
}

std::string Engine::mapping(Pad& p)
{
    if (!p.gamepad)
        return "";
    char* m = SDL_GetGamepadMapping(p.gamepad);
    std::string s = text(m);
    SDL_free(m);
    return s;
}

std::string Engine::emptyMapping(const Pad& p)
{
    std::string name = p.name.empty() ? "Controller" : p.name;
    std::replace(name.begin(), name.end(), ',', ' ');
    return guidOf(p) + "," + name + ",platform:" + SDL_GetPlatform() + ",";
}

int Engine::applyMapping(Pad& p, const std::string& t)
{
    if (!SDL_SetGamepadMapping(p.id, t.c_str()))
        return failSdl(InvalidArgument);
    if (!p.gamepad)
    {
        openGamepad(p);
        p.mappedLate = p.gamepad != nullptr; // its event comes with the next update
    }
    // Buttons that no longer exist would stay down for ever
    readHeld(p);
    return Ok;
}

int Engine::setMapping(Pad& p, std::string_view t)
{
    const std::string guid = guidOf(p);
    const auto found = edited.find(guid);
    if (t.empty())
    {
        if (found == edited.end())
            return succeed();
        const std::string normal = found->second.normal;
        if (const int e = applyMapping(p, normal.empty() ? emptyMapping(p) : normal))
            return e;
        edited.erase(guid);
        return succeed();
    }
    std::string s(t);
    const std::size_t one = s.find(','), two = one == std::string::npos ? one : s.find(',', one + 1);
    if (two == std::string::npos || s.find('\n') != std::string::npos || s.find(':', two) == std::string::npos)
        return fail(InvalidArgument, "a mapping is one line: guid,name,target:source,target:source,...");
    const std::string before = found == edited.end() ? mapping(p) : found->second.normal;
    s = mappingByPlace(guid + s.substr(one)); // it counts for this controller, whatever it says
    if (const int e = applyMapping(p, s))
        return e;
    edited[guid] = {before, s};
    return succeed();
}

std::string Engine::exportMappings() const
{
    if (edited.empty())
        return "";
    std::string s = "# sdl_gamepad_export_mappings\n";
    for (const auto& [guid, e] : edited)
        s += e.now + "\n";
    return s;
}

int Engine::bind(Pad& p, const std::string& target, const std::string& source)
{
    if (!validTarget(target))
        return fail(InvalidArgument, "no such target: \"" + target + "\"");
    if (!source.empty() && !validSource(source))
        return fail(InvalidArgument, "no such source: \"" + source + "\"");
    const std::string m = mapping(p);
    return setMapping(p, editMapping(m.empty() ? emptyMapping(p) : m, target, source));
}

std::string Engine::binding(Pad& p, const std::string& target) { return readMapping(mapping(p), target); }

int Engine::capture(Pad& p, double seconds, std::function<void(const CaptureResult&)> cb)
{
    if (p.capture)
        return fail(Busy, "already waiting for a button of this controller");
    if (!(seconds >= 0))
        return fail(InvalidArgument, "seconds must be 0 or more");
    p.capture = std::move(cb);
    p.captureEnd = seconds > 0 ? now + static_cast<std::uint64_t>(std::min(seconds, 86400.0) * kSecond) : 0;
    // What is held now doesn't count until it was let go
    p.restButtons.assign(static_cast<std::size_t>(std::max(0, SDL_GetNumJoystickButtons(p.joystick))), 0);
    p.restHats.assign(static_cast<std::size_t>(std::max(0, SDL_GetNumJoystickHats(p.joystick))), 0);
    p.restAxes.assign(static_cast<std::size_t>(std::max(0, SDL_GetNumJoystickAxes(p.joystick))), 0);
    for (std::size_t i = 0; i < p.restButtons.size(); ++i)
        p.restButtons[i] = SDL_GetJoystickButton(p.joystick, static_cast<int>(i));
    for (std::size_t i = 0; i < p.restHats.size(); ++i)
        p.restHats[i] = SDL_GetJoystickHat(p.joystick, static_cast<int>(i));
    for (std::size_t i = 0; i < p.restAxes.size(); ++i)
        p.restAxes[i] = SDL_GetJoystickAxis(p.joystick, static_cast<int>(i));
    return succeed();
}

void Engine::finishCapture(Pad& p, const CaptureResult& r)
{
    auto cb = std::move(p.capture);
    p.capture = nullptr;
    cb(r);
}

void Engine::checkCapture(Pad& p)
{
    CaptureResult r{Ok, "", static_cast<double>(p.id), "", ""};
    for (std::size_t i = 0; i < p.restButtons.size(); ++i)
    {
        const bool down = SDL_GetJoystickButton(p.joystick, static_cast<int>(i));
        if (down && !p.restButtons[i])
        {
            r.source = "b" + std::to_string(i);
            return finishCapture(p, r);
        }
        if (!down)
            p.restButtons[i] = 0;
    }
    for (std::size_t i = 0; i < p.restHats.size(); ++i)
    {
        const Uint8 hat = SDL_GetJoystickHat(p.joystick, static_cast<int>(i));
        const int fresh = hat & ~p.restHats[i];
        p.restHats[i] &= hat;
        for (int bit = 1; bit <= 8; bit <<= 1)
            if (fresh == bit) // not two at once
            {
                r.source = "h" + std::to_string(i) + "." + std::to_string(bit);
                return finishCapture(p, r);
            }
    }
    for (std::size_t i = 0; i < p.restAxes.size(); ++i)
    {
        const double v = unit16(SDL_GetJoystickAxis(p.joystick, static_cast<int>(i))), rest = unit16(p.restAxes[i]);
        if (std::fabs(v - rest) < 0.5)
            continue;
        const std::string a = "a" + std::to_string(i);
        const bool more = v > rest;
        const bool trigger = std::fabs(rest) > 0.9; // at rest at one end: the whole axis is one movement
        if (!trigger && (std::fabs(v) < 0.5 || (v > 0) != more))
        {
            // It was held when this began and comes back to the middle
            p.restAxes[i] = SDL_GetJoystickAxis(p.joystick, static_cast<int>(i));
            continue;
        }
        r.axis = more ? a : a + "~";
        r.source = trigger ? r.axis : (more ? "+" : "-") + a;
        return finishCapture(p, r);
    }
    if (p.captureEnd && now >= p.captureEnd)
        finishCapture(p, {TimedOut, "nothing was pressed", static_cast<double>(p.id), "", ""});
}

int Engine::cancelCapture(Pad& p)
{
    if (!p.capture)
        return fail(InvalidArgument, "not waiting for a button of this controller");
    finishCapture(p, {Cancelled, "cancelled", static_cast<double>(p.id), "", ""});
    return succeed();
}

} // namespace sgp
