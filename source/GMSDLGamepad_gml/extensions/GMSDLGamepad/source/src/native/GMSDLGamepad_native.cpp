// GMSDLGamepad extension: the GML functions (declarations generated from spec.gmidl in code_gen/native). The work is in src/core.
// They check what they are given and change nothing when it is wrong.
#include "GMSDLGamepad_native.h"

#include "core/GMExtUtils.h"
#include "sgp_core.h"

#include <SDL3/SDL.h>

#include <algorithm>
#include <cmath>

using namespace sgp;
using gm::wire::GMFunction;

#define GMSDLGAMEPAD_VERSION "1.0.0"

namespace
{

bool number(double v) { return std::isfinite(v); }
bool upright() { return engine().options().joyconUpright; }

gm_structs::SdlGamepadTouch touchOf(const Touch& t) { return {t.down, t.x, t.y, t.pressure, t.dx, t.dy}; }

using Effect = std::array<Uint8, 11>;

// The DualSense's effects. Each of the trigger's ten places has one bit "does something here" and three bits of strength
Effect zones(Uint8 mode, const std::array<int, 10>& strengths, int frequency = 0)
{
    std::uint32_t active = 0, force = 0;
    for (std::size_t i = 0; i < 10; ++i)
        if (strengths[i] > 0)
        {
            active |= 1u << i;
            force |= static_cast<std::uint32_t>(strengths[i] - 1) << (3 * i);
        }
    Effect e{};
    e[0] = active ? mode : 0x05;
    if (!active)
        return e;
    e[1] = static_cast<Uint8>(active);
    e[2] = static_cast<Uint8>(active >> 8);
    for (int i = 0; i < 4; ++i)
        e[static_cast<std::size_t>(3 + i)] = static_cast<Uint8>(force >> (8 * i));
    e[9] = static_cast<Uint8>(frequency);
    return e;
}
constexpr Uint8 kFeedback = 0x21, kWeapon = 0x25, kVibration = 0x26;

bool place(int v) { return v >= 0 && v <= 9; }
bool strong(int v) { return v >= 0 && v <= 8; }

bool tenStrengths(const std::vector<double>& in, std::array<int, 10>& out)
{
    if (in.size() != 10)
        return false;
    for (std::size_t i = 0; i < 10; ++i)
    {
        if (!(in[i] >= 0 && in[i] <= 8))
            return false;
        out[i] = static_cast<int>(std::lround(in[i]));
    }
    return true;
}

constexpr const char* kBadPlace = "places go from 0 (released) to 9 (pulled)";
constexpr const char* kBadStrength = "strengths go from 0 to 8";
constexpr const char* kBadFrequency = "frequency goes from 1 to 255 times per second";

// ---------------------------------------------------------------------------------------------- force feedback

#ifndef GMSDL_WEB
Uint32 hapticOf(int force)
{
    static constexpr Uint32 all[] = {SDL_HAPTIC_CONSTANT, SDL_HAPTIC_SINE, SDL_HAPTIC_TRIANGLE, SDL_HAPTIC_SAWTOOTHUP, SDL_HAPTIC_SAWTOOTHDOWN, SDL_HAPTIC_SPRING,
        SDL_HAPTIC_DAMPER, SDL_HAPTIC_INERTIA, SDL_HAPTIC_FRICTION, SDL_HAPTIC_RAMP};
    return force >= 0 && force < 10 ? all[force] : 0;
}

bool makeEffect(int force, const std::optional<gm_structs::SdlGamepadForceSettings>& given, SDL_HapticEffect& e)
{
    const gm_structs::SdlGamepadForceSettings s = given.value_or(gm_structs::SdlGamepadForceSettings{});
    for (const auto& v : {s.strength, s.end_strength, s.direction, s.length, s.period, s.fade_in, s.fade_out, s.center, s.dead})
        if (v && !number(*v))
        {
            fail(InvalidArgument, "the settings must be numbers");
            return false;
        }
    const auto level = [](double v) { return static_cast<Sint16>(std::lround(std::clamp(v, -1.0, 1.0) * 32767)); };
    const auto ms = [](double v) { return static_cast<Uint16>(std::lround(std::clamp(v, 0.0, 65.0) * 1000)); };
    const double seconds = s.length.value_or(1);
    const Uint32 length = seconds <= 0 ? SDL_HAPTIC_INFINITY : static_cast<Uint32>(std::clamp(seconds, 0.001, 86400.0) * 1000);
    // SDL wants to know where a force comes from, with y down; here it is where it pushes to
    const double angle = s.direction.value_or(0) * 3.14159265358979323846 / 180;
    SDL_HapticDirection from{};
    from.type = SDL_HAPTIC_CARTESIAN;
    from.dir[0] = static_cast<Sint32>(std::lround(-std::cos(angle) * 10000));
    from.dir[1] = static_cast<Sint32>(std::lround(std::sin(angle) * 10000));
    const Uint16 in = ms(s.fade_in.value_or(0)), out = ms(s.fade_out.value_or(0));
    SDL_zero(e);
    e.type = static_cast<Uint16>(hapticOf(force));
    switch (force)
    {
    case 0:
        e.constant.direction = from;
        e.constant.length = length;
        e.constant.level = level(s.strength.value_or(1));
        e.constant.attack_length = in;
        e.constant.fade_length = out;
        break;
    case 9:
        e.ramp.direction = from;
        e.ramp.length = length;
        e.ramp.start = level(s.strength.value_or(1));
        e.ramp.end = level(s.end_strength.value_or(0));
        e.ramp.attack_length = in;
        e.ramp.fade_length = out;
        break;
    case 5:
    case 6:
    case 7:
    case 8:
        e.condition.direction = from;
        e.condition.length = length;
        for (int i = 0; i < 3; ++i)
        {
            e.condition.right_sat[i] = e.condition.left_sat[i] = 0xFFFF;
            e.condition.right_coeff[i] = e.condition.left_coeff[i] = level(s.strength.value_or(1));
            e.condition.deadband[i] = static_cast<Uint16>(std::lround(std::clamp(s.dead.value_or(0), 0.0, 1.0) * 65535));
            e.condition.center[i] = level(s.center.value_or(0));
        }
        break;
    default:
        e.periodic.direction = from;
        e.periodic.length = length;
        e.periodic.period = std::max<Uint16>(1, ms(s.period.value_or(0.1)));
        e.periodic.magnitude = level(s.strength.value_or(1));
        e.periodic.attack_length = in;
        e.periodic.fade_length = out;
        break;
    }
    return true;
}

Force* forceOf(Pad& p, int effect)
{
    if (!engine().forceReady(p))
        return nullptr;
    if (effect < 0 || effect >= static_cast<int>(p.forces.size()) || !p.forces[static_cast<std::size_t>(effect)].used)
    {
        fail(InvalidArgument, "this controller has no such effect");
        return nullptr;
    }
    return &p.forces[static_cast<std::size_t>(effect)];
}
#endif

// What forceOf and Engine::find say went wrong
int lastCode()
{
    if (!engine().ready())
        return NotInitialized;
    return InvalidPad;
}

} // namespace

