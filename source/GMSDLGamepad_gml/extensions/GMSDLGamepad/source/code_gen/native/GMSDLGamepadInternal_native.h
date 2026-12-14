// ##### extgen :: Auto-generated file do not edit!! #####

#pragma once
#include <cstdint>
#include <string_view>
#include <vector>
#include <array>
#include <optional>
#include "core/GMExtWire.h"

namespace gm_consts
{
}


namespace gm_enums
{
    enum class SdlGamepadError : std::int32_t
    {
        Ok = 0,
        NotInitialized = -1,
        InvalidPad = -2,
        InvalidArgument = -3,
        Unsupported = -4,
        Busy = -5,
        Failed = -6,
        Cancelled = -7,
        TimedOut = -8,
        Disconnected = -9,
        Moving = -10
    };

    enum class SdlGamepadEventType : std::int32_t
    {
        Connected = 0,
        Disconnected = 1,
        Remapped = 2,
        Battery = 3,
        SlotChanged = 4
    };

    enum class SdlGamepadType : std::int32_t
    {
        Unknown = 0,
        Standard = 1,
        Xbox360 = 2,
        XboxOne = 3,
        PS3 = 4,
        PS4 = 5,
        PS5 = 6,
        SwitchPro = 7,
        JoyConLeft = 8,
        JoyConRight = 9,
        JoyConPair = 10,
        GameCube = 11,
        Steam = 12
    };

    enum class SdlGamepadButton : std::int32_t
    {
        South = 0,
        East = 1,
        West = 2,
        North = 3,
        Back = 4,
        Guide = 5,
        Start = 6,
        LeftStick = 7,
        RightStick = 8,
        LeftShoulder = 9,
        RightShoulder = 10,
        DpadUp = 11,
        DpadDown = 12,
        DpadLeft = 13,
        DpadRight = 14,
        Misc1 = 15,
        RightPaddle1 = 16,
        LeftPaddle1 = 17,
        RightPaddle2 = 18,
        LeftPaddle2 = 19,
        Touchpad = 20,
        Misc2 = 21,
        Misc3 = 22,
        Misc4 = 23,
        Misc5 = 24,
        Misc6 = 25,
        LeftTrigger = 26,
        RightTrigger = 27
    };

    enum class SdlGamepadAxis : std::int32_t
    {
        LeftX = 0,
        LeftY = 1,
        RightX = 2,
        RightY = 3,
        LeftTrigger = 4,
        RightTrigger = 5
    };

    enum class SdlGamepadSide : std::int32_t
    {
        Left = 0,
        Right = 1,
        Both = 2
    };

    enum class SdlGamepadConnection : std::int32_t
    {
        Unknown = 0,
        Wired = 1,
        Wireless = 2
    };

    enum class SdlGamepadPower : std::int32_t
    {
        Unknown = 0,
        OnBattery = 1,
        NoBattery = 2,
        Charging = 3,
        Charged = 4
    };

    enum class SdlGamepadCapability : std::int32_t
    {
        Rumble = 1,
        TriggerRumble = 2,
        ColorLight = 4,
        MonoLight = 8,
        PlayerLight = 16,
        Gyro = 32,
        Accelerometer = 64,
        Touchpad = 128,
        TriggerEffects = 256,
        ForceFeedback = 512
    };

    enum class SdlGamepadMotion : std::int32_t
    {
        Main = 0,
        LeftJoyCon = 1,
        RightJoyCon = 2
    };

    enum class SdlGamepadAimSpace : std::int32_t
    {
        Player = 0,
        Yaw = 1,
        Roll = 2,
        World = 3
    };

    enum class SdlGamepadForce : std::int32_t
    {
        Constant = 0,
        Sine = 1,
        Triangle = 2,
        SawtoothUp = 3,
        SawtoothDown = 4,
        Spring = 5,
        Damper = 6,
        Inertia = 7,
        Friction = 8,
        Ramp = 9
    };

}


namespace gm_structs
{
    struct SdlGamepadOptions;
    struct SdlGamepadEvent;
    struct SdlGamepadInfo;
    struct SdlGamepadState;
    struct SdlGamepadTouch;
    struct SdlGamepadMotionState;
    struct SdlGamepadAimSettings;
    struct SdlGamepadAim;
    struct SdlGamepadCalibration;
    struct SdlGamepadCapture;
    struct SdlGamepadForceSettings;
    struct SdlGamepadVirtualOptions;
    struct SdlGamepadVirtualOutput;

    struct SdlGamepadOptions
    {
        std::optional<std::int32_t> slots;
        std::optional<bool> auto_slots;
        std::optional<bool> joycon_pairs;
        std::optional<bool> joycon_upright;
        std::optional<bool> sensors;
        std::optional<bool> player_lights;
        std::optional<bool> direct;
        std::optional<bool> device_gyro;
        std::optional<bool> exclusive;
        std::optional<bool> android_usb;
    };

