// GMSDLGamepad's engine: the controllers that are connected, over SDL. One copy for the whole game, used from the game's thread only.
#pragma once
#include "sgp_motion.h"

#include <SDL3/SDL_events.h>
#include <SDL3/SDL_gamepad.h>
#include <SDL3/SDL_haptic.h>
#include <SDL3/SDL_joystick.h>

#include <array>
#include <cstdint>
#include <functional>
#include <map>
#include <memory>
#include <optional>
#include <string>
#include <string_view>
#include <vector>

namespace sgp
{

// The numbers of spec.gmidl's enums
enum Error { Ok = 0, NotInitialized = -1, InvalidPad = -2, InvalidArgument = -3, Unsupported = -4, Busy = -5, Failed = -6, Cancelled = -7, TimedOut = -8,
    Disconnected = -9, Moving = -10 };
enum EventType { EvConnected, EvDisconnected, EvRemapped, EvBattery, EvSlotChanged };
enum Capability { CapRumble = 1, CapTriggerRumble = 2, CapColorLight = 4, CapMonoLight = 8, CapPlayerLight = 16, CapGyro = 32, CapAccelerometer = 64, CapTouchpad = 128,
    CapTriggerEffects = 256, CapForceFeedback = 512 };
constexpr int kButtons = 28, kAxes = 6, kLeftTrigger = 26, kRightTrigger = 27, kMostSlots = 16;

int fail(int code, std::string text); // keeps the text for sdl_gamepad_last_error and returns the code
int failSdl(int code = Failed);
int succeed();
const std::string& lastError();

struct Options
{
    int slots = 8;
    bool autoSlots = true, joyconPairs = true, joyconUpright = false, sensors = true, playerLights = true, direct = true, deviceGyro = false, exclusive = true,
         androidUsb = false;
};

struct Event
{
    int type;
    double pad;
    int slot, value, power;
    std::string name;
};

struct CalibrationResult
{
    int error;
    std::string message;
    double pad;
    Vec3 offset;
    double noise;
    int samples;
};
struct CaptureResult
{
    int error;
    std::string message;
    double pad;
    std::string source, axis;
};

struct Touch
{
    bool down = false;
    double x = 0, y = 0, pressure = 0, dx = 0, dy = 0;
};

struct Force
{
    SDL_HapticEffectID id = -1;
    int kind = 0;
    bool used = false;
};

struct Pad
{
    SDL_JoystickID id = 0;
    SDL_Joystick* joystick = nullptr;
    SDL_Gamepad* gamepad = nullptr; // null: SDL has no mapping for it
    int slot = -1;
    std::string key, name;          // key: the player gets the slot back when the same controller returns
    int capabilities = 0;
    int battery = -1, power = 0;

    std::uint32_t buttons = 0, pressed = 0, released = 0;
    std::array<std::uint64_t, kButtons> since{}; // SDL's clock, ns
    std::array<double, kAxes> axes{};
    bool rawPressed = false;
    bool mappedLate = false;        // it got its mapping while connected, SDL's event for that is still to come
    double deadStick = 0.15, deadOuter = 0.97, deadTrigger = 0.04, triggerPoint = 0.3;
    std::vector<std::vector<Touch>> touch;

    std::array<Motion, 3> motion; // SdlGamepadMotion
    bool sensorsOn = false, usesDeviceGyro = false;
    AimSettings aim;
    std::function<void(const CalibrationResult&)> calibration;
    std::uint64_t calibrationEnd = 0;

    struct Flick
    {
        std::uint64_t update = 0;  // when it was asked last
        double value = 0;          // what it said then
        bool out = false;          // the stick is at the edge
        double angle = 0, left = 0, total = 0, time = 0;
    };
    std::array<Flick, 2> flick;

    std::function<void(const CaptureResult&)> capture;
    std::uint64_t captureEnd = 0;
    std::vector<char> restButtons;
    std::vector<Uint8> restHats;
    std::vector<Sint16> restAxes;

    double rumbleLow = 0, rumbleHigh = 0, rumbleLeft = 0, rumbleRight = 0;
    std::uint64_t rumbleAgain = 0, triggersAgain = 0; // until stopped: SDL forgets after 65 seconds
    bool triggersTouched = false;

    SDL_Haptic* haptic = nullptr;
    std::vector<Force> forces;

    bool isVirtual() const { return SDL_IsJoystickVirtual(id); }
    int type() const; // SdlGamepadType
    Motion* motionOf(int source);
};

class Engine
{
public:
    int init(const std::optional<Options>& o, std::function<void(const Event&)> callback);
    void shutdown();
    bool ready() const { return isReady; }
    int update();
    int setHint(const std::string& name, const std::string& value);
    int setExclusive(bool on);

    const std::vector<std::unique_ptr<Pad>>& list() const { return pads; }
    Pad* find(double id);      // null and an error when there is none
    Pad* peek(double id);      // the same without touching the error text
    Pad* inSlot(int slot);
    int setSlot(Pad& p, int slot);
    const Options& options() const { return opt; }
    double frameSeconds() const { return frame; }
    std::uint64_t updateNumber() const { return updates; }
    std::uint64_t time() const { return now; }