// ------------------------------------------------------------------------------------------------ start and end

std::string sdl_gamepad_get_version() { return GMSDLGAMEPAD_VERSION; }

std::string sdl_gamepad_get_sdl_version()
{
    const int v = SDL_GetVersion();
    return std::to_string(SDL_VERSIONNUM_MAJOR(v)) + "." + std::to_string(SDL_VERSIONNUM_MINOR(v)) + "." + std::to_string(SDL_VERSIONNUM_MICRO(v));
}

std::int32_t sdl_gamepad_init(const std::optional<gm_structs::SdlGamepadOptions>& options, const std::optional<GMFunction>& callback)
{
    std::optional<Options> o;
    if (options)
    {
        o.emplace();
        if (options->slots && (*options->slots < 1 || *options->slots > kMostSlots))
            return fail(InvalidArgument, "slots must be 1 to 16");
        o->slots = options->slots.value_or(o->slots);
        o->autoSlots = options->auto_slots.value_or(o->autoSlots);
        o->joyconPairs = options->joycon_pairs.value_or(o->joyconPairs);
        o->joyconUpright = options->joycon_upright.value_or(o->joyconUpright);
        o->sensors = options->sensors.value_or(o->sensors);
        o->playerLights = options->player_lights.value_or(o->playerLights);
        o->direct = options->direct.value_or(o->direct);
        o->deviceGyro = options->device_gyro.value_or(o->deviceGyro);
        o->exclusive = options->exclusive.value_or(o->exclusive);
        o->androidUsb = options->android_usb.value_or(o->androidUsb);
    }
    std::function<void(const Event&)> cb;
    if (callback)
        cb = [f = *callback](const Event& e)
        {
            f.call(gm_structs::SdlGamepadEvent{static_cast<gm_enums::SdlGamepadEventType>(e.type), e.pad, e.slot, e.value, e.power, e.name});
        };
    return engine().init(o, std::move(cb));
}

bool sdl_gamepad_is_ready() { return engine().ready(); }
void sdl_gamepad_shutdown() { engine().shutdown(); }
std::int32_t sdl_gamepad_update() { return engine().update(); }
std::string sdl_gamepad_last_error() { return lastError(); }
std::int32_t sdl_gamepad_set_hint(std::string_view name, std::string_view value) { return engine().setHint(std::string(name), std::string(value)); }
std::int32_t sdl_gamepad_set_exclusive(bool exclusive) { return engine().setExclusive(exclusive); }

// ------------------------------------------------------------------------------------------------ controllers and slots

std::int32_t sdl_gamepad_count() { return static_cast<std::int32_t>(engine().list().size()); }

double sdl_gamepad_at(std::int32_t index)
{
    const auto& all = engine().list();
    return index >= 0 && index < static_cast<std::int32_t>(all.size()) ? all[static_cast<std::size_t>(index)]->id : 0;
}

std::optional<gm_structs::SdlGamepadInfo> sdl_gamepad_get_info(double pad)
{
    Pad* p = engine().find(pad);
    if (!p)
        return std::nullopt;
    const auto text = [](const char* s) { return std::string(s ? s : ""); };
    gm_structs::SdlGamepadInfo i{};
    i.pad = pad;
    i.slot = p->slot;
    i.name = p->name;
    i.type = p->type();
    i.mapped = p->gamepad != nullptr;
    i.vendor = SDL_GetJoystickVendor(p->joystick);
    i.product = SDL_GetJoystickProduct(p->joystick);
    i.version = SDL_GetJoystickProductVersion(p->joystick);
    i.firmware = SDL_GetJoystickFirmwareVersion(p->joystick);
    char guid[33];
    SDL_GUIDToString(SDL_GetJoystickGUID(p->joystick), guid, sizeof(guid));
    i.guid = guid;
    i.serial = text(SDL_GetJoystickSerial(p->joystick));
    i.path = text(SDL_GetJoystickPath(p->joystick));
    const SDL_JoystickConnectionState c = SDL_GetJoystickConnectionState(p->joystick);
    i.connection = c == SDL_JOYSTICK_CONNECTION_WIRED ? 1 : c == SDL_JOYSTICK_CONNECTION_WIRELESS ? 2 : 0;
    i.steam = (p->gamepad && SDL_GetGamepadSteamHandle(p->gamepad) != 0) || (i.vendor == 0x28de && i.product == 0x11ff);
    i.virtual_pad = p->isVirtual() && !virtualIsWeb(p->id);
    i.capabilities = p->capabilities;
    if (p->gamepad)
    {
        for (int b = 0; b < kLeftTrigger; ++b)
            if (SDL_GamepadHasButton(p->gamepad, static_cast<SDL_GamepadButton>(b)))
                i.buttons |= 1 << b;
        for (int a = 0; a < kAxes; ++a)
            if (SDL_GamepadHasAxis(p->gamepad, static_cast<SDL_GamepadAxis>(a)))
            {
                i.axes |= 1 << a;
                if (a >= SDL_GAMEPAD_AXIS_LEFT_TRIGGER)
                    i.buttons |= 1 << (kLeftTrigger + a - SDL_GAMEPAD_AXIS_LEFT_TRIGGER);
            }
    }
    i.touchpads = static_cast<std::int32_t>(p->touch.size());
    i.touch_fingers = p->touch.empty() ? 0 : static_cast<std::int32_t>(p->touch[0].size());
    const Motion* m = p->motionOf(0);
    i.gyro_rate = m && m->hasGyro ? m->rate : 0;
    i.battery = p->battery;
    i.power = p->power;
    return i;
}