    struct SdlGamepadEvent
    {
        gm_enums::SdlGamepadEventType type;
        double pad;
        std::int32_t slot;
        std::int32_t value;
        std::int32_t power;
        std::string name;
    };

    struct SdlGamepadInfo
    {
        double pad;
        std::int32_t slot;
        std::string name;
        std::int32_t type;
        bool mapped;
        std::int32_t vendor;
        std::int32_t product;
        std::int32_t version;
        std::int32_t firmware;
        std::string guid;
        std::string serial;
        std::string path;
        std::int32_t connection;
        bool steam;
        bool virtual_pad;
        std::int32_t capabilities;
        std::int32_t buttons;
        std::int32_t axes;
        std::int32_t touchpads;
        std::int32_t touch_fingers;
        double gyro_rate;
        std::int32_t battery;
        std::int32_t power;
    };

    struct SdlGamepadState
    {
        std::int32_t buttons;
        std::int32_t pressed;
        std::int32_t released;
        double left_x;
        double left_y;
        double right_x;
        double right_y;
        double left_trigger;
        double right_trigger;
    };

    struct SdlGamepadTouch
    {
        bool down;
        double x;
        double y;
        double pressure;
        double dx;
        double dy;
    };

    struct SdlGamepadMotionState
    {
        double gyro_x;
        double gyro_y;
        double gyro_z;
        double accel_x;
        double accel_y;
        double accel_z;
        double gravity_x;
        double gravity_y;
        double gravity_z;
        double pitch;
        double yaw;
        double roll;
        double qw;
        double qx;
        double qy;
        double qz;
        double turned_x;
        double turned_y;
        double turned_z;
        std::int32_t samples;
        bool still;
        bool calibrated;
    };

    struct SdlGamepadAimSettings
    {
        std::optional<gm_enums::SdlGamepadAimSpace> space;
        std::optional<gm_enums::SdlGamepadMotion> source;
        std::optional<double> sensitivity;
        std::optional<double> vertical;
        std::optional<double> fast_sensitivity;
        std::optional<double> slow_speed;
        std::optional<double> fast_speed;
        std::optional<double> tighten;
        std::optional<double> smooth;
        std::optional<double> smooth_time;
        std::optional<bool> invert_x;
        std::optional<bool> invert_y;
    };

    struct SdlGamepadAim
    {
        double x;
        double y;
    };

    struct SdlGamepadCalibration
    {
        bool success;
        std::int32_t error;
        std::string message;
        double pad;
        double offset_x;
        double offset_y;
        double offset_z;
        double noise;
        std::int32_t samples;
    };

    struct SdlGamepadCapture
    {
        bool success;
        std::int32_t error;
        std::string message;
        double pad;
        std::string source;
        std::string axis;
    };

    struct SdlGamepadForceSettings
    {
        std::optional<double> strength;
        std::optional<double> end_strength;
        std::optional<double> direction;
        std::optional<double> length;
        std::optional<double> period;
        std::optional<double> fade_in;
        std::optional<double> fade_out;
        std::optional<double> center;
        std::optional<double> dead;
    };

    struct SdlGamepadVirtualOptions
    {
        std::optional<std::string> name;
        std::optional<gm_enums::SdlGamepadType> type;
        std::optional<bool> sensors;
        std::optional<bool> touchpad;
        std::optional<bool> unmapped;
    };

    struct SdlGamepadVirtualOutput
    {
        double rumble_low;
        double rumble_high;
        double rumble_left;
        double rumble_right;
        std::int32_t color;
        std::int32_t player;
        bool sensors;
        std::int32_t effects;
        std::string effect;
    };

}

