// Controllers that only exist in the program: the game's own (sdl_gamepad_virtual_*), and on HTML5 those the browser reports.
#include "sgp_core.h"

#include <algorithm>

namespace sgp
{

namespace
{

constexpr std::uint32_t bit(int b) { return 1u << b; }
constexpr std::uint32_t kBase = 0x7FFF; // South to DpadRight
constexpr std::uint32_t kMisc1 = bit(SDL_GAMEPAD_BUTTON_MISC1), kTouch = bit(SDL_GAMEPAD_BUTTON_TOUCHPAD);
constexpr std::uint32_t kPaddles = 0xFu << SDL_GAMEPAD_BUTTON_RIGHT_PADDLE1;
constexpr std::uint32_t kSideways = 0xFu | bit(SDL_GAMEPAD_BUTTON_GUIDE) | bit(SDL_GAMEPAD_BUTTON_START) | bit(SDL_GAMEPAD_BUTTON_LEFT_STICK) |
    bit(SDL_GAMEPAD_BUTTON_LEFT_SHOULDER) | bit(SDL_GAMEPAD_BUTTON_RIGHT_SHOULDER);

struct Model
{
    const char* name;
    Uint16 vendor, product;
    std::uint32_t buttons, axes;
    bool triggerRumble, light, playerLight, sensors, touchpad;
};
const Model kModels[] = {
    {"Virtual controller", 0, 0, kBase, 0x3F, false, false, false, false, false},
    {"Virtual controller", 0, 0, kBase, 0x3F, false, false, false, false, false},
    {"Virtual Xbox 360 controller", 0x045e, 0x028e, kBase, 0x3F, false, false, true, false, false},
    {"Virtual Xbox controller", 0x045e, 0x0b12, kBase | kMisc1, 0x3F, true, false, false, false, false},
    {"Virtual DualShock 3", 0x054c, 0x0268, kBase, 0x3F, false, false, true, true, false},
    {"Virtual DualShock 4", 0x054c, 0x09cc, kBase | kTouch, 0x3F, false, true, false, true, true},
    {"Virtual DualSense", 0x054c, 0x0ce6, kBase | kTouch | kMisc1, 0x3F, false, true, true, true, true},
    {"Virtual Switch Pro Controller", 0x057e, 0x2009, kBase | kMisc1, 0x3F, false, false, true, true, false},
    {"Virtual Joy-Con (L)", 0x057e, 0x2006, kSideways | bit(SDL_GAMEPAD_BUTTON_LEFT_PADDLE1) | bit(SDL_GAMEPAD_BUTTON_LEFT_PADDLE2), 0x03, false, false, true, true, false},
    {"Virtual Joy-Con (R)", 0x057e, 0x2007, kSideways | bit(SDL_GAMEPAD_BUTTON_RIGHT_PADDLE1) | bit(SDL_GAMEPAD_BUTTON_RIGHT_PADDLE2), 0x03, false, false, true, true, false},
    {"Virtual Joy-Con pair", 0x057e, 0x2008, kBase | kMisc1 | kPaddles, 0x3F, false, false, true, true, false},
    {"Virtual GameCube controller", 0x057e, 0x0337,
        (kBase & ~(bit(SDL_GAMEPAD_BUTTON_BACK) | bit(SDL_GAMEPAD_BUTTON_GUIDE) | bit(SDL_GAMEPAD_BUTTON_LEFT_STICK) | bit(SDL_GAMEPAD_BUTTON_RIGHT_STICK) |
                      bit(SDL_GAMEPAD_BUTTON_LEFT_SHOULDER))) |
            bit(SDL_GAMEPAD_BUTTON_MISC3) | bit(SDL_GAMEPAD_BUTTON_MISC4),
        0x3F, false, false, false, false, false},
    {"Virtual Steam Controller", 0x28de, 0x1102, kBase | kPaddles, 0x3F, false, false, false, true, true},
};

std::vector<std::unique_ptr<Virtual>> g_virtuals;

int countBits(std::uint32_t v)
{
    int n = 0;
    for (; v; v &= v - 1)
        ++n;
    return n;
}

Virtual& of(void* p) { return *static_cast<Virtual*>(p); }

void SDLCALL onPlayer(void* p, int index) { of(p).player = index; }
bool SDLCALL onRumble(void* p, Uint16 low, Uint16 high)
{
    of(p).rumbleLow = low / 65535.0;
    of(p).rumbleHigh = high / 65535.0;
    ++of(p).rumbles;
    return true;
}
bool SDLCALL onTriggers(void* p, Uint16 left, Uint16 right)
{
    of(p).rumbleLeft = left / 65535.0;
    of(p).rumbleRight = right / 65535.0;
    ++of(p).triggerRumbles;
    return true;
}
bool SDLCALL onLight(void* p, Uint8 r, Uint8 g, Uint8 b)
{
    of(p).color = r | g << 8 | b << 16;
    return true;
}
bool SDLCALL onEffect(void* p, const void* data, int size)
{
    static const char digits[] = "0123456789abcdef";
    std::string s;
    for (int i = 0; i < size; ++i)
    {
        const Uint8 v = static_cast<const Uint8*>(data)[i];
        s += digits[v >> 4];
        s += digits[v & 15];
    }
    of(p).effect = s;
    ++of(p).effects;
    return true;
}
bool SDLCALL onSensors(void* p, bool on)
{
    of(p).sensorsOn = on;
    return true;
}

} // namespace

Virtual* virtualCreate(const VirtualOptions& o)
{
    const Model& m = kModels[o.type >= 0 && o.type <= 12 ? o.type : 0];
    auto made = std::make_unique<Virtual>();
    Virtual& v = *made;
    v.unmapped = o.unmapped;
    v.web = o.web;

    SDL_VirtualJoystickDesc d;
    SDL_INIT_INTERFACE(&d);
    const std::string name = !o.name.empty() ? o.name : o.unmapped ? "Virtual joystick" : m.name;
    d.name = name.c_str();
    d.userdata = &v;
    d.SetPlayerIndex = onPlayer;
    SDL_VirtualJoystickTouchpadDesc touch = {2, {0, 0, 0}};
    SDL_VirtualJoystickSensorDesc sensors[4];
    if (o.unmapped)
    {
        d.type = SDL_JOYSTICK_TYPE_UNKNOWN;
        d.vendor_id = o.vendor;
        d.product_id = o.product;
        d.naxes = static_cast<Uint16>(o.axes);
        d.nbuttons = static_cast<Uint16>(o.buttons);
        d.nhats = o.web ? 0 : 1;
    }
    else
    {
        d.type = SDL_JOYSTICK_TYPE_GAMEPAD;
        d.vendor_id = o.web ? o.vendor : m.vendor;
        d.product_id = o.web ? o.product : m.product;
        d.button_mask = v.buttonMask = o.web ? o.buttonMask : m.buttons;
        d.axis_mask = v.axisMask = m.axes;
        d.nbuttons = static_cast<Uint16>(countBits(v.buttonMask));
        d.naxes = static_cast<Uint16>(countBits(v.axisMask));
        if (!o.web && o.touchpad.value_or(m.touchpad))
        {
            v.touchpads = 1;
            d.ntouchpads = 1;
            d.touchpads = &touch;
        }
        if (!o.web && o.sensors.value_or(m.sensors))
        {
            if (o.type == 10)
                v.sensorTypes = {SDL_SENSOR_GYRO_L, SDL_SENSOR_ACCEL_L, SDL_SENSOR_GYRO_R, SDL_SENSOR_ACCEL_R};
            else
                v.sensorTypes = {SDL_SENSOR_GYRO, SDL_SENSOR_ACCEL};
            v.sensorCount = o.type == 10 ? 4 : 2;
            for (int i = 0; i < v.sensorCount; ++i)
                sensors[i] = {v.sensorTypes[static_cast<std::size_t>(i)], 250};
            d.nsensors = static_cast<Uint16>(v.sensorCount);
            d.sensors = sensors;
            d.SetSensorsEnabled = onSensors;
        }
        if (!o.web || o.canRumble)
            d.Rumble = onRumble;
        if (o.web ? o.canRumbleTriggers : m.triggerRumble)
            d.RumbleTriggers = onTriggers;
        if (!o.web && m.light)
            d.SetLED = onLight;
        if (!o.web && o.type == 6)
            d.SendEffect = onEffect;
    }

    v.id = SDL_AttachVirtualJoystick(&d);
    if (!v.id)
    {
        failSdl();
        return nullptr;
    }
    v.joystick = SDL_OpenJoystick(v.id);
    if (!v.joystick)
    {
        failSdl();
        SDL_DetachVirtualJoystick(v.id);
        return nullptr;
    }
    if (!o.unmapped && !o.web && m.playerLight)
        SDL_SetBooleanProperty(SDL_GetJoystickProperties(v.joystick), SDL_PROP_JOYSTICK_CAP_PLAYER_LED_BOOLEAN, true);
    g_virtuals.push_back(std::move(made));
    succeed();
    return &v;
}

Virtual* virtualOf(double pad)
{
    for (auto& v : g_virtuals)
        if (v->id == pad && !v->web)
        {
            succeed();
            return v.get();
        }
    fail(engine().ready() ? InvalidPad : NotInitialized, engine().ready() ? "not a virtual controller of the game" : "sdl_gamepad_init first");
    return nullptr;
}

bool virtualIsWeb(SDL_JoystickID id)
{
    return std::any_of(g_virtuals.begin(), g_virtuals.end(), [&](const auto& v) { return v->id == id && v->web; });
}

void virtualDestroy(Virtual* v)
{
    // SDL closes its side first: its callbacks point into v
    SDL_CloseJoystick(v->joystick);
    SDL_DetachVirtualJoystick(v->id);
    g_virtuals.erase(std::find_if(g_virtuals.begin(), g_virtuals.end(), [&](const auto& x) { return x.get() == v; }));
}

void virtualClear()
{
    while (!g_virtuals.empty())
        virtualDestroy(g_virtuals.back().get());
}

int virtualIndex(std::uint32_t mask, int which) { return which >= 0 && which < 32 && (mask >> which & 1) ? countBits(mask & (bit(which) - 1)) : -1; }

int virtualButton(Virtual& v, int b, bool down)
{
    if (b == kLeftTrigger || b == kRightTrigger)
        return virtualAxis(v, b - kLeftTrigger + SDL_GAMEPAD_AXIS_LEFT_TRIGGER, down ? 1 : 0);
    const int i = virtualIndex(v.buttonMask, b);
    if (i < 0)
        return fail(InvalidArgument, "this controller has no such button");
    if (!SDL_SetJoystickVirtualButton(v.joystick, i, down))
        return failSdl();
    return succeed();
}

int virtualAxis(Virtual& v, int a, double value)
{
    const int i = virtualIndex(v.axisMask, a);
    if (i < 0)
        return fail(InvalidArgument, "this controller has no such axis");
    const double raw = a >= SDL_GAMEPAD_AXIS_LEFT_TRIGGER ? std::clamp(value, 0.0, 1.0) * 65535 - 32768 : std::clamp(value, -1.0, 1.0) * 32767;
    if (!SDL_SetJoystickVirtualAxis(v.joystick, i, static_cast<Sint16>(raw)))
        return failSdl();
    return succeed();
}

} // namespace sgp