bool sdl_gamepad_is_connected(double pad) { return engine().peek(pad) != nullptr; }

std::string sdl_gamepad_get_name(double pad)
{
    const Pad* p = engine().find(pad);
    return p ? p->name : "";
}

std::int32_t sdl_gamepad_get_type(double pad)
{
    const Pad* p = engine().find(pad);
    return p ? p->type() : 0;
}

bool sdl_gamepad_can(double pad, std::int32_t capability)
{
    const Pad* p = engine().find(pad);
    return p && capability > 0 && (p->capabilities & capability) == capability;
}

std::int32_t sdl_gamepad_get_battery(double pad)
{
    const Pad* p = engine().find(pad);
    return p ? p->battery : -1;
}

std::int32_t sdl_gamepad_get_power(double pad)
{
    const Pad* p = engine().find(pad);
    return p ? p->power : 0;
}

double sdl_gamepad_in_slot(std::int32_t slot)
{
    const Pad* p = engine().inSlot(slot);
    return p ? p->id : 0;
}

std::int32_t sdl_gamepad_get_slot(double pad)
{
    const Pad* p = engine().find(pad);
    return p ? p->slot : -1;
}

std::int32_t sdl_gamepad_set_slot(double pad, std::int32_t slot)
{
    Pad* p = engine().find(pad);
    return p ? engine().setSlot(*p, slot) : lastCode();
}

double sdl_gamepad_find_pressed(std::int32_t button, bool without_slot)
{
    if (button < -1 || button >= kButtons)
        return 0;
    for (const auto& p : engine().list())
        if ((!without_slot || p->slot < 0) && (button < 0 ? p->pressed != 0 || p->rawPressed : ((p->pressed >> button) & 1) != 0))
            return p->id;
    return 0;
}

// ------------------------------------------------------------------------------------------------ buttons, sticks, touchpad

std::optional<gm_structs::SdlGamepadState> sdl_gamepad_get_state(double pad)
{
    const Pad* p = engine().find(pad);
    if (!p)
        return std::nullopt;
    const Engine& e = engine();
    return gm_structs::SdlGamepadState{static_cast<std::int32_t>(p->buttons), static_cast<std::int32_t>(p->pressed), static_cast<std::int32_t>(p->released), e.axis(*p, 0),
        e.axis(*p, 1), e.axis(*p, 2), e.axis(*p, 3), e.axis(*p, 4), e.axis(*p, 5)};
}

bool sdl_gamepad_button(double pad, std::int32_t button)
{
    const Pad* p = engine().find(pad);
    return p && button >= 0 && button < kButtons && ((p->buttons >> button) & 1);
}

bool sdl_gamepad_button_pressed(double pad, std::int32_t button)
{
    const Pad* p = engine().find(pad);
    return p && button >= 0 && button < kButtons && ((p->pressed >> button) & 1);
}

bool sdl_gamepad_button_released(double pad, std::int32_t button)
{
    const Pad* p = engine().find(pad);
    return p && button >= 0 && button < kButtons && ((p->released >> button) & 1);
}

double sdl_gamepad_button_time(double pad, std::int32_t button)
{
    const Pad* p = engine().find(pad);
    if (!p || button < 0 || button >= kButtons || !((p->buttons >> button) & 1))
        return 0;
    const std::uint64_t since = p->since[static_cast<std::size_t>(button)], now = engine().time();
    return std::max(0.0001, now > since ? static_cast<double>(now - since) / 1e9 : 0);
}

double sdl_gamepad_axis(double pad, std::int32_t axis)
{
    const Pad* p = engine().find(pad);
    return p ? engine().axis(*p, axis) : 0;
}

double sdl_gamepad_axis_raw(double pad, std::int32_t axis)
{
    const Pad* p = engine().find(pad);
    return p && axis >= 0 && axis < kAxes ? p->axes[static_cast<std::size_t>(axis)] : 0;
}

std::int32_t sdl_gamepad_set_deadzone(double pad, double stick, double outer, double trigger)
{
    Pad* p = engine().find(pad);
    if (!p)
        return lastCode();
    if (!(stick >= 0 && stick < outer && outer <= 1 && trigger >= 0 && trigger < 1))
        return fail(InvalidArgument, "0 <= stick < outer <= 1 and 0 <= trigger < 1");
    p->deadStick = stick;
    p->deadOuter = outer;
    p->deadTrigger = trigger;
    return succeed();
}

std::int32_t sdl_gamepad_set_trigger_point(double pad, double point)
{
    Pad* p = engine().find(pad);
    if (!p)
        return lastCode();
    if (!(point > 0 && point <= 1))
        return fail(InvalidArgument, "the point must be more than 0 and at most 1");
    p->triggerPoint = point;
    return succeed();
}

std::optional<gm_structs::SdlGamepadTouch> sdl_gamepad_get_touch(double pad, std::int32_t touchpad, std::int32_t finger)
{
    const Pad* p = engine().find(pad);
    if (!p)
        return std::nullopt;
    if (touchpad < 0 || touchpad >= static_cast<int>(p->touch.size()) || finger < 0 || finger >= static_cast<int>(p->touch[static_cast<std::size_t>(touchpad)].size()))
    {
        fail(InvalidArgument, "this controller has no such touchpad or finger");
        return std::nullopt;
    }
    return touchOf(p->touch[static_cast<std::size_t>(touchpad)][static_cast<std::size_t>(finger)]);
}