namespace gm::wire::codec
{
    template<>
    inline void writeValue<gm_structs::SdlGamepadOptions>(gm::byteio::IByteWriter& _buf, const gm_structs::SdlGamepadOptions& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.slots);
        gm::wire::codec::writeValue(_buf, obj.auto_slots);
        gm::wire::codec::writeValue(_buf, obj.joycon_pairs);
        gm::wire::codec::writeValue(_buf, obj.joycon_upright);
        gm::wire::codec::writeValue(_buf, obj.sensors);
        gm::wire::codec::writeValue(_buf, obj.player_lights);
        gm::wire::codec::writeValue(_buf, obj.direct);
        gm::wire::codec::writeValue(_buf, obj.device_gyro);
        gm::wire::codec::writeValue(_buf, obj.exclusive);
        gm::wire::codec::writeValue(_buf, obj.android_usb);
    }

    template<>
    inline gm_structs::SdlGamepadOptions readValue<gm_structs::SdlGamepadOptions>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::SdlGamepadOptions obj;
        obj.slots = gm::wire::codec::readOptional<std::int32_t>(_buf);
        obj.auto_slots = gm::wire::codec::readOptional<bool>(_buf);
        obj.joycon_pairs = gm::wire::codec::readOptional<bool>(_buf);
        obj.joycon_upright = gm::wire::codec::readOptional<bool>(_buf);
        obj.sensors = gm::wire::codec::readOptional<bool>(_buf);
        obj.player_lights = gm::wire::codec::readOptional<bool>(_buf);
        obj.direct = gm::wire::codec::readOptional<bool>(_buf);
        obj.device_gyro = gm::wire::codec::readOptional<bool>(_buf);
        obj.exclusive = gm::wire::codec::readOptional<bool>(_buf);
        obj.android_usb = gm::wire::codec::readOptional<bool>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::SdlGamepadEvent>(gm::byteio::IByteWriter& _buf, const gm_structs::SdlGamepadEvent& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.type);
        gm::wire::codec::writeValue(_buf, obj.pad);
        gm::wire::codec::writeValue(_buf, obj.slot);
        gm::wire::codec::writeValue(_buf, obj.value);
        gm::wire::codec::writeValue(_buf, obj.power);
        gm::wire::codec::writeValue(_buf, obj.name);
    }

    template<>
    inline gm_structs::SdlGamepadEvent readValue<gm_structs::SdlGamepadEvent>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::SdlGamepadEvent obj;
        obj.type = gm::wire::codec::readValue<gm_enums::SdlGamepadEventType>(_buf);
        obj.pad = gm::wire::codec::readValue<double>(_buf);
        obj.slot = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.value = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.power = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.name = gm::wire::codec::readValue<std::string>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::SdlGamepadInfo>(gm::byteio::IByteWriter& _buf, const gm_structs::SdlGamepadInfo& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.pad);
        gm::wire::codec::writeValue(_buf, obj.slot);
        gm::wire::codec::writeValue(_buf, obj.name);
        gm::wire::codec::writeValue(_buf, obj.type);
        gm::wire::codec::writeValue(_buf, obj.mapped);
        gm::wire::codec::writeValue(_buf, obj.vendor);
        gm::wire::codec::writeValue(_buf, obj.product);
        gm::wire::codec::writeValue(_buf, obj.version);
        gm::wire::codec::writeValue(_buf, obj.firmware);
        gm::wire::codec::writeValue(_buf, obj.guid);
        gm::wire::codec::writeValue(_buf, obj.serial);
        gm::wire::codec::writeValue(_buf, obj.path);
        gm::wire::codec::writeValue(_buf, obj.connection);
        gm::wire::codec::writeValue(_buf, obj.steam);
        gm::wire::codec::writeValue(_buf, obj.virtual_pad);
        gm::wire::codec::writeValue(_buf, obj.capabilities);
        gm::wire::codec::writeValue(_buf, obj.buttons);
        gm::wire::codec::writeValue(_buf, obj.axes);
        gm::wire::codec::writeValue(_buf, obj.touchpads);
        gm::wire::codec::writeValue(_buf, obj.touch_fingers);
        gm::wire::codec::writeValue(_buf, obj.gyro_rate);
        gm::wire::codec::writeValue(_buf, obj.battery);
        gm::wire::codec::writeValue(_buf, obj.power);
    }

    template<>
    inline gm_structs::SdlGamepadInfo readValue<gm_structs::SdlGamepadInfo>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::SdlGamepadInfo obj;
        obj.pad = gm::wire::codec::readValue<double>(_buf);
        obj.slot = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.name = gm::wire::codec::readValue<std::string>(_buf);
        obj.type = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.mapped = gm::wire::codec::readValue<bool>(_buf);
        obj.vendor = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.product = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.version = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.firmware = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.guid = gm::wire::codec::readValue<std::string>(_buf);
        obj.serial = gm::wire::codec::readValue<std::string>(_buf);
        obj.path = gm::wire::codec::readValue<std::string>(_buf);
        obj.connection = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.steam = gm::wire::codec::readValue<bool>(_buf);
        obj.virtual_pad = gm::wire::codec::readValue<bool>(_buf);
        obj.capabilities = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.buttons = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.axes = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.touchpads = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.touch_fingers = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.gyro_rate = gm::wire::codec::readValue<double>(_buf);
        obj.battery = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.power = gm::wire::codec::readValue<std::int32_t>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::SdlGamepadState>(gm::byteio::IByteWriter& _buf, const gm_structs::SdlGamepadState& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.buttons);
        gm::wire::codec::writeValue(_buf, obj.pressed);
        gm::wire::codec::writeValue(_buf, obj.released);
        gm::wire::codec::writeValue(_buf, obj.left_x);
        gm::wire::codec::writeValue(_buf, obj.left_y);
        gm::wire::codec::writeValue(_buf, obj.right_x);
        gm::wire::codec::writeValue(_buf, obj.right_y);
        gm::wire::codec::writeValue(_buf, obj.left_trigger);
        gm::wire::codec::writeValue(_buf, obj.right_trigger);
    }

    template<>
    inline gm_structs::SdlGamepadState readValue<gm_structs::SdlGamepadState>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::SdlGamepadState obj;
        obj.buttons = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.pressed = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.released = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.left_x = gm::wire::codec::readValue<double>(_buf);
        obj.left_y = gm::wire::codec::readValue<double>(_buf);
        obj.right_x = gm::wire::codec::readValue<double>(_buf);
        obj.right_y = gm::wire::codec::readValue<double>(_buf);
        obj.left_trigger = gm::wire::codec::readValue<double>(_buf);
        obj.right_trigger = gm::wire::codec::readValue<double>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::SdlGamepadTouch>(gm::byteio::IByteWriter& _buf, const gm_structs::SdlGamepadTouch& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.down);
        gm::wire::codec::writeValue(_buf, obj.x);
        gm::wire::codec::writeValue(_buf, obj.y);
        gm::wire::codec::writeValue(_buf, obj.pressure);
        gm::wire::codec::writeValue(_buf, obj.dx);
        gm::wire::codec::writeValue(_buf, obj.dy);
    }

    template<>
    inline gm_structs::SdlGamepadTouch readValue<gm_structs::SdlGamepadTouch>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::SdlGamepadTouch obj;
        obj.down = gm::wire::codec::readValue<bool>(_buf);
        obj.x = gm::wire::codec::readValue<double>(_buf);
        obj.y = gm::wire::codec::readValue<double>(_buf);
        obj.pressure = gm::wire::codec::readValue<double>(_buf);
        obj.dx = gm::wire::codec::readValue<double>(_buf);
        obj.dy = gm::wire::codec::readValue<double>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::SdlGamepadMotionState>(gm::byteio::IByteWriter& _buf, const gm_structs::SdlGamepadMotionState& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.gyro_x);
        gm::wire::codec::writeValue(_buf, obj.gyro_y);
        gm::wire::codec::writeValue(_buf, obj.gyro_z);
        gm::wire::codec::writeValue(_buf, obj.accel_x);
        gm::wire::codec::writeValue(_buf, obj.accel_y);
        gm::wire::codec::writeValue(_buf, obj.accel_z);
        gm::wire::codec::writeValue(_buf, obj.gravity_x);
        gm::wire::codec::writeValue(_buf, obj.gravity_y);
        gm::wire::codec::writeValue(_buf, obj.gravity_z);
        gm::wire::codec::writeValue(_buf, obj.pitch);
        gm::wire::codec::writeValue(_buf, obj.yaw);
        gm::wire::codec::writeValue(_buf, obj.roll);
        gm::wire::codec::writeValue(_buf, obj.qw);
        gm::wire::codec::writeValue(_buf, obj.qx);
        gm::wire::codec::writeValue(_buf, obj.qy);
        gm::wire::codec::writeValue(_buf, obj.qz);
        gm::wire::codec::writeValue(_buf, obj.turned_x);
        gm::wire::codec::writeValue(_buf, obj.turned_y);
        gm::wire::codec::writeValue(_buf, obj.turned_z);
        gm::wire::codec::writeValue(_buf, obj.samples);
        gm::wire::codec::writeValue(_buf, obj.still);
        gm::wire::codec::writeValue(_buf, obj.calibrated);
    }

    template<>
    inline gm_structs::SdlGamepadMotionState readValue<gm_structs::SdlGamepadMotionState>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::SdlGamepadMotionState obj;
        obj.gyro_x = gm::wire::codec::readValue<double>(_buf);
        obj.gyro_y = gm::wire::codec::readValue<double>(_buf);
        obj.gyro_z = gm::wire::codec::readValue<double>(_buf);
        obj.accel_x = gm::wire::codec::readValue<double>(_buf);
        obj.accel_y = gm::wire::codec::readValue<double>(_buf);
        obj.accel_z = gm::wire::codec::readValue<double>(_buf);
        obj.gravity_x = gm::wire::codec::readValue<double>(_buf);
        obj.gravity_y = gm::wire::codec::readValue<double>(_buf);
        obj.gravity_z = gm::wire::codec::readValue<double>(_buf);
        obj.pitch = gm::wire::codec::readValue<double>(_buf);
        obj.yaw = gm::wire::codec::readValue<double>(_buf);
        obj.roll = gm::wire::codec::readValue<double>(_buf);
        obj.qw = gm::wire::codec::readValue<double>(_buf);
        obj.qx = gm::wire::codec::readValue<double>(_buf);
        obj.qy = gm::wire::codec::readValue<double>(_buf);
        obj.qz = gm::wire::codec::readValue<double>(_buf);
        obj.turned_x = gm::wire::codec::readValue<double>(_buf);
        obj.turned_y = gm::wire::codec::readValue<double>(_buf);
        obj.turned_z = gm::wire::codec::readValue<double>(_buf);
        obj.samples = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.still = gm::wire::codec::readValue<bool>(_buf);
        obj.calibrated = gm::wire::codec::readValue<bool>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::SdlGamepadAimSettings>(gm::byteio::IByteWriter& _buf, const gm_structs::SdlGamepadAimSettings& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.space);
        gm::wire::codec::writeValue(_buf, obj.source);
        gm::wire::codec::writeValue(_buf, obj.sensitivity);
        gm::wire::codec::writeValue(_buf, obj.vertical);
        gm::wire::codec::writeValue(_buf, obj.fast_sensitivity);
        gm::wire::codec::writeValue(_buf, obj.slow_speed);
        gm::wire::codec::writeValue(_buf, obj.fast_speed);
        gm::wire::codec::writeValue(_buf, obj.tighten);
        gm::wire::codec::writeValue(_buf, obj.smooth);
        gm::wire::codec::writeValue(_buf, obj.smooth_time);
        gm::wire::codec::writeValue(_buf, obj.invert_x);
        gm::wire::codec::writeValue(_buf, obj.invert_y);
    }

    template<>
    inline gm_structs::SdlGamepadAimSettings readValue<gm_structs::SdlGamepadAimSettings>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::SdlGamepadAimSettings obj;
        obj.space = gm::wire::codec::readOptional<gm_enums::SdlGamepadAimSpace>(_buf);
        obj.source = gm::wire::codec::readOptional<gm_enums::SdlGamepadMotion>(_buf);
        obj.sensitivity = gm::wire::codec::readOptional<double>(_buf);
        obj.vertical = gm::wire::codec::readOptional<double>(_buf);
        obj.fast_sensitivity = gm::wire::codec::readOptional<double>(_buf);
        obj.slow_speed = gm::wire::codec::readOptional<double>(_buf);
        obj.fast_speed = gm::wire::codec::readOptional<double>(_buf);
        obj.tighten = gm::wire::codec::readOptional<double>(_buf);
        obj.smooth = gm::wire::codec::readOptional<double>(_buf);
        obj.smooth_time = gm::wire::codec::readOptional<double>(_buf);
        obj.invert_x = gm::wire::codec::readOptional<bool>(_buf);
        obj.invert_y = gm::wire::codec::readOptional<bool>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::SdlGamepadAim>(gm::byteio::IByteWriter& _buf, const gm_structs::SdlGamepadAim& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.x);
        gm::wire::codec::writeValue(_buf, obj.y);
    }

    template<>
    inline gm_structs::SdlGamepadAim readValue<gm_structs::SdlGamepadAim>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::SdlGamepadAim obj;
        obj.x = gm::wire::codec::readValue<double>(_buf);
        obj.y = gm::wire::codec::readValue<double>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::SdlGamepadCalibration>(gm::byteio::IByteWriter& _buf, const gm_structs::SdlGamepadCalibration& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.success);
        gm::wire::codec::writeValue(_buf, obj.error);
        gm::wire::codec::writeValue(_buf, obj.message);
        gm::wire::codec::writeValue(_buf, obj.pad);
        gm::wire::codec::writeValue(_buf, obj.offset_x);
        gm::wire::codec::writeValue(_buf, obj.offset_y);
        gm::wire::codec::writeValue(_buf, obj.offset_z);
        gm::wire::codec::writeValue(_buf, obj.noise);
        gm::wire::codec::writeValue(_buf, obj.samples);
    }

    template<>
    inline gm_structs::SdlGamepadCalibration readValue<gm_structs::SdlGamepadCalibration>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::SdlGamepadCalibration obj;
        obj.success = gm::wire::codec::readValue<bool>(_buf);
        obj.error = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.message = gm::wire::codec::readValue<std::string>(_buf);
        obj.pad = gm::wire::codec::readValue<double>(_buf);
        obj.offset_x = gm::wire::codec::readValue<double>(_buf);
        obj.offset_y = gm::wire::codec::readValue<double>(_buf);
        obj.offset_z = gm::wire::codec::readValue<double>(_buf);
        obj.noise = gm::wire::codec::readValue<double>(_buf);
        obj.samples = gm::wire::codec::readValue<std::int32_t>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::SdlGamepadCapture>(gm::byteio::IByteWriter& _buf, const gm_structs::SdlGamepadCapture& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.success);
        gm::wire::codec::writeValue(_buf, obj.error);
        gm::wire::codec::writeValue(_buf, obj.message);
        gm::wire::codec::writeValue(_buf, obj.pad);
        gm::wire::codec::writeValue(_buf, obj.source);
        gm::wire::codec::writeValue(_buf, obj.axis);
    }

    template<>
    inline gm_structs::SdlGamepadCapture readValue<gm_structs::SdlGamepadCapture>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::SdlGamepadCapture obj;
        obj.success = gm::wire::codec::readValue<bool>(_buf);
        obj.error = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.message = gm::wire::codec::readValue<std::string>(_buf);
        obj.pad = gm::wire::codec::readValue<double>(_buf);
        obj.source = gm::wire::codec::readValue<std::string>(_buf);
        obj.axis = gm::wire::codec::readValue<std::string>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::SdlGamepadForceSettings>(gm::byteio::IByteWriter& _buf, const gm_structs::SdlGamepadForceSettings& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.strength);
        gm::wire::codec::writeValue(_buf, obj.end_strength);
        gm::wire::codec::writeValue(_buf, obj.direction);
        gm::wire::codec::writeValue(_buf, obj.length);
        gm::wire::codec::writeValue(_buf, obj.period);
        gm::wire::codec::writeValue(_buf, obj.fade_in);
        gm::wire::codec::writeValue(_buf, obj.fade_out);
        gm::wire::codec::writeValue(_buf, obj.center);
        gm::wire::codec::writeValue(_buf, obj.dead);
    }

    template<>
    inline gm_structs::SdlGamepadForceSettings readValue<gm_structs::SdlGamepadForceSettings>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::SdlGamepadForceSettings obj;
        obj.strength = gm::wire::codec::readOptional<double>(_buf);
        obj.end_strength = gm::wire::codec::readOptional<double>(_buf);
        obj.direction = gm::wire::codec::readOptional<double>(_buf);
        obj.length = gm::wire::codec::readOptional<double>(_buf);
        obj.period = gm::wire::codec::readOptional<double>(_buf);
        obj.fade_in = gm::wire::codec::readOptional<double>(_buf);
        obj.fade_out = gm::wire::codec::readOptional<double>(_buf);
        obj.center = gm::wire::codec::readOptional<double>(_buf);
        obj.dead = gm::wire::codec::readOptional<double>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::SdlGamepadVirtualOptions>(gm::byteio::IByteWriter& _buf, const gm_structs::SdlGamepadVirtualOptions& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.name);
        gm::wire::codec::writeValue(_buf, obj.type);
        gm::wire::codec::writeValue(_buf, obj.sensors);
        gm::wire::codec::writeValue(_buf, obj.touchpad);
        gm::wire::codec::writeValue(_buf, obj.unmapped);
    }

    template<>
    inline gm_structs::SdlGamepadVirtualOptions readValue<gm_structs::SdlGamepadVirtualOptions>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::SdlGamepadVirtualOptions obj;
        obj.name = gm::wire::codec::readOptional<std::string>(_buf);
        obj.type = gm::wire::codec::readOptional<gm_enums::SdlGamepadType>(_buf);
        obj.sensors = gm::wire::codec::readOptional<bool>(_buf);
        obj.touchpad = gm::wire::codec::readOptional<bool>(_buf);
        obj.unmapped = gm::wire::codec::readOptional<bool>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::SdlGamepadVirtualOutput>(gm::byteio::IByteWriter& _buf, const gm_structs::SdlGamepadVirtualOutput& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.rumble_low);
        gm::wire::codec::writeValue(_buf, obj.rumble_high);
        gm::wire::codec::writeValue(_buf, obj.rumble_left);
        gm::wire::codec::writeValue(_buf, obj.rumble_right);
        gm::wire::codec::writeValue(_buf, obj.color);
        gm::wire::codec::writeValue(_buf, obj.player);
        gm::wire::codec::writeValue(_buf, obj.sensors);
        gm::wire::codec::writeValue(_buf, obj.effects);
        gm::wire::codec::writeValue(_buf, obj.effect);
    }

    template<>
    inline gm_structs::SdlGamepadVirtualOutput readValue<gm_structs::SdlGamepadVirtualOutput>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::SdlGamepadVirtualOutput obj;
        obj.rumble_low = gm::wire::codec::readValue<double>(_buf);
        obj.rumble_high = gm::wire::codec::readValue<double>(_buf);
        obj.rumble_left = gm::wire::codec::readValue<double>(_buf);
        obj.rumble_right = gm::wire::codec::readValue<double>(_buf);
        obj.color = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.player = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.sensors = gm::wire::codec::readValue<bool>(_buf);
        obj.effects = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.effect = gm::wire::codec::readValue<std::string>(_buf);
        return obj;
    }

}

