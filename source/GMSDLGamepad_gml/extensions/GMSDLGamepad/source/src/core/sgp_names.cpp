// What is written on each kind of controller, and the name of a picture for it. docs/GLYPHS.md lists all of them.
#include "sgp_core.h"

#include <cctype>

namespace sgp
{

namespace
{

enum Type { Unknown, Standard, Xbox360, XboxOne, PS3, PS4, PS5, SwitchPro, JoyConLeft, JoyConRight, JoyConPair, GameCube, Steam };

bool playstation(int t) { return t == PS3 || t == PS4 || t == PS5; }
bool nintendo(int t) { return t >= SwitchPro && t <= JoyConPair; }

const char* faceLabel(SDL_GamepadButtonLabel l)
{
    switch (l)
    {
    case SDL_GAMEPAD_BUTTON_LABEL_A: return "A";
    case SDL_GAMEPAD_BUTTON_LABEL_B: return "B";
    case SDL_GAMEPAD_BUTTON_LABEL_X: return "X";
    case SDL_GAMEPAD_BUTTON_LABEL_Y: return "Y";
    case SDL_GAMEPAD_BUTTON_LABEL_CROSS: return "Cross";
    case SDL_GAMEPAD_BUTTON_LABEL_CIRCLE: return "Circle";
    case SDL_GAMEPAD_BUTTON_LABEL_SQUARE: return "Square";
    case SDL_GAMEPAD_BUTTON_LABEL_TRIANGLE: return "Triangle";
    default: return "";
    }
}

// One Joy-Con held sideways, its rail up: what is printed at that place
const char* sidewaysLabel(bool left, int b)
{
    switch (b)
    {
    case SDL_GAMEPAD_BUTTON_SOUTH: return left ? "Left" : "A";
    case SDL_GAMEPAD_BUTTON_EAST: return left ? "Down" : "X";
    case SDL_GAMEPAD_BUTTON_WEST: return left ? "Up" : "B";
    case SDL_GAMEPAD_BUTTON_NORTH: return left ? "Right" : "Y";
    case SDL_GAMEPAD_BUTTON_START: return left ? "Minus" : "Plus";
    case SDL_GAMEPAD_BUTTON_GUIDE: return left ? "Capture" : "Home";
    case SDL_GAMEPAD_BUTTON_LEFT_STICK: return "Stick click";
    case SDL_GAMEPAD_BUTTON_LEFT_SHOULDER: return "SL";
    case SDL_GAMEPAD_BUTTON_RIGHT_SHOULDER: return "SR";
    case SDL_GAMEPAD_BUTTON_LEFT_PADDLE1: return left ? "L" : "";
    case SDL_GAMEPAD_BUTTON_LEFT_PADDLE2: return left ? "ZL" : "";
    case SDL_GAMEPAD_BUTTON_RIGHT_PADDLE1: return left ? "" : "R";
    case SDL_GAMEPAD_BUTTON_RIGHT_PADDLE2: return left ? "" : "ZR";
    default: return "";
    }
}

} // namespace

std::string buttonLabel(int t, int b, Pad* pad, bool upright)
{
    if (b < 0 || b >= kButtons || t < 0 || t > Steam)
        return "";
    if ((t == JoyConLeft || t == JoyConRight) && !upright)
        return sidewaysLabel(t == JoyConLeft, b);
    if (b <= SDL_GAMEPAD_BUTTON_NORTH)
    {
        const auto button = static_cast<SDL_GamepadButton>(b);
        return faceLabel(pad && pad->gamepad ? SDL_GetGamepadButtonLabel(pad->gamepad, button)
                                             : SDL_GetGamepadButtonLabelForType(static_cast<SDL_GamepadType>(t), button));
    }
    const bool ps = playstation(t), sw = nintendo(t);
    const auto pick = [&](const char* xbox, const char* sony, const char* nin) { return ps ? sony : sw ? nin : xbox; };
    switch (b)
    {
    case SDL_GAMEPAD_BUTTON_BACK:
        return t == PS3 ? "Select" : t == PS4 ? "Share" : t == PS5 ? "Create" : sw ? "Minus" : t == XboxOne || t == Steam ? "View" : "Back";
    case SDL_GAMEPAD_BUTTON_GUIDE: return t == Steam ? "Steam" : t == XboxOne ? "Xbox" : pick("Guide", "PS", "Home");
    case SDL_GAMEPAD_BUTTON_START: return t == PS4 || t == PS5 ? "Options" : sw ? "Plus" : t == XboxOne || t == Steam ? "Menu" : "Start";
    case SDL_GAMEPAD_BUTTON_LEFT_STICK: return pick(t == Steam ? "L3" : "LS", "L3", "Left stick click");
    case SDL_GAMEPAD_BUTTON_RIGHT_STICK: return pick(t == Steam ? "R3" : "RS", "R3", "Right stick click");
    case SDL_GAMEPAD_BUTTON_LEFT_SHOULDER: return t == Steam ? "L1" : t == GameCube ? "" : pick("LB", "L1", "L");
    case SDL_GAMEPAD_BUTTON_RIGHT_SHOULDER: return t == Steam ? "R1" : t == GameCube ? "Z" : pick("RB", "R1", "R");
    case SDL_GAMEPAD_BUTTON_DPAD_UP: return "D-pad up";
    case SDL_GAMEPAD_BUTTON_DPAD_DOWN: return "D-pad down";
    case SDL_GAMEPAD_BUTTON_DPAD_LEFT: return "D-pad left";
    case SDL_GAMEPAD_BUTTON_DPAD_RIGHT: return "D-pad right";
    case SDL_GAMEPAD_BUTTON_MISC1: return t == PS5 ? "Microphone" : t == Steam ? "Quick access" : sw ? "Capture" : "Share";
    case SDL_GAMEPAD_BUTTON_RIGHT_PADDLE1: return t == PS5 ? "Right paddle" : sw ? "Right SR" : t == Steam ? "R4" : "P1";
    case SDL_GAMEPAD_BUTTON_LEFT_PADDLE1: return t == PS5 ? "Left paddle" : sw ? "Left SL" : t == Steam ? "L4" : "P3";
    case SDL_GAMEPAD_BUTTON_RIGHT_PADDLE2: return t == PS5 ? "Right Fn" : sw ? "Right SL" : t == Steam ? "R5" : "P2";
    case SDL_GAMEPAD_BUTTON_LEFT_PADDLE2: return t == PS5 ? "Left Fn" : sw ? "Left SR" : t == Steam ? "L5" : "P4";
    case SDL_GAMEPAD_BUTTON_TOUCHPAD: return "Touchpad";
    case SDL_GAMEPAD_BUTTON_MISC2: return "Extra 2";
    case SDL_GAMEPAD_BUTTON_MISC3: return t == GameCube ? "L click" : "Extra 3";
    case SDL_GAMEPAD_BUTTON_MISC4: return t == GameCube ? "R click" : "Extra 4";
    case SDL_GAMEPAD_BUTTON_MISC5: return "Extra 5";
    case SDL_GAMEPAD_BUTTON_MISC6: return "Extra 6";
    case kLeftTrigger: return t == GameCube ? "L" : t == Steam ? "L2" : pick("LT", "L2", "ZL");
    case kRightTrigger: return t == GameCube ? "R" : t == Steam ? "R2" : pick("RT", "R2", "ZR");
    default: return "";
    }
}

std::string axisLabel(int t, int a, bool upright)
{
    if (t < 0 || t > Steam)
        return "";
    switch (a)
    {
    case SDL_GAMEPAD_AXIS_LEFTX:
    case SDL_GAMEPAD_AXIS_LEFTY: return (t == JoyConLeft || t == JoyConRight) && !upright ? "Stick" : "Left stick";
    case SDL_GAMEPAD_AXIS_RIGHTX:
    case SDL_GAMEPAD_AXIS_RIGHTY: return t == GameCube ? "C stick" : "Right stick";
    case SDL_GAMEPAD_AXIS_LEFT_TRIGGER: return buttonLabel(t, kLeftTrigger, nullptr, upright);
    case SDL_GAMEPAD_AXIS_RIGHT_TRIGGER: return buttonLabel(t, kRightTrigger, nullptr, upright);
    default: return "";
    }
}

std::string glyph(int t, const std::string& label)
{
    static const char* const families[] = {"xbox", "xbox", "xbox360", "xbox", "ps3", "ps4", "ps5", "switch", "joycon_left", "joycon_right", "switch", "gamecube", "steam"};
    if (label.empty() || t < 0 || t > Steam)
        return "";
    std::string s = families[t];
    s += '_';
    for (const char c : label)
        if (c != '-')
            s += c == ' ' ? '_' : static_cast<char>(std::tolower(static_cast<unsigned char>(c)));
    return s;
}

const char* typeName(int t)
{
    static const char* const names[] = {"Unknown", "Controller", "Xbox 360", "Xbox", "PlayStation 3", "PlayStation 4", "PlayStation 5", "Switch Pro", "Joy-Con (left)",
        "Joy-Con (right)", "Joy-Con pair", "GameCube", "Steam"};
    return t >= 0 && t <= Steam ? names[t] : "";
}

} // namespace sgp