// ------------------------------------------------------------------------------------------------ names for the player

std::string sdl_gamepad_button_label(double pad, std::int32_t button)
{
    Pad* p = engine().find(pad);
    return p ? buttonLabel(p->type(), button, p, upright()) : "";
}
std::string sdl_gamepad_button_glyph(double pad, std::int32_t button)
{
    Pad* p = engine().find(pad);
    return p ? glyph(p->type(), buttonLabel(p->type(), button, p, upright())) : "";
}
std::string sdl_gamepad_axis_label(double pad, std::int32_t axis)
{
    const Pad* p = engine().find(pad);
    return p ? axisLabel(p->type(), axis, upright()) : "";
}
std::string sdl_gamepad_axis_glyph(double pad, std::int32_t axis)
{
    const Pad* p = engine().find(pad);
    return p ? glyph(p->type(), axisLabel(p->type(), axis, upright())) : "";
}
std::string sdl_gamepad_type_label(std::int32_t type, std::int32_t button) { return buttonLabel(type, button, nullptr, upright()); }
std::string sdl_gamepad_type_glyph(std::int32_t type, std::int32_t button) { return glyph(type, buttonLabel(type, button, nullptr, upright())); }
std::string sdl_gamepad_type_name(std::int32_t type) { return typeName(type); }

std::int32_t sdl_gamepad_get_confirm_button(double pad)
{
    Pad* p = engine().find(pad);
    if (!p)
        return SDL_GAMEPAD_BUTTON_SOUTH;
    const int t = p->type();
    return buttonLabel(t, SDL_GAMEPAD_BUTTON_EAST, p, upright()) == "A" ? SDL_GAMEPAD_BUTTON_EAST : SDL_GAMEPAD_BUTTON_SOUTH;
}

// ------------------------------------------------------------------------------------------------ rumble and lights

std::int32_t sdl_gamepad_rumble(double pad, double low, double high, double seconds)
{
    Pad* p = engine().find(pad);
    if (!p)
        return lastCode();
    if (!number(low) || !number(high) || !number(seconds))
        return fail(InvalidArgument, "not a number");
    return engine().rumble(*p, low, high, seconds);
}

std::int32_t sdl_gamepad_rumble_triggers(double pad, double left, double right, double seconds)
{
    Pad* p = engine().find(pad);
    if (!p)
        return lastCode();
    if (!number(left) || !number(right) || !number(seconds))
        return fail(InvalidArgument, "not a number");
    return engine().rumbleTriggers(*p, left, right, seconds);
}

std::int32_t sdl_gamepad_rumble_stop(double pad)
{
    Pad* p = engine().find(pad);
    if (!p)
        return lastCode();
    if (p->capabilities & CapTriggerRumble)
        engine().rumbleTriggers(*p, 0, 0, 0);
    return engine().rumble(*p, 0, 0, 0);
}

std::int32_t sdl_gamepad_set_light(double pad, double color)
{
    Pad* p = engine().find(pad);
    if (!p)
        return lastCode();
    if (!(color >= 0 && color <= 0xFFFFFF))
        return fail(InvalidArgument, "not a colour");
    const int c = static_cast<int>(color);
    return engine().setLight(*p, c & 255, c >> 8 & 255, c >> 16 & 255);
}

std::int32_t sdl_gamepad_set_player_lights(double pad, std::int32_t lights)
{
    Pad* p = engine().find(pad);
    return p ? engine().setPlayerLights(*p, lights) : lastCode();
}

std::int32_t sdl_gamepad_set_microphone_light(double pad, std::int32_t mode)
{
    Pad* p = engine().find(pad);
    return p ? engine().setMicrophoneLight(*p, mode) : lastCode();
}

// ------------------------------------------------------------------------------------------------ DualSense triggers

std::int32_t sdl_gamepad_trigger_off(double pad, std::int32_t side)
{
    Pad* p = engine().find(pad);
    return p ? engine().triggerEffect(*p, side, {0x05}) : lastCode();
}

std::int32_t sdl_gamepad_trigger_feedback(double pad, std::int32_t side, std::int32_t start, std::int32_t strength)
{
    Pad* p = engine().find(pad);
    if (!p)
        return lastCode();
    if (!place(start))
        return fail(InvalidArgument, kBadPlace);
    if (!strong(strength))
        return fail(InvalidArgument, kBadStrength);
    std::array<int, 10> s{};
    std::fill(s.begin() + start, s.end(), strength);
    return engine().triggerEffect(*p, side, zones(kFeedback, s));
}

std::int32_t sdl_gamepad_trigger_slope(double pad, std::int32_t side, std::int32_t start, std::int32_t finish, std::int32_t start_strength, std::int32_t finish_strength)
{
    Pad* p = engine().find(pad);
    if (!p)
        return lastCode();
    if (!place(start) || !place(finish) || start >= finish)
        return fail(InvalidArgument, std::string(kBadPlace) + ", and start comes before finish");
    if (!strong(start_strength) || !strong(finish_strength))
        return fail(InvalidArgument, kBadStrength);
    std::array<int, 10> s{};
    for (int i = start; i < 10; ++i)
        s[static_cast<std::size_t>(i)] =
            i >= finish ? finish_strength : static_cast<int>(std::lround(start_strength + (finish_strength - start_strength) * double(i - start) / (finish - start)));
    return engine().triggerEffect(*p, side, zones(kFeedback, s));
}