namespace gm::wire::details
{
    template<>
    struct gm_struct_traits<gm_structs::SdlGamepadOptions>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 0;
    };

    template<>
    struct gm_struct_traits<gm_structs::SdlGamepadEvent>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 1;
    };

    template<>
    struct gm_struct_traits<gm_structs::SdlGamepadInfo>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 2;
    };

    template<>
    struct gm_struct_traits<gm_structs::SdlGamepadState>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 3;
    };

    template<>
    struct gm_struct_traits<gm_structs::SdlGamepadTouch>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 4;
    };

    template<>
    struct gm_struct_traits<gm_structs::SdlGamepadMotionState>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 5;
    };

    template<>
    struct gm_struct_traits<gm_structs::SdlGamepadAimSettings>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 6;
    };

    template<>
    struct gm_struct_traits<gm_structs::SdlGamepadAim>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 7;
    };

    template<>
    struct gm_struct_traits<gm_structs::SdlGamepadCalibration>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 8;
    };

    template<>
    struct gm_struct_traits<gm_structs::SdlGamepadCapture>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 9;
    };

    template<>
    struct gm_struct_traits<gm_structs::SdlGamepadForceSettings>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 10;
    };

    template<>
    struct gm_struct_traits<gm_structs::SdlGamepadVirtualOptions>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 11;
    };

    template<>
    struct gm_struct_traits<gm_structs::SdlGamepadVirtualOutput>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 12;
    };

}