    int setSensors(Pad& p, bool on);
    int calibrate(Pad& p, double seconds, std::function<void(const CalibrationResult&)> cb);
    int cancelCalibration(Pad& p);
    double flickStick(Pad& p, int side, double seconds);
    double axis(const Pad& p, int axis) const;

    int rumble(Pad& p, double low, double high, double seconds);
    int rumbleTriggers(Pad& p, double left, double right, double seconds);
    int setLight(Pad& p, int r, int g, int b);
    int setPlayerLights(Pad& p, int mask);
    int setMicrophoneLight(Pad& p, int mode);
    int triggerEffect(Pad& p, int side, const std::array<Uint8, 11>& effect);

    int addMappings(std::string_view text);
    std::string mapping(Pad& p);
    int setMapping(Pad& p, std::string_view text);
    std::string exportMappings() const;
    int capture(Pad& p, double seconds, std::function<void(const CaptureResult&)> cb);
    int cancelCapture(Pad& p);
    int bind(Pad& p, const std::string& target, const std::string& source);
    std::string binding(Pad& p, const std::string& target);

    bool forceReady(Pad& p);
    void closeForce(Pad& p);

private:
    void add(SDL_JoystickID id);
    void remove(SDL_JoystickID id);
    void openGamepad(Pad& p);
    void readHeld(Pad& p);
    void event(const SDL_Event& e);
    void deviceSensor(const SDL_SensorEvent& e);
    void refresh(Pad& p);          // what depends on the mapping
    void refreshPower(Pad& p);
    void button(Pad& p, int b, bool down, std::uint64_t time);
    void axisMoved(Pad& p, int axis, Sint16 value, std::uint64_t time);
    void sensor(Pad& p, int type, const float* data, std::uint64_t time);
    void startDeviceGyro();
    void checkCapture(Pad& p);
    void checkCalibration(Pad& p);
    void finishCapture(Pad& p, const CaptureResult& r);
    void giveSlot(Pad& p, int slot);
    int sendDualSense(Pad& p, const std::array<Uint8, 47>& packet);
    int applyMapping(Pad& p, const std::string& text);
    static std::string guidOf(const Pad& p);
    static std::string emptyMapping(const Pad& p);
    void emit(int type, const Pad& p, int value = 0);
    void applyHints();

    bool isReady = false;
    Options opt;
    std::function<void(const Event&)> callback;
    std::vector<std::unique_ptr<Pad>> pads;
    std::array<std::string, kMostSlots> slotKeys;
    std::map<std::string, std::string> hints;                 // the game's own
    struct Edited
    {
        std::string normal, now;
    };
    std::map<std::string, Edited> edited;                     // by GUID
    std::uint64_t now = 0, updates = 0;
    double frame = 0;
    SDL_Sensor* deviceGyro = nullptr;
    SDL_Sensor* deviceAccel = nullptr;
};

Engine& engine();

// sgp_names.cpp: what is written on a controller. pad = null: of that type in general
std::string buttonLabel(int type, int button, Pad* pad, bool upright);
std::string axisLabel(int type, int axis, bool upright);
std::string glyph(int type, const std::string& label);
const char* typeName(int type);

// sgp_mapping.cpp
bool validTarget(const std::string& t);
bool validSource(const std::string& s);
std::string editMapping(const std::string& mapping, const std::string& target, const std::string& source);
std::string mappingByPlace(const std::string& mapping);
std::string readMapping(const std::string& mapping, const std::string& target);

// sgp_virtual.cpp
struct VirtualOptions
{
    std::string name;
    int type = 1;
    std::optional<bool> sensors, touchpad;
    bool unmapped = false;
    int axes = 8, buttons = 32; // of an unmapped one
    // HTML5: one that the browser reports
    bool web = false, canRumble = false, canRumbleTriggers = false;
    Uint16 vendor = 0, product = 0;
    std::uint32_t buttonMask = 0;
};
struct Virtual
{
    SDL_JoystickID id = 0;
    SDL_Joystick* joystick = nullptr;
    std::uint32_t buttonMask = 0, axisMask = 0;
    int sensorCount = 0, touchpads = 0;
    std::array<SDL_SensorType, 4> sensorTypes{};
    std::uint64_t sensorTime = 0;
    bool unmapped = false, web = false;
    double rumbleLow = 0, rumbleHigh = 0, rumbleLeft = 0, rumbleRight = 0;
    int rumbles = 0, triggerRumbles = 0;
    int color = -1, player = -1;
    bool sensorsOn = false;
    int effects = 0;
    std::string effect;
};
Virtual* virtualCreate(const VirtualOptions& o); // null and an error when SDL refuses
Virtual* virtualOf(double pad);
bool virtualIsWeb(SDL_JoystickID id); // a controller of the browser, not one of the game
void virtualDestroy(Virtual* v);
void virtualClear();
int virtualButton(Virtual& v, int b, bool down);
int virtualAxis(Virtual& v, int a, double value);

// sgp_platform.cpp
bool platformStart();                  // before SDL starts; false with an error when SDL can't work here
void platformRunning(); // after SDL_Init
void platformUpdate();                 // before each update
void platformStop();
void platformExclusive(bool on);
void platformUsb(bool on);
int platformTurn();                    // how the screen is turned against the device's natural way up: 0, 1, 2, 3 quarters

} // namespace sgp