std::int32_t sdl_gamepad_trigger_weapon(double pad, std::int32_t side, std::int32_t start, std::int32_t finish, std::int32_t strength)
{
    Pad* p = engine().find(pad);
    if (!p)
        return lastCode();
    if (start < 2 || start > 7 || finish <= start || finish > 8)
        return fail(InvalidArgument, "start goes from 2 to 7, and finish from start + 1 to 8");
    if (!strong(strength))
        return fail(InvalidArgument, kBadStrength);
    if (strength == 0)
        return engine().triggerEffect(*p, side, {0x05});
    const int both = 1 << start | 1 << finish;
    return engine().triggerEffect(*p, side, {kWeapon, static_cast<Uint8>(both), static_cast<Uint8>(both >> 8), static_cast<Uint8>(strength - 1)});
}

std::int32_t sdl_gamepad_trigger_vibration(double pad, std::int32_t side, std::int32_t start, std::int32_t strength, std::int32_t frequency)
{
    Pad* p = engine().find(pad);
    if (!p)
        return lastCode();
    if (!place(start))
        return fail(InvalidArgument, kBadPlace);
    if (!strong(strength))
        return fail(InvalidArgument, kBadStrength);
    if (frequency < 1 || frequency > 255)
        return fail(InvalidArgument, kBadFrequency);
    std::array<int, 10> s{};
    std::fill(s.begin() + start, s.end(), strength);
    return engine().triggerEffect(*p, side, zones(kVibration, s, frequency));
}

std::int32_t sdl_gamepad_trigger_positions(double pad, std::int32_t side, const std::vector<double>& strengths)
{
    Pad* p = engine().find(pad);
    if (!p)
        return lastCode();
    std::array<int, 10> s{};
    if (!tenStrengths(strengths, s))
        return fail(InvalidArgument, "ten strengths from 0 to 8");
    return engine().triggerEffect(*p, side, zones(kFeedback, s));
}

std::int32_t sdl_gamepad_trigger_positions_vibration(double pad, std::int32_t side, const std::vector<double>& strengths, std::int32_t frequency)
{
    Pad* p = engine().find(pad);
    if (!p)
        return lastCode();
    std::array<int, 10> s{};
    if (!tenStrengths(strengths, s))
        return fail(InvalidArgument, "ten strengths from 0 to 8");
    if (frequency < 1 || frequency > 255)
        return fail(InvalidArgument, kBadFrequency);
    return engine().triggerEffect(*p, side, zones(kVibration, s, frequency));
}

std::int32_t sdl_gamepad_trigger_raw(double pad, std::int32_t side, const std::vector<double>& bytes)
{
    Pad* p = engine().find(pad);
    if (!p)
        return lastCode();
    Effect e{};
    if (bytes.empty() || bytes.size() > e.size() || std::any_of(bytes.begin(), bytes.end(), [](double v) { return !(v >= 0 && v <= 255); }))
        return fail(InvalidArgument, "up to eleven bytes, 0 to 255");
    for (std::size_t i = 0; i < bytes.size(); ++i)
        e[i] = static_cast<Uint8>(bytes[i]);
    return engine().triggerEffect(*p, side, e);
}

// ------------------------------------------------------------------------------------------------ motion

std::int32_t sdl_gamepad_set_sensors(double pad, bool on)
{
    Pad* p = engine().find(pad);
    return p ? engine().setSensors(*p, on) : lastCode();
}

std::optional<gm_structs::SdlGamepadMotionState> sdl_gamepad_get_motion(double pad, std::int32_t source)
{
    Pad* p = engine().find(pad);
    if (!p)
        return std::nullopt;
    const Motion* m = p->motionOf(source);
    if (!m || (!m->hasGyro && !m->hasAccel))
    {
        fail(Unsupported, "this controller has no such gyro");
        return std::nullopt;
    }
    gm_structs::SdlGamepadMotionState s{};
    s.gyro_x = m->gyroNow.x;
    s.gyro_y = m->gyroNow.y;
    s.gyro_z = m->gyroNow.z;
    s.accel_x = m->accelNow.x;
    s.accel_y = m->accelNow.y;
    s.accel_z = m->accelNow.z;
    s.gravity_x = m->gravity.x;
    s.gravity_y = m->gravity.y;
    s.gravity_z = m->gravity.z;
    m->euler(s.pitch, s.yaw, s.roll);
    s.qw = m->q.w;
    s.qx = m->q.x;
    s.qy = m->q.y;
    s.qz = m->q.z;
    s.turned_x = m->turned.x;
    s.turned_y = m->turned.y;
    s.turned_z = m->turned.z;
    s.samples = m->samples;
    s.still = m->still;
    s.calibrated = m->calibrated;
    return s;
}

std::int32_t sdl_gamepad_motion_reset(double pad)
{
    Pad* p = engine().find(pad);
    if (!p)
        return lastCode();
    if (!(p->capabilities & CapGyro))
        return fail(Unsupported, "this controller has no gyro");
    for (Motion& m : p->motion)
        m.resetYaw();
    return succeed();
}

std::int32_t sdl_gamepad_calibrate(double pad, double seconds, const GMFunction& callback)
{
    Pad* p = engine().find(pad);
    if (!p)
        return lastCode();
    return engine().calibrate(*p, seconds,
        [callback](const CalibrationResult& r)
        { callback.call(gm_structs::SdlGamepadCalibration{r.error == Ok, r.error, r.message, r.pad, r.offset.x, r.offset.y, r.offset.z, r.noise, r.samples}); });
}

std::int32_t sdl_gamepad_calibrate_cancel(double pad)
{
    Pad* p = engine().find(pad);
    return p ? engine().cancelCalibration(*p) : lastCode();
}

std::int32_t sdl_gamepad_set_auto_calibrate(double pad, bool on)
{
    Pad* p = engine().find(pad);
    if (!p)
        return lastCode();
    for (Motion& m : p->motion)
        m.autoCalibrate = on;
    return succeed();
}