std::string sdl_gamepad_get_version();
std::string sdl_gamepad_get_sdl_version();
std::int32_t sdl_gamepad_init(const std::optional<gm_structs::SdlGamepadOptions>& options, const std::optional<gm::wire::GMFunction>& callback);
bool sdl_gamepad_is_ready();
void sdl_gamepad_shutdown();
std::int32_t sdl_gamepad_update();
std::string sdl_gamepad_last_error();
std::int32_t sdl_gamepad_set_hint(std::string_view name, std::string_view value);
std::int32_t sdl_gamepad_set_exclusive(bool exclusive);
std::int32_t sdl_gamepad_count();
double sdl_gamepad_at(std::int32_t index);
std::optional<gm_structs::SdlGamepadInfo> sdl_gamepad_get_info(double pad);
bool sdl_gamepad_is_connected(double pad);
std::string sdl_gamepad_get_name(double pad);
std::int32_t sdl_gamepad_get_type(double pad);
bool sdl_gamepad_can(double pad, std::int32_t capability);
std::int32_t sdl_gamepad_get_battery(double pad);
std::int32_t sdl_gamepad_get_power(double pad);
double sdl_gamepad_in_slot(std::int32_t slot);
std::int32_t sdl_gamepad_get_slot(double pad);
std::int32_t sdl_gamepad_set_slot(double pad, std::int32_t slot);
double sdl_gamepad_find_pressed(std::int32_t button, bool without_slot);
std::optional<gm_structs::SdlGamepadState> sdl_gamepad_get_state(double pad);
bool sdl_gamepad_button(double pad, std::int32_t button);
bool sdl_gamepad_button_pressed(double pad, std::int32_t button);
bool sdl_gamepad_button_released(double pad, std::int32_t button);
double sdl_gamepad_button_time(double pad, std::int32_t button);
double sdl_gamepad_axis(double pad, std::int32_t axis);
double sdl_gamepad_axis_raw(double pad, std::int32_t axis);
std::int32_t sdl_gamepad_set_deadzone(double pad, double stick, double outer, double trigger);
std::int32_t sdl_gamepad_set_trigger_point(double pad, double point);
std::optional<gm_structs::SdlGamepadTouch> sdl_gamepad_get_touch(double pad, std::int32_t touchpad, std::int32_t finger);
std::string sdl_gamepad_button_label(double pad, std::int32_t button);
std::string sdl_gamepad_button_glyph(double pad, std::int32_t button);
std::string sdl_gamepad_axis_label(double pad, std::int32_t axis);
std::string sdl_gamepad_axis_glyph(double pad, std::int32_t axis);
std::string sdl_gamepad_type_label(std::int32_t type, std::int32_t button);
std::string sdl_gamepad_type_glyph(std::int32_t type, std::int32_t button);
std::string sdl_gamepad_type_name(std::int32_t type);
std::int32_t sdl_gamepad_get_confirm_button(double pad);
std::int32_t sdl_gamepad_rumble(double pad, double low, double high, double seconds);
std::int32_t sdl_gamepad_rumble_triggers(double pad, double left, double right, double seconds);
std::int32_t sdl_gamepad_rumble_stop(double pad);
std::int32_t sdl_gamepad_set_light(double pad, double color);
std::int32_t sdl_gamepad_set_player_lights(double pad, std::int32_t lights);
std::int32_t sdl_gamepad_set_microphone_light(double pad, std::int32_t mode);
std::int32_t sdl_gamepad_trigger_off(double pad, std::int32_t side);
std::int32_t sdl_gamepad_trigger_feedback(double pad, std::int32_t side, std::int32_t start, std::int32_t strength);
std::int32_t sdl_gamepad_trigger_slope(double pad, std::int32_t side, std::int32_t start, std::int32_t finish, std::int32_t start_strength, std::int32_t finish_strength);
std::int32_t sdl_gamepad_trigger_weapon(double pad, std::int32_t side, std::int32_t start, std::int32_t finish, std::int32_t strength);
std::int32_t sdl_gamepad_trigger_vibration(double pad, std::int32_t side, std::int32_t start, std::int32_t strength, std::int32_t frequency);
std::int32_t sdl_gamepad_trigger_positions(double pad, std::int32_t side, const std::vector<double>& strengths);
std::int32_t sdl_gamepad_trigger_positions_vibration(double pad, std::int32_t side, const std::vector<double>& strengths, std::int32_t frequency);
std::int32_t sdl_gamepad_trigger_raw(double pad, std::int32_t side, const std::vector<double>& bytes);
std::int32_t sdl_gamepad_set_sensors(double pad, bool on);
std::optional<gm_structs::SdlGamepadMotionState> sdl_gamepad_get_motion(double pad, std::int32_t source);
std::int32_t sdl_gamepad_motion_reset(double pad);
std::int32_t sdl_gamepad_calibrate(double pad, double seconds, const gm::wire::GMFunction& callback);
std::int32_t sdl_gamepad_calibrate_cancel(double pad);
std::int32_t sdl_gamepad_set_auto_calibrate(double pad, bool on);
std::int32_t sdl_gamepad_set_gyro_offset(double pad, double x, double y, double z);
std::int32_t sdl_gamepad_aim_set(double pad, const std::optional<gm_structs::SdlGamepadAimSettings>& settings);
std::optional<gm_structs::SdlGamepadAim> sdl_gamepad_aim(double pad);
double sdl_gamepad_flick_stick(double pad, std::int32_t side, double seconds);
std::int32_t sdl_gamepad_add_mappings(std::string_view text);
std::string sdl_gamepad_get_mapping(double pad);
std::int32_t sdl_gamepad_set_mapping(double pad, std::string_view mapping);
std::string sdl_gamepad_export_mappings();
std::int32_t sdl_gamepad_capture(double pad, double seconds, const gm::wire::GMFunction& callback);
std::int32_t sdl_gamepad_capture_cancel(double pad);
std::int32_t sdl_gamepad_bind(double pad, std::string_view target, std::string_view source);
std::string sdl_gamepad_get_binding(double pad, std::string_view target);
std::string sdl_gamepad_button_target(std::int32_t button);
std::string sdl_gamepad_axis_target(std::int32_t axis);
std::int32_t sdl_gamepad_raw_axis_count(double pad);
std::int32_t sdl_gamepad_raw_button_count(double pad);
std::int32_t sdl_gamepad_raw_hat_count(double pad);
double sdl_gamepad_raw_axis(double pad, std::int32_t axis);
bool sdl_gamepad_raw_button(double pad, std::int32_t button);
std::int32_t sdl_gamepad_raw_hat(double pad, std::int32_t hat);
bool sdl_gamepad_force_can(double pad, std::int32_t force);
std::int32_t sdl_gamepad_force_create(double pad, std::int32_t force, const std::optional<gm_structs::SdlGamepadForceSettings>& settings);
std::int32_t sdl_gamepad_force_update(double pad, std::int32_t effect, const std::optional<gm_structs::SdlGamepadForceSettings>& settings);
std::int32_t sdl_gamepad_force_run(double pad, std::int32_t effect, std::int32_t times);
std::int32_t sdl_gamepad_force_stop(double pad, std::int32_t effect);
std::int32_t sdl_gamepad_force_destroy(double pad, std::int32_t effect);
std::int32_t sdl_gamepad_force_set_gain(double pad, double gain);
std::int32_t sdl_gamepad_force_set_center(double pad, double strength);
double sdl_gamepad_virtual_create(const std::optional<gm_structs::SdlGamepadVirtualOptions>& options);
std::int32_t sdl_gamepad_virtual_destroy(double pad);
std::int32_t sdl_gamepad_virtual_button(double pad, std::int32_t button, bool down);
std::int32_t sdl_gamepad_virtual_axis(double pad, std::int32_t axis, double value);
std::int32_t sdl_gamepad_virtual_touch(double pad, std::int32_t finger, bool down, double x, double y);
std::int32_t sdl_gamepad_virtual_motion(double pad, double seconds, double gyro_x, double gyro_y, double gyro_z, double accel_x, double accel_y, double accel_z);
std::int32_t sdl_gamepad_virtual_raw(double pad, std::int32_t kind, std::int32_t index, double value);
std::optional<gm_structs::SdlGamepadVirtualOutput> sdl_gamepad_virtual_get_output(double pad);
