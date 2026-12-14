// What differs between the systems around SDL. Nothing on Windows, macOS and Linux. Android: ../../third_party/android and the Java
// classes; iOS: src/ios; HTML5: the browser's list of controllers, which tools/web/bridge.js writes into g_web before each update.
#include "sgp_core.h"

#if defined(__ANDROID__)

extern "C"
{
    bool gmsdl_android_start(void);
    void gmsdl_android_running(void);
    void gmsdl_android_stop(void);
    void gmsdl_android_exclusive(bool on);
    void gmsdl_android_usb(bool on);
    int gmsdl_android_turn(void);
    const char* gmsdl_android_error(void);
}

namespace sgp
{
bool platformStart()
{
    if (gmsdl_android_start())
        return true;
    fail(Failed, gmsdl_android_error());
    return false;
}
void platformRunning() { gmsdl_android_running(); }
void platformUpdate() {}
void platformStop() { gmsdl_android_stop(); }
void platformExclusive(bool on) { gmsdl_android_exclusive(on); }
void platformUsb(bool on) { gmsdl_android_usb(on); }
int platformTurn() { return gmsdl_android_turn(); }
} // namespace sgp

#elif defined(GMSDL_WEB)

#include <algorithm>
#include <cstring>

namespace
{

constexpr int kWebPads = 8, kWebButtons = 32, kWebAxes = 16, kWebName = 128;

// The bridge knows this layout: every member is 4 bytes wide, names follow
struct WebPad
{
    // from the browser
    std::int32_t connection; // 0 = nothing there, else another number for every connection
    std::int32_t standard, vendor, product, canRumble, canRumbleTriggers, buttons, axes;
    float button[kWebButtons];
    float axis[kWebAxes];
    // to the browser
    std::int32_t rumbles; // goes up with every order
    float low, high, left, right;
    char name[kWebName];
};
WebPad g_web[kWebPads];

struct WebState
{
    std::int32_t connection = 0;
    sgp::Virtual* pad = nullptr;
};
WebState g_state[kWebPads];

// The browser's "standard" buttons, as SDL's
constexpr int kStandard[] = {SDL_GAMEPAD_BUTTON_SOUTH, SDL_GAMEPAD_BUTTON_EAST, SDL_GAMEPAD_BUTTON_WEST, SDL_GAMEPAD_BUTTON_NORTH, SDL_GAMEPAD_BUTTON_LEFT_SHOULDER,
    SDL_GAMEPAD_BUTTON_RIGHT_SHOULDER, sgp::kLeftTrigger, sgp::kRightTrigger, SDL_GAMEPAD_BUTTON_BACK, SDL_GAMEPAD_BUTTON_START, SDL_GAMEPAD_BUTTON_LEFT_STICK,
    SDL_GAMEPAD_BUTTON_RIGHT_STICK, SDL_GAMEPAD_BUTTON_DPAD_UP, SDL_GAMEPAD_BUTTON_DPAD_DOWN, SDL_GAMEPAD_BUTTON_DPAD_LEFT, SDL_GAMEPAD_BUTTON_DPAD_RIGHT,
    SDL_GAMEPAD_BUTTON_GUIDE};

// The 18th: a PlayStation's touchpad, the share button of the others
int extraButton(const WebPad& w) { return w.vendor == 0x054c ? SDL_GAMEPAD_BUTTON_TOUCHPAD : SDL_GAMEPAD_BUTTON_MISC1; }

} // namespace

extern "C" __attribute__((used, visibility("default"))) WebPad* gsg_web_pads() { return g_web; }

namespace sgp
{

bool platformStart() { return true; }
void platformRunning() {}

void platformUpdate()
{
    for (int i = 0; i < kWebPads; ++i)
    {
        WebPad& w = g_web[i];
        WebState& s = g_state[i];
        if (s.connection != w.connection)
        {
            if (s.pad)
                virtualDestroy(s.pad);
            s.pad = nullptr;
            s.connection = w.connection;
            if (w.connection)
            {
                w.name[kWebName - 1] = 0;
                VirtualOptions o;
                o.name = w.name;
                o.web = true;
                o.unmapped = !w.standard;
                o.vendor = static_cast<Uint16>(w.vendor);
                o.product = static_cast<Uint16>(w.product);
                o.buttons = std::clamp(w.buttons, 0, kWebButtons);
                o.axes = std::clamp(w.axes, 0, kWebAxes);
                for (int b = 0; b < 17 && b < w.buttons; ++b)
                    if (kStandard[b] < kLeftTrigger)
                        o.buttonMask |= 1u << kStandard[b];
                if (w.buttons > 17)
                    o.buttonMask |= 1u << extraButton(w);
                o.canRumble = w.canRumble;
                o.canRumbleTriggers = w.canRumbleTriggers;
                s.pad = virtualCreate(o);
            }
        }
        if (!s.pad)
            continue;
        Virtual& v = *s.pad;
        if (w.standard)
        {
            for (int b = 0; b < 17 && b < w.buttons; ++b)
                if (kStandard[b] < kLeftTrigger)
                    virtualButton(v, kStandard[b], w.button[b] >= 0.5f);
                else
                    virtualAxis(v, kStandard[b] - kLeftTrigger + SDL_GAMEPAD_AXIS_LEFT_TRIGGER, w.button[b]);
            if (w.buttons > 17)
                virtualButton(v, extraButton(w), w.button[17] >= 0.5f);
            for (int a = 0; a < 4 && a < w.axes; ++a)
                virtualAxis(v, a, w.axis[a]);
        }
        else
        {
            for (int b = 0; b < w.buttons && b < kWebButtons; ++b)
                SDL_SetJoystickVirtualButton(v.joystick, b, w.button[b] >= 0.5f);
            for (int a = 0; a < w.axes && a < kWebAxes; ++a)
                SDL_SetJoystickVirtualAxis(v.joystick, a, static_cast<Sint16>(std::clamp(w.axis[a], -1.0f, 1.0f) * 32767));
        }
        w.rumbles = v.rumbles + v.triggerRumbles;
        w.low = static_cast<float>(v.rumbleLow);
        w.high = static_cast<float>(v.rumbleHigh);
        w.left = static_cast<float>(v.rumbleLeft);
        w.right = static_cast<float>(v.rumbleRight);
    }
}

void platformStop()
{
    for (WebState& s : g_state)
        s = {};
}
void platformExclusive(bool) {}
void platformUsb(bool) {}
int platformTurn() { return 0; }

} // namespace sgp

#else

#if defined(__APPLE__)
#include <TargetConditionals.h>
#endif
#if defined(__APPLE__) && TARGET_OS_IPHONE
extern "C" int gmsdl_ios_turn(void); // src/ios/GMSDLGamepad_ios.mm
#endif

namespace sgp
{
bool platformStart() { return true; }
void platformRunning() {}
void platformUpdate() {}
void platformStop() {}
void platformExclusive(bool) {}
void platformUsb(bool) {}
int platformTurn()
{
#if defined(__APPLE__) && TARGET_OS_IPHONE
    return gmsdl_ios_turn();
#else
    return 0;
#endif
}
} // namespace sgp

#endif