std::int32_t sdl_gamepad_set_gyro_offset(double pad, double x, double y, double z)
{
    Pad* p = engine().find(pad);
    if (!p)
        return lastCode();
    if (!number(x) || !number(y) || !number(z))
        return fail(InvalidArgument, "not a number");
    Motion* m = p->motionOf(0);
    if (!m || !m->hasGyro)
        return fail(Unsupported, "this controller has no gyro");
    m->setOffset({x, y, z});
    return succeed();
}

std::int32_t sdl_gamepad_aim_set(double pad, const std::optional<gm_structs::SdlGamepadAimSettings>& settings)
{
    Pad* p = engine().find(pad);
    if (!p)
        return lastCode();
    AimSettings a;
    if (settings)
    {
        const auto& s = *settings;
        for (const auto& v : {s.sensitivity, s.vertical, s.fast_sensitivity, s.slow_speed, s.fast_speed, s.tighten, s.smooth, s.smooth_time})
            if (v && !(number(*v) && *v >= 0))
                return fail(InvalidArgument, "the settings must be numbers from 0 up");
        a.space = s.space ? static_cast<int>(*s.space) : a.space;
        a.source = s.source ? static_cast<int>(*s.source) : a.source;
        if (a.space < 0 || a.space > 3 || a.source < 0 || a.source > 2)
            return fail(InvalidArgument, "no such space or source");
        a.sensitivity = s.sensitivity.value_or(a.sensitivity);
        a.vertical = s.vertical.value_or(a.vertical);
        a.fastSensitivity = s.fast_sensitivity.value_or(a.sensitivity);
        a.slowSpeed = s.slow_speed.value_or(a.slowSpeed);
        a.fastSpeed = s.fast_speed.value_or(a.fastSpeed);
        a.tighten = s.tighten.value_or(a.tighten);
        a.smooth = s.smooth.value_or(a.smooth);
        a.smoothTime = std::min(1.0, s.smooth_time.value_or(a.smoothTime));
        a.invertX = s.invert_x.value_or(false);
        a.invertY = s.invert_y.value_or(false);
    }
    p->aim = a;
    return succeed();
}

std::optional<gm_structs::SdlGamepadAim> sdl_gamepad_aim(double pad)
{
    Pad* p = engine().find(pad);
    if (!p)
        return std::nullopt;
    const Motion* m = p->motionOf(p->aim.source);
    return gm_structs::SdlGamepadAim{m ? m->aimX : 0, m ? m->aimY : 0};
}

double sdl_gamepad_flick_stick(double pad, std::int32_t side, double seconds)
{
    Pad* p = engine().find(pad);
    return p && number(seconds) ? engine().flickStick(*p, side, seconds) : 0;
}

// ------------------------------------------------------------------------------------------------ mappings

std::int32_t sdl_gamepad_add_mappings(std::string_view text) { return engine().addMappings(text); }

std::string sdl_gamepad_get_mapping(double pad)
{
    Pad* p = engine().find(pad);
    return p ? engine().mapping(*p) : "";
}

std::int32_t sdl_gamepad_set_mapping(double pad, std::string_view mapping)
{
    Pad* p = engine().find(pad);
    return p ? engine().setMapping(*p, mapping) : lastCode();
}

std::string sdl_gamepad_export_mappings() { return engine().exportMappings(); }

std::int32_t sdl_gamepad_capture(double pad, double seconds, const GMFunction& callback)
{
    Pad* p = engine().find(pad);
    if (!p)
        return lastCode();
    return engine().capture(*p, seconds,
        [callback](const CaptureResult& r) { callback.call(gm_structs::SdlGamepadCapture{r.error == Ok, r.error, r.message, r.pad, r.source, r.axis}); });
}

std::int32_t sdl_gamepad_capture_cancel(double pad)
{
    Pad* p = engine().find(pad);
    return p ? engine().cancelCapture(*p) : lastCode();
}

std::int32_t sdl_gamepad_bind(double pad, std::string_view target, std::string_view source)
{
    Pad* p = engine().find(pad);
    return p ? engine().bind(*p, std::string(target), std::string(source)) : lastCode();
}

std::string sdl_gamepad_get_binding(double pad, std::string_view target)
{
    Pad* p = engine().find(pad);
    return p ? engine().binding(*p, std::string(target)) : "";
}

std::string sdl_gamepad_button_target(std::int32_t button)
{
    if (button == kLeftTrigger || button == kRightTrigger)
        return button == kLeftTrigger ? "lefttrigger" : "righttrigger";
    const char* s = button >= 0 && button < kLeftTrigger ? SDL_GetGamepadStringForButton(static_cast<SDL_GamepadButton>(button)) : nullptr;
    return s ? s : "";
}

std::string sdl_gamepad_axis_target(std::int32_t axis)
{
    const char* s = axis >= 0 && axis < kAxes ? SDL_GetGamepadStringForAxis(static_cast<SDL_GamepadAxis>(axis)) : nullptr;
    return s ? s : "";
}

// ------------------------------------------------------------------------------------------------ without a mapping

std::int32_t sdl_gamepad_raw_axis_count(double pad)
{
    const Pad* p = engine().find(pad);
    return p ? std::max(0, SDL_GetNumJoystickAxes(p->joystick)) : 0;
}
std::int32_t sdl_gamepad_raw_button_count(double pad)
{
    const Pad* p = engine().find(pad);
    return p ? std::max(0, SDL_GetNumJoystickButtons(p->joystick)) : 0;
}
std::int32_t sdl_gamepad_raw_hat_count(double pad)
{
    const Pad* p = engine().find(pad);
    return p ? std::max(0, SDL_GetNumJoystickHats(p->joystick)) : 0;
}
double sdl_gamepad_raw_axis(double pad, std::int32_t axis)
{
    const Pad* p = engine().find(pad);
    const Sint16 v = p && axis >= 0 ? SDL_GetJoystickAxis(p->joystick, axis) : Sint16(0);
    return v < 0 ? v / 32768.0 : v / 32767.0;
}
bool sdl_gamepad_raw_button(double pad, std::int32_t button)
{
    const Pad* p = engine().find(pad);
    return p && button >= 0 && SDL_GetJoystickButton(p->joystick, button);
}
std::int32_t sdl_gamepad_raw_hat(double pad, std::int32_t hat)
{
    const Pad* p = engine().find(pad);
    return p && hat >= 0 ? SDL_GetJoystickHat(p->joystick, hat) : 0;
}

// ------------------------------------------------------------------------------------------------ force feedback
// HTML5 has none: CapForceFeedback is never set there, so forceReady says so before anything of SDL_haptic.c is needed.

#ifdef GMSDL_WEB
#define NO_FORCE(value)                                                  \
    Pad* p = engine().find(pad);                                         \
    if (p)                                                               \
        fail(Unsupported, "browsers have no force feedback");            \
    return value
#define NO_FORCE_CODE NO_FORCE(p ? static_cast<std::int32_t>(Unsupported) : lastCode())

bool sdl_gamepad_force_can(double pad, std::int32_t) { NO_FORCE(false); }
std::int32_t sdl_gamepad_force_create(double pad, std::int32_t, const std::optional<gm_structs::SdlGamepadForceSettings>&) { NO_FORCE_CODE; }
std::int32_t sdl_gamepad_force_update(double pad, std::int32_t, const std::optional<gm_structs::SdlGamepadForceSettings>&) { NO_FORCE_CODE; }
std::int32_t sdl_gamepad_force_run(double pad, std::int32_t, std::int32_t) { NO_FORCE_CODE; }
std::int32_t sdl_gamepad_force_stop(double pad, std::int32_t) { NO_FORCE_CODE; }
std::int32_t sdl_gamepad_force_destroy(double pad, std::int32_t) { NO_FORCE_CODE; }
std::int32_t sdl_gamepad_force_set_gain(double pad, double) { NO_FORCE_CODE; }
std::int32_t sdl_gamepad_force_set_center(double pad, double) { NO_FORCE_CODE; }

#else

namespace
{
int forceCode(Pad* p)
{
    if (!p)
        return lastCode();
    return !(p->capabilities & CapForceFeedback) ? Unsupported : p->haptic ? InvalidArgument : Failed;
}
} // namespace

bool sdl_gamepad_force_can(double pad, std::int32_t force)
{
    Pad* p = engine().find(pad);
    const Uint32 kind = hapticOf(force);
    return p && kind && engine().forceReady(*p) && (SDL_GetHapticFeatures(p->haptic) & kind);
}

std::int32_t sdl_gamepad_force_create(double pad, std::int32_t force, const std::optional<gm_structs::SdlGamepadForceSettings>& settings)
{
    Pad* p = engine().find(pad);
    if (!p || !engine().forceReady(*p))
        return forceCode(p);
    if (!hapticOf(force))
        return fail(InvalidArgument, "no such SdlGamepadForce");
    if (!(SDL_GetHapticFeatures(p->haptic) & hapticOf(force)))
        return fail(Unsupported, "this controller can't do this force");
    SDL_HapticEffect e;
    if (!makeEffect(force, settings, e))
        return InvalidArgument;
    const SDL_HapticEffectID id = SDL_CreateHapticEffect(p->haptic, &e);
    if (id < 0)
        return failSdl();
    for (std::size_t i = 0; i < p->forces.size(); ++i)
        if (!p->forces[i].used)
        {
            p->forces[i] = {id, force, true};
            succeed();
            return static_cast<std::int32_t>(i);
        }
    p->forces.push_back({id, force, true});
    succeed();
    return static_cast<std::int32_t>(p->forces.size() - 1);
}

std::int32_t sdl_gamepad_force_update(double pad, std::int32_t effect, const std::optional<gm_structs::SdlGamepadForceSettings>& settings)
{
    Pad* p = engine().find(pad);
    Force* f = p ? forceOf(*p, effect) : nullptr;
    if (!f)
        return forceCode(p);
    SDL_HapticEffect e;
    if (!makeEffect(f->kind, settings, e))
        return InvalidArgument;
    return SDL_UpdateHapticEffect(p->haptic, f->id, &e) ? succeed() : failSdl();
}

std::int32_t sdl_gamepad_force_run(double pad, std::int32_t effect, std::int32_t times)
{
    Pad* p = engine().find(pad);
    Force* f = p ? forceOf(*p, effect) : nullptr;
    if (!f)
        return forceCode(p);
    if (times < 0)
        return fail(InvalidArgument, "times must be 0 (again and again) or more");
    return SDL_RunHapticEffect(p->haptic, f->id, times == 0 ? SDL_HAPTIC_INFINITY : static_cast<Uint32>(times)) ? succeed() : failSdl();
}

std::int32_t sdl_gamepad_force_stop(double pad, std::int32_t effect)
{
    Pad* p = engine().find(pad);
    Force* f = p ? forceOf(*p, effect) : nullptr;
    if (!f)
        return forceCode(p);
    return SDL_StopHapticEffect(p->haptic, f->id) ? succeed() : failSdl();
}

std::int32_t sdl_gamepad_force_destroy(double pad, std::int32_t effect)
{
    Pad* p = engine().find(pad);
    Force* f = p ? forceOf(*p, effect) : nullptr;
    if (!f)
        return forceCode(p);
    SDL_DestroyHapticEffect(p->haptic, f->id);
    f->used = false;
    return succeed();
}

std::int32_t sdl_gamepad_force_set_gain(double pad, double gain)
{
    Pad* p = engine().find(pad);
    if (!p || !engine().forceReady(*p))
        return forceCode(p);
    if (!(gain >= 0 && gain <= 1))
        return fail(InvalidArgument, "gain goes from 0 to 1");
    if (!(SDL_GetHapticFeatures(p->haptic) & SDL_HAPTIC_GAIN))
        return fail(Unsupported, "this controller can't change the strength of all effects");
    return SDL_SetHapticGain(p->haptic, static_cast<int>(std::lround(gain * 100))) ? succeed() : failSdl();
}

std::int32_t sdl_gamepad_force_set_center(double pad, double strength)
{
    Pad* p = engine().find(pad);
    if (!p || !engine().forceReady(*p))
        return forceCode(p);
    if (!(strength >= 0 && strength <= 1))
        return fail(InvalidArgument, "strength goes from 0 to 1");
    if (!(SDL_GetHapticFeatures(p->haptic) & SDL_HAPTIC_AUTOCENTER))
        return fail(Unsupported, "this controller doesn't pull to the middle by itself");
    return SDL_SetHapticAutocenter(p->haptic, static_cast<int>(std::lround(strength * 100))) ? succeed() : failSdl();
}

#endif

// ------------------------------------------------------------------------------------------------ virtual controllers

double sdl_gamepad_virtual_create(const std::optional<gm_structs::SdlGamepadVirtualOptions>& options)
{
    if (!engine().ready())
        return fail(NotInitialized, "sdl_gamepad_init first");
    VirtualOptions o;
    if (options)
    {
        o.name = options->name.value_or("");
        o.type = options->type ? static_cast<int>(*options->type) : 1;
        o.sensors = options->sensors;
        o.touchpad = options->touchpad;
        o.unmapped = options->unmapped.value_or(false);
        if (o.type < 0 || o.type > 12)
            return fail(InvalidArgument, "no such SdlGamepadType");
    }
    const Virtual* v = virtualCreate(o);
    return v ? static_cast<double>(v->id) : Failed;
}

std::int32_t sdl_gamepad_virtual_destroy(double pad)
{
    Virtual* v = virtualOf(pad);
    if (!v)
        return lastCode();
    virtualDestroy(v);
    return succeed();
}

std::int32_t sdl_gamepad_virtual_button(double pad, std::int32_t button, bool down)
{
    Virtual* v = virtualOf(pad);
    return v ? virtualButton(*v, button, down) : lastCode();
}

std::int32_t sdl_gamepad_virtual_axis(double pad, std::int32_t axis, double value)
{
    Virtual* v = virtualOf(pad);
    if (!v)
        return lastCode();
    if (!number(value))
        return fail(InvalidArgument, "not a number");
    return virtualAxis(*v, axis, value);
}

std::int32_t sdl_gamepad_virtual_touch(double pad, std::int32_t finger, bool down, double x, double y)
{
    Virtual* v = virtualOf(pad);
    if (!v)
        return lastCode();
    if (!v->touchpads || finger < 0 || finger > 1 || !number(x) || !number(y))
        return fail(InvalidArgument, "this controller has no touchpad, or no such finger");
    return SDL_SetJoystickVirtualTouchpad(v->joystick, 0, finger, down, static_cast<float>(std::clamp(x, 0.0, 1.0)), static_cast<float>(std::clamp(y, 0.0, 1.0)), down ? 1.0f : 0.0f)
        ? succeed()
        : failSdl();
}

std::int32_t sdl_gamepad_virtual_motion(double pad, double seconds, double gyro_x, double gyro_y, double gyro_z, double accel_x, double accel_y, double accel_z)
{
    Virtual* v = virtualOf(pad);
    if (!v)
        return lastCode();
    if (!v->sensorCount)
        return fail(InvalidArgument, "this controller has no sensors");
    for (const double n : {seconds, gyro_x, gyro_y, gyro_z, accel_x, accel_y, accel_z})
        if (!number(n))
            return fail(InvalidArgument, "not a number");
    if (!(seconds > 0))
        return fail(InvalidArgument, "seconds must be more than 0");
    if (!v->sensorTime)
        v->sensorTime = 1000000;
    v->sensorTime += static_cast<std::uint64_t>(std::llround(std::min(seconds, 10.0) * 1e9));
    constexpr double rad = 3.14159265358979323846 / 180;
    const float gyro[3] = {static_cast<float>(gyro_x * rad), static_cast<float>(gyro_y * rad), static_cast<float>(gyro_z * rad)};
    const float accel[3] = {static_cast<float>(accel_x), static_cast<float>(accel_y), static_cast<float>(accel_z)};
    // Acceleration first, so that the gyro's reading finds where up is
    for (int i = v->sensorCount - 1; i >= 0; --i)
        if (!SDL_SendJoystickVirtualSensorData(v->joystick, v->sensorTypes[static_cast<std::size_t>(i)], v->sensorTime, i & 1 ? accel : gyro, 3))
            return failSdl();
    return succeed();
}

std::int32_t sdl_gamepad_virtual_raw(double pad, std::int32_t kind, std::int32_t index, double value)
{
    Virtual* v = virtualOf(pad);
    if (!v)
        return lastCode();
    if (!number(value) || index < 0)
        return fail(InvalidArgument, "not a number");
    bool done = false;
    switch (kind)
    {
    case 0: done = SDL_SetJoystickVirtualAxis(v->joystick, index, static_cast<Sint16>(std::clamp(value, -1.0, 1.0) * 32767)); break;
    case 1: done = SDL_SetJoystickVirtualButton(v->joystick, index, value >= 0.5); break;
    case 2: done = SDL_SetJoystickVirtualHat(v->joystick, index, static_cast<Uint8>(std::clamp(value, 0.0, 15.0))); break;
    default: return fail(InvalidArgument, "kind is 0 (axis), 1 (button) or 2 (hat)");
    }
    return done ? succeed() : failSdl(InvalidArgument);
}

std::optional<gm_structs::SdlGamepadVirtualOutput> sdl_gamepad_virtual_get_output(double pad)
{
    const Virtual* v = virtualOf(pad);
    if (!v)
        return std::nullopt;
    return gm_structs::SdlGamepadVirtualOutput{v->rumbleLow, v->rumbleHigh, v->rumbleLeft, v->rumbleRight, v->color, v->player, v->sensorsOn, v->effects, v->effect};
}
