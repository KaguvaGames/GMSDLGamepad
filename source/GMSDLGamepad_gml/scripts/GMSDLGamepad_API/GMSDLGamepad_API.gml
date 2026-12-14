// ##### extgen :: Auto-generated file do not edit!! #####

// #####################################################################
// # Macros
// #####################################################################

// #####################################################################
// # Enums
// #####################################################################

enum SdlGamepadError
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
}

enum SdlGamepadEventType
{
    Connected = 0,
    Disconnected = 1,
    Remapped = 2,
    Battery = 3,
    SlotChanged = 4
}

enum SdlGamepadType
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
}

enum SdlGamepadButton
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
}

enum SdlGamepadAxis
{
    LeftX = 0,
    LeftY = 1,
    RightX = 2,
    RightY = 3,
    LeftTrigger = 4,
    RightTrigger = 5
}

enum SdlGamepadSide
{
    Left = 0,
    Right = 1,
    Both = 2
}

enum SdlGamepadConnection
{
    Unknown = 0,
    Wired = 1,
    Wireless = 2
}

enum SdlGamepadPower
{
    Unknown = 0,
    OnBattery = 1,
    NoBattery = 2,
    Charging = 3,
    Charged = 4
}

enum SdlGamepadCapability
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
}

enum SdlGamepadMotion
{
    Main = 0,
    LeftJoyCon = 1,
    RightJoyCon = 2
}

enum SdlGamepadAimSpace
{
    Player = 0,
    Yaw = 1,
    Roll = 2,
    World = 3
}

enum SdlGamepadForce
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
}

// #####################################################################
// # Constructors
// #####################################################################

/**
 * @returns {Struct.SdlGamepadOptions}
 */
function SdlGamepadOptions() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 4162206557;

    self.slots = undefined;
    self.auto_slots = undefined;
    self.joycon_pairs = undefined;
    self.joycon_upright = undefined;
    self.sensors = undefined;
    self.player_lights = undefined;
    self.direct = undefined;
    self.device_gyro = undefined;
    self.exclusive = undefined;
    self.android_usb = undefined;

}

/**
 * @returns {Struct.SdlGamepadEvent}
 */
function SdlGamepadEvent() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 3563077095;

    self.type = undefined;
    self.pad = undefined;
    self.slot = undefined;
    self.value = undefined;
    self.power = undefined;
    self.name = undefined;

}

/**
 * @returns {Struct.SdlGamepadInfo}
 */
function SdlGamepadInfo() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 439155389;

    self.pad = undefined;
    self.slot = undefined;
    self.name = undefined;
    self.type = undefined;
    self.mapped = undefined;
    self.vendor = undefined;
    self.product = undefined;
    self.version = undefined;
    self.firmware = undefined;
    self.guid = undefined;
    self.serial = undefined;
    self.path = undefined;
    self.connection = undefined;
    self.steam = undefined;
    self.virtual_pad = undefined;
    self.capabilities = undefined;
    self.buttons = undefined;
    self.axes = undefined;
    self.touchpads = undefined;
    self.touch_fingers = undefined;
    self.gyro_rate = undefined;
    self.battery = undefined;
    self.power = undefined;

}

/**
 * @returns {Struct.SdlGamepadState}
 */
function SdlGamepadState() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 1307069422;

    self.buttons = undefined;
    self.pressed = undefined;
    self.released = undefined;
    self.left_x = undefined;
    self.left_y = undefined;
    self.right_x = undefined;
    self.right_y = undefined;
    self.left_trigger = undefined;
    self.right_trigger = undefined;

}

/**
 * @returns {Struct.SdlGamepadTouch}
 */
function SdlGamepadTouch() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 430375632;

    self.down = undefined;
    self.x = undefined;
    self.y = undefined;
    self.pressure = undefined;
    self.dx = undefined;
    self.dy = undefined;

}

/**
 * @returns {Struct.SdlGamepadMotionState}
 */
function SdlGamepadMotionState() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 2923292592;

    self.gyro_x = undefined;
    self.gyro_y = undefined;
    self.gyro_z = undefined;
    self.accel_x = undefined;
    self.accel_y = undefined;
    self.accel_z = undefined;
    self.gravity_x = undefined;
    self.gravity_y = undefined;
    self.gravity_z = undefined;
    self.pitch = undefined;
    self.yaw = undefined;
    self.roll = undefined;
    self.qw = undefined;
    self.qx = undefined;
    self.qy = undefined;
    self.qz = undefined;
    self.turned_x = undefined;
    self.turned_y = undefined;
    self.turned_z = undefined;
    self.samples = undefined;
    self.still = undefined;
    self.calibrated = undefined;

}

/**
 * @returns {Struct.SdlGamepadAimSettings}
 */
function SdlGamepadAimSettings() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 1437277499;

    self.space = undefined;
    self.source = undefined;
    self.sensitivity = undefined;
    self.vertical = undefined;
    self.fast_sensitivity = undefined;
    self.slow_speed = undefined;
    self.fast_speed = undefined;
    self.tighten = undefined;
    self.smooth = undefined;
    self.smooth_time = undefined;
    self.invert_x = undefined;
    self.invert_y = undefined;

}

/**
 * @returns {Struct.SdlGamepadAim}
 */
function SdlGamepadAim() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 1237880014;

    self.x = undefined;
    self.y = undefined;

}

/**
 * @returns {Struct.SdlGamepadCalibration}
 */
function SdlGamepadCalibration() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 2129222959;

    self.success = undefined;
    self.error = undefined;
    self.message = undefined;
    self.pad = undefined;
    self.offset_x = undefined;
    self.offset_y = undefined;
    self.offset_z = undefined;
    self.noise = undefined;
    self.samples = undefined;

}

/**
 * @returns {Struct.SdlGamepadCapture}
 */
function SdlGamepadCapture() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 113482969;

    self.success = undefined;
    self.error = undefined;
    self.message = undefined;
    self.pad = undefined;
    self.source = undefined;
    self.axis = undefined;

}

/**
 * @returns {Struct.SdlGamepadForceSettings}
 */
function SdlGamepadForceSettings() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 3212513521;

    self.strength = undefined;
    self.end_strength = undefined;
    self.direction = undefined;
    self.length = undefined;
    self.period = undefined;
    self.fade_in = undefined;
    self.fade_out = undefined;
    self.center = undefined;
    self.dead = undefined;

}

/**
 * @returns {Struct.SdlGamepadVirtualOptions}
 */
function SdlGamepadVirtualOptions() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 1558574506;

    self.name = undefined;
    self.type = undefined;
    self.sensors = undefined;
    self.touchpad = undefined;
    self.unmapped = undefined;

}

/**
 * @returns {Struct.SdlGamepadVirtualOutput}
 */
function SdlGamepadVirtualOutput() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 1936303897;

    self.rumble_low = undefined;
    self.rumble_high = undefined;
    self.rumble_left = undefined;
    self.rumble_right = undefined;
    self.color = undefined;
    self.player = undefined;
    self.sensors = undefined;
    self.effects = undefined;
    self.effect = undefined;

}

// #####################################################################
// # Codecs
// #####################################################################

/**
 * @func __SdlGamepadOptions_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.SdlGamepadOptions} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __SdlGamepadOptions_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: slots, type: optional<Int32>
        if (is_undefined(self.slots))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.slots)) show_error($"{_where} :: self.slots expected number", true);
            buffer_write(_buffer, buffer_s32, self.slots);
        }

        // field: auto_slots, type: optional<Bool>
        if (is_undefined(self.auto_slots))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.auto_slots)) show_error($"{_where} :: self.auto_slots expected bool", true);
            buffer_write(_buffer, buffer_bool, self.auto_slots);
        }

        // field: joycon_pairs, type: optional<Bool>
        if (is_undefined(self.joycon_pairs))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.joycon_pairs)) show_error($"{_where} :: self.joycon_pairs expected bool", true);
            buffer_write(_buffer, buffer_bool, self.joycon_pairs);
        }

        // field: joycon_upright, type: optional<Bool>
        if (is_undefined(self.joycon_upright))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.joycon_upright)) show_error($"{_where} :: self.joycon_upright expected bool", true);
            buffer_write(_buffer, buffer_bool, self.joycon_upright);
        }

        // field: sensors, type: optional<Bool>
        if (is_undefined(self.sensors))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.sensors)) show_error($"{_where} :: self.sensors expected bool", true);
            buffer_write(_buffer, buffer_bool, self.sensors);
        }

        // field: player_lights, type: optional<Bool>
        if (is_undefined(self.player_lights))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.player_lights)) show_error($"{_where} :: self.player_lights expected bool", true);
            buffer_write(_buffer, buffer_bool, self.player_lights);
        }

        // field: direct, type: optional<Bool>
        if (is_undefined(self.direct))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.direct)) show_error($"{_where} :: self.direct expected bool", true);
            buffer_write(_buffer, buffer_bool, self.direct);
        }

        // field: device_gyro, type: optional<Bool>
        if (is_undefined(self.device_gyro))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.device_gyro)) show_error($"{_where} :: self.device_gyro expected bool", true);
            buffer_write(_buffer, buffer_bool, self.device_gyro);
        }

        // field: exclusive, type: optional<Bool>
        if (is_undefined(self.exclusive))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.exclusive)) show_error($"{_where} :: self.exclusive expected bool", true);
            buffer_write(_buffer, buffer_bool, self.exclusive);
        }

        // field: android_usb, type: optional<Bool>
        if (is_undefined(self.android_usb))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.android_usb)) show_error($"{_where} :: self.android_usb expected bool", true);
            buffer_write(_buffer, buffer_bool, self.android_usb);
        }

    }
}

/**
 * @func __SdlGamepadOptions_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.SdlGamepadOptions}
 * @ignore
 */
function __SdlGamepadOptions_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new SdlGamepadOptions();
    with (_inst)
    {
        // field: slots, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.slots = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.slots = undefined;
        }

        // field: auto_slots, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.auto_slots = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.auto_slots = undefined;
        }

        // field: joycon_pairs, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.joycon_pairs = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.joycon_pairs = undefined;
        }

        // field: joycon_upright, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.joycon_upright = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.joycon_upright = undefined;
        }

        // field: sensors, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.sensors = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.sensors = undefined;
        }

        // field: player_lights, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.player_lights = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.player_lights = undefined;
        }

        // field: direct, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.direct = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.direct = undefined;
        }

        // field: device_gyro, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.device_gyro = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.device_gyro = undefined;
        }

        // field: exclusive, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.exclusive = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.exclusive = undefined;
        }

        // field: android_usb, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.android_usb = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.android_usb = undefined;
        }

    }

    return _inst;
}

/**
 * @func __SdlGamepadEvent_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.SdlGamepadEvent} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __SdlGamepadEvent_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: type, type: enum SdlGamepadEventType

        if (!is_numeric(self.type)) show_error($"{_where} :: self.type expected number", true);
        buffer_write(_buffer, buffer_s32, self.type);

        // field: pad, type: Float64
        if (!is_numeric(self.pad)) show_error($"{_where} :: self.pad expected number", true);
        buffer_write(_buffer, buffer_f64, self.pad);

        // field: slot, type: Int32
        if (!is_numeric(self.slot)) show_error($"{_where} :: self.slot expected number", true);
        buffer_write(_buffer, buffer_s32, self.slot);

        // field: value, type: Int32
        if (!is_numeric(self.value)) show_error($"{_where} :: self.value expected number", true);
        buffer_write(_buffer, buffer_s32, self.value);

        // field: power, type: Int32
        if (!is_numeric(self.power)) show_error($"{_where} :: self.power expected number", true);
        buffer_write(_buffer, buffer_s32, self.power);

        // field: name, type: String
        if (!is_string(self.name)) show_error($"{_where} :: self.name expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.name));
        buffer_write(_buffer, buffer_string, self.name);

    }
}

/**
 * @func __SdlGamepadEvent_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.SdlGamepadEvent}
 * @ignore
 */
function __SdlGamepadEvent_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new SdlGamepadEvent();
    with (_inst)
    {
        // field: type, type: enum SdlGamepadEventType
        self.type = buffer_read(_buffer, buffer_s32);

        // field: pad, type: Float64
        self.pad = buffer_read(_buffer, buffer_f64);

        // field: slot, type: Int32
        self.slot = buffer_read(_buffer, buffer_s32);

        // field: value, type: Int32
        self.value = buffer_read(_buffer, buffer_s32);

        // field: power, type: Int32
        self.power = buffer_read(_buffer, buffer_s32);

        // field: name, type: String
        buffer_read(_buffer, buffer_u32);
        self.name = buffer_read(_buffer, buffer_string);

    }

    return _inst;
}

/**
 * @func __SdlGamepadInfo_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.SdlGamepadInfo} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __SdlGamepadInfo_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: pad, type: Float64
        if (!is_numeric(self.pad)) show_error($"{_where} :: self.pad expected number", true);
        buffer_write(_buffer, buffer_f64, self.pad);

        // field: slot, type: Int32
        if (!is_numeric(self.slot)) show_error($"{_where} :: self.slot expected number", true);
        buffer_write(_buffer, buffer_s32, self.slot);

        // field: name, type: String
        if (!is_string(self.name)) show_error($"{_where} :: self.name expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.name));
        buffer_write(_buffer, buffer_string, self.name);

        // field: type, type: Int32
        if (!is_numeric(self.type)) show_error($"{_where} :: self.type expected number", true);
        buffer_write(_buffer, buffer_s32, self.type);

        // field: mapped, type: Bool
        if (!is_bool(self.mapped)) show_error($"{_where} :: self.mapped expected bool", true);
        buffer_write(_buffer, buffer_bool, self.mapped);

        // field: vendor, type: Int32
        if (!is_numeric(self.vendor)) show_error($"{_where} :: self.vendor expected number", true);
        buffer_write(_buffer, buffer_s32, self.vendor);

        // field: product, type: Int32
        if (!is_numeric(self.product)) show_error($"{_where} :: self.product expected number", true);
        buffer_write(_buffer, buffer_s32, self.product);

        // field: version, type: Int32
        if (!is_numeric(self.version)) show_error($"{_where} :: self.version expected number", true);
        buffer_write(_buffer, buffer_s32, self.version);

        // field: firmware, type: Int32
        if (!is_numeric(self.firmware)) show_error($"{_where} :: self.firmware expected number", true);
        buffer_write(_buffer, buffer_s32, self.firmware);

        // field: guid, type: String
        if (!is_string(self.guid)) show_error($"{_where} :: self.guid expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.guid));
        buffer_write(_buffer, buffer_string, self.guid);

        // field: serial, type: String
        if (!is_string(self.serial)) show_error($"{_where} :: self.serial expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.serial));
        buffer_write(_buffer, buffer_string, self.serial);

        // field: path, type: String
        if (!is_string(self.path)) show_error($"{_where} :: self.path expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.path));
        buffer_write(_buffer, buffer_string, self.path);

        // field: connection, type: Int32
        if (!is_numeric(self.connection)) show_error($"{_where} :: self.connection expected number", true);
        buffer_write(_buffer, buffer_s32, self.connection);

        // field: steam, type: Bool
        if (!is_bool(self.steam)) show_error($"{_where} :: self.steam expected bool", true);
        buffer_write(_buffer, buffer_bool, self.steam);

        // field: virtual_pad, type: Bool
        if (!is_bool(self.virtual_pad)) show_error($"{_where} :: self.virtual_pad expected bool", true);
        buffer_write(_buffer, buffer_bool, self.virtual_pad);

        // field: capabilities, type: Int32
        if (!is_numeric(self.capabilities)) show_error($"{_where} :: self.capabilities expected number", true);
        buffer_write(_buffer, buffer_s32, self.capabilities);

        // field: buttons, type: Int32
        if (!is_numeric(self.buttons)) show_error($"{_where} :: self.buttons expected number", true);
        buffer_write(_buffer, buffer_s32, self.buttons);

        // field: axes, type: Int32
        if (!is_numeric(self.axes)) show_error($"{_where} :: self.axes expected number", true);
        buffer_write(_buffer, buffer_s32, self.axes);

        // field: touchpads, type: Int32
        if (!is_numeric(self.touchpads)) show_error($"{_where} :: self.touchpads expected number", true);
        buffer_write(_buffer, buffer_s32, self.touchpads);

        // field: touch_fingers, type: Int32
        if (!is_numeric(self.touch_fingers)) show_error($"{_where} :: self.touch_fingers expected number", true);
        buffer_write(_buffer, buffer_s32, self.touch_fingers);

        // field: gyro_rate, type: Float64
        if (!is_numeric(self.gyro_rate)) show_error($"{_where} :: self.gyro_rate expected number", true);
        buffer_write(_buffer, buffer_f64, self.gyro_rate);

        // field: battery, type: Int32
        if (!is_numeric(self.battery)) show_error($"{_where} :: self.battery expected number", true);
        buffer_write(_buffer, buffer_s32, self.battery);

        // field: power, type: Int32
        if (!is_numeric(self.power)) show_error($"{_where} :: self.power expected number", true);
        buffer_write(_buffer, buffer_s32, self.power);

    }
}

/**
 * @func __SdlGamepadInfo_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.SdlGamepadInfo}
 * @ignore
 */
function __SdlGamepadInfo_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new SdlGamepadInfo();
    with (_inst)
    {
        // field: pad, type: Float64
        self.pad = buffer_read(_buffer, buffer_f64);

        // field: slot, type: Int32
        self.slot = buffer_read(_buffer, buffer_s32);

        // field: name, type: String
        buffer_read(_buffer, buffer_u32);
        self.name = buffer_read(_buffer, buffer_string);

        // field: type, type: Int32
        self.type = buffer_read(_buffer, buffer_s32);

        // field: mapped, type: Bool
        self.mapped = bool(buffer_read(_buffer, buffer_bool));

        // field: vendor, type: Int32
        self.vendor = buffer_read(_buffer, buffer_s32);

        // field: product, type: Int32
        self.product = buffer_read(_buffer, buffer_s32);

        // field: version, type: Int32
        self.version = buffer_read(_buffer, buffer_s32);

        // field: firmware, type: Int32
        self.firmware = buffer_read(_buffer, buffer_s32);

        // field: guid, type: String
        buffer_read(_buffer, buffer_u32);
        self.guid = buffer_read(_buffer, buffer_string);

        // field: serial, type: String
        buffer_read(_buffer, buffer_u32);
        self.serial = buffer_read(_buffer, buffer_string);

        // field: path, type: String
        buffer_read(_buffer, buffer_u32);
        self.path = buffer_read(_buffer, buffer_string);

        // field: connection, type: Int32
        self.connection = buffer_read(_buffer, buffer_s32);

        // field: steam, type: Bool
        self.steam = bool(buffer_read(_buffer, buffer_bool));

        // field: virtual_pad, type: Bool
        self.virtual_pad = bool(buffer_read(_buffer, buffer_bool));

        // field: capabilities, type: Int32
        self.capabilities = buffer_read(_buffer, buffer_s32);

        // field: buttons, type: Int32
        self.buttons = buffer_read(_buffer, buffer_s32);

        // field: axes, type: Int32
        self.axes = buffer_read(_buffer, buffer_s32);

        // field: touchpads, type: Int32
        self.touchpads = buffer_read(_buffer, buffer_s32);

        // field: touch_fingers, type: Int32
        self.touch_fingers = buffer_read(_buffer, buffer_s32);

        // field: gyro_rate, type: Float64
        self.gyro_rate = buffer_read(_buffer, buffer_f64);

        // field: battery, type: Int32
        self.battery = buffer_read(_buffer, buffer_s32);

        // field: power, type: Int32
        self.power = buffer_read(_buffer, buffer_s32);

    }

    return _inst;
}

/**
 * @func __SdlGamepadState_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.SdlGamepadState} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __SdlGamepadState_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: buttons, type: Int32
        if (!is_numeric(self.buttons)) show_error($"{_where} :: self.buttons expected number", true);
        buffer_write(_buffer, buffer_s32, self.buttons);

        // field: pressed, type: Int32
        if (!is_numeric(self.pressed)) show_error($"{_where} :: self.pressed expected number", true);
        buffer_write(_buffer, buffer_s32, self.pressed);

        // field: released, type: Int32
        if (!is_numeric(self.released)) show_error($"{_where} :: self.released expected number", true);
        buffer_write(_buffer, buffer_s32, self.released);

        // field: left_x, type: Float64
        if (!is_numeric(self.left_x)) show_error($"{_where} :: self.left_x expected number", true);
        buffer_write(_buffer, buffer_f64, self.left_x);

        // field: left_y, type: Float64
        if (!is_numeric(self.left_y)) show_error($"{_where} :: self.left_y expected number", true);
        buffer_write(_buffer, buffer_f64, self.left_y);

        // field: right_x, type: Float64
        if (!is_numeric(self.right_x)) show_error($"{_where} :: self.right_x expected number", true);
        buffer_write(_buffer, buffer_f64, self.right_x);

        // field: right_y, type: Float64
        if (!is_numeric(self.right_y)) show_error($"{_where} :: self.right_y expected number", true);
        buffer_write(_buffer, buffer_f64, self.right_y);

        // field: left_trigger, type: Float64
        if (!is_numeric(self.left_trigger)) show_error($"{_where} :: self.left_trigger expected number", true);
        buffer_write(_buffer, buffer_f64, self.left_trigger);

        // field: right_trigger, type: Float64
        if (!is_numeric(self.right_trigger)) show_error($"{_where} :: self.right_trigger expected number", true);
        buffer_write(_buffer, buffer_f64, self.right_trigger);

    }
}

/**
 * @func __SdlGamepadState_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.SdlGamepadState}
 * @ignore
 */
function __SdlGamepadState_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new SdlGamepadState();
    with (_inst)
    {
        // field: buttons, type: Int32
        self.buttons = buffer_read(_buffer, buffer_s32);

        // field: pressed, type: Int32
        self.pressed = buffer_read(_buffer, buffer_s32);

        // field: released, type: Int32
        self.released = buffer_read(_buffer, buffer_s32);

        // field: left_x, type: Float64
        self.left_x = buffer_read(_buffer, buffer_f64);

        // field: left_y, type: Float64
        self.left_y = buffer_read(_buffer, buffer_f64);

        // field: right_x, type: Float64
        self.right_x = buffer_read(_buffer, buffer_f64);

        // field: right_y, type: Float64
        self.right_y = buffer_read(_buffer, buffer_f64);

        // field: left_trigger, type: Float64
        self.left_trigger = buffer_read(_buffer, buffer_f64);

        // field: right_trigger, type: Float64
        self.right_trigger = buffer_read(_buffer, buffer_f64);

    }

    return _inst;
}

/**
 * @func __SdlGamepadTouch_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.SdlGamepadTouch} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __SdlGamepadTouch_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: down, type: Bool
        if (!is_bool(self.down)) show_error($"{_where} :: self.down expected bool", true);
        buffer_write(_buffer, buffer_bool, self.down);

        // field: x, type: Float64
        if (!is_numeric(self.x)) show_error($"{_where} :: self.x expected number", true);
        buffer_write(_buffer, buffer_f64, self.x);

        // field: y, type: Float64
        if (!is_numeric(self.y)) show_error($"{_where} :: self.y expected number", true);
        buffer_write(_buffer, buffer_f64, self.y);

        // field: pressure, type: Float64
        if (!is_numeric(self.pressure)) show_error($"{_where} :: self.pressure expected number", true);
        buffer_write(_buffer, buffer_f64, self.pressure);

        // field: dx, type: Float64
        if (!is_numeric(self.dx)) show_error($"{_where} :: self.dx expected number", true);
        buffer_write(_buffer, buffer_f64, self.dx);

        // field: dy, type: Float64
        if (!is_numeric(self.dy)) show_error($"{_where} :: self.dy expected number", true);
        buffer_write(_buffer, buffer_f64, self.dy);

    }
}

/**
 * @func __SdlGamepadTouch_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.SdlGamepadTouch}
 * @ignore
 */
function __SdlGamepadTouch_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new SdlGamepadTouch();
    with (_inst)
    {
        // field: down, type: Bool
        self.down = bool(buffer_read(_buffer, buffer_bool));

        // field: x, type: Float64
        self.x = buffer_read(_buffer, buffer_f64);

        // field: y, type: Float64
        self.y = buffer_read(_buffer, buffer_f64);

        // field: pressure, type: Float64
        self.pressure = buffer_read(_buffer, buffer_f64);

        // field: dx, type: Float64
        self.dx = buffer_read(_buffer, buffer_f64);

        // field: dy, type: Float64
        self.dy = buffer_read(_buffer, buffer_f64);

    }

    return _inst;
}

/**
 * @func __SdlGamepadMotionState_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.SdlGamepadMotionState} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __SdlGamepadMotionState_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: gyro_x, type: Float64
        if (!is_numeric(self.gyro_x)) show_error($"{_where} :: self.gyro_x expected number", true);
        buffer_write(_buffer, buffer_f64, self.gyro_x);

        // field: gyro_y, type: Float64
        if (!is_numeric(self.gyro_y)) show_error($"{_where} :: self.gyro_y expected number", true);
        buffer_write(_buffer, buffer_f64, self.gyro_y);

        // field: gyro_z, type: Float64
        if (!is_numeric(self.gyro_z)) show_error($"{_where} :: self.gyro_z expected number", true);
        buffer_write(_buffer, buffer_f64, self.gyro_z);

        // field: accel_x, type: Float64
        if (!is_numeric(self.accel_x)) show_error($"{_where} :: self.accel_x expected number", true);
        buffer_write(_buffer, buffer_f64, self.accel_x);

        // field: accel_y, type: Float64
        if (!is_numeric(self.accel_y)) show_error($"{_where} :: self.accel_y expected number", true);
        buffer_write(_buffer, buffer_f64, self.accel_y);

        // field: accel_z, type: Float64
        if (!is_numeric(self.accel_z)) show_error($"{_where} :: self.accel_z expected number", true);
        buffer_write(_buffer, buffer_f64, self.accel_z);

        // field: gravity_x, type: Float64
        if (!is_numeric(self.gravity_x)) show_error($"{_where} :: self.gravity_x expected number", true);
        buffer_write(_buffer, buffer_f64, self.gravity_x);

        // field: gravity_y, type: Float64
        if (!is_numeric(self.gravity_y)) show_error($"{_where} :: self.gravity_y expected number", true);
        buffer_write(_buffer, buffer_f64, self.gravity_y);

        // field: gravity_z, type: Float64
        if (!is_numeric(self.gravity_z)) show_error($"{_where} :: self.gravity_z expected number", true);
        buffer_write(_buffer, buffer_f64, self.gravity_z);

        // field: pitch, type: Float64
        if (!is_numeric(self.pitch)) show_error($"{_where} :: self.pitch expected number", true);
        buffer_write(_buffer, buffer_f64, self.pitch);

        // field: yaw, type: Float64
        if (!is_numeric(self.yaw)) show_error($"{_where} :: self.yaw expected number", true);
        buffer_write(_buffer, buffer_f64, self.yaw);

        // field: roll, type: Float64
        if (!is_numeric(self.roll)) show_error($"{_where} :: self.roll expected number", true);
        buffer_write(_buffer, buffer_f64, self.roll);

        // field: qw, type: Float64
        if (!is_numeric(self.qw)) show_error($"{_where} :: self.qw expected number", true);
        buffer_write(_buffer, buffer_f64, self.qw);

        // field: qx, type: Float64
        if (!is_numeric(self.qx)) show_error($"{_where} :: self.qx expected number", true);
        buffer_write(_buffer, buffer_f64, self.qx);

        // field: qy, type: Float64
        if (!is_numeric(self.qy)) show_error($"{_where} :: self.qy expected number", true);
        buffer_write(_buffer, buffer_f64, self.qy);

        // field: qz, type: Float64
        if (!is_numeric(self.qz)) show_error($"{_where} :: self.qz expected number", true);
        buffer_write(_buffer, buffer_f64, self.qz);

        // field: turned_x, type: Float64
        if (!is_numeric(self.turned_x)) show_error($"{_where} :: self.turned_x expected number", true);
        buffer_write(_buffer, buffer_f64, self.turned_x);

        // field: turned_y, type: Float64
        if (!is_numeric(self.turned_y)) show_error($"{_where} :: self.turned_y expected number", true);
        buffer_write(_buffer, buffer_f64, self.turned_y);

        // field: turned_z, type: Float64
        if (!is_numeric(self.turned_z)) show_error($"{_where} :: self.turned_z expected number", true);
        buffer_write(_buffer, buffer_f64, self.turned_z);

        // field: samples, type: Int32
        if (!is_numeric(self.samples)) show_error($"{_where} :: self.samples expected number", true);
        buffer_write(_buffer, buffer_s32, self.samples);

        // field: still, type: Bool
        if (!is_bool(self.still)) show_error($"{_where} :: self.still expected bool", true);
        buffer_write(_buffer, buffer_bool, self.still);

        // field: calibrated, type: Bool
        if (!is_bool(self.calibrated)) show_error($"{_where} :: self.calibrated expected bool", true);
        buffer_write(_buffer, buffer_bool, self.calibrated);

    }
}

/**
 * @func __SdlGamepadMotionState_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.SdlGamepadMotionState}
 * @ignore
 */
function __SdlGamepadMotionState_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new SdlGamepadMotionState();
    with (_inst)
    {
        // field: gyro_x, type: Float64
        self.gyro_x = buffer_read(_buffer, buffer_f64);

        // field: gyro_y, type: Float64
        self.gyro_y = buffer_read(_buffer, buffer_f64);

        // field: gyro_z, type: Float64
        self.gyro_z = buffer_read(_buffer, buffer_f64);

        // field: accel_x, type: Float64
        self.accel_x = buffer_read(_buffer, buffer_f64);

        // field: accel_y, type: Float64
        self.accel_y = buffer_read(_buffer, buffer_f64);

        // field: accel_z, type: Float64
        self.accel_z = buffer_read(_buffer, buffer_f64);

        // field: gravity_x, type: Float64
        self.gravity_x = buffer_read(_buffer, buffer_f64);

        // field: gravity_y, type: Float64
        self.gravity_y = buffer_read(_buffer, buffer_f64);

        // field: gravity_z, type: Float64
        self.gravity_z = buffer_read(_buffer, buffer_f64);

        // field: pitch, type: Float64
        self.pitch = buffer_read(_buffer, buffer_f64);

        // field: yaw, type: Float64
        self.yaw = buffer_read(_buffer, buffer_f64);

        // field: roll, type: Float64
        self.roll = buffer_read(_buffer, buffer_f64);

        // field: qw, type: Float64
        self.qw = buffer_read(_buffer, buffer_f64);

        // field: qx, type: Float64
        self.qx = buffer_read(_buffer, buffer_f64);

        // field: qy, type: Float64
        self.qy = buffer_read(_buffer, buffer_f64);

        // field: qz, type: Float64
        self.qz = buffer_read(_buffer, buffer_f64);

        // field: turned_x, type: Float64
        self.turned_x = buffer_read(_buffer, buffer_f64);

        // field: turned_y, type: Float64
        self.turned_y = buffer_read(_buffer, buffer_f64);

        // field: turned_z, type: Float64
        self.turned_z = buffer_read(_buffer, buffer_f64);

        // field: samples, type: Int32
        self.samples = buffer_read(_buffer, buffer_s32);

        // field: still, type: Bool
        self.still = bool(buffer_read(_buffer, buffer_bool));

        // field: calibrated, type: Bool
        self.calibrated = bool(buffer_read(_buffer, buffer_bool));

    }

    return _inst;
}

/**
 * @func __SdlGamepadAimSettings_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.SdlGamepadAimSettings} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __SdlGamepadAimSettings_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: space, type: optional<enum SdlGamepadAimSpace>
        if (is_undefined(self.space))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);

            if (!is_numeric(self.space)) show_error($"{_where} :: self.space expected number", true);
            buffer_write(_buffer, buffer_s32, self.space);
        }

        // field: source, type: optional<enum SdlGamepadMotion>
        if (is_undefined(self.source))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);

            if (!is_numeric(self.source)) show_error($"{_where} :: self.source expected number", true);
            buffer_write(_buffer, buffer_s32, self.source);
        }

        // field: sensitivity, type: optional<Float64>
        if (is_undefined(self.sensitivity))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.sensitivity)) show_error($"{_where} :: self.sensitivity expected number", true);
            buffer_write(_buffer, buffer_f64, self.sensitivity);
        }

        // field: vertical, type: optional<Float64>
        if (is_undefined(self.vertical))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.vertical)) show_error($"{_where} :: self.vertical expected number", true);
            buffer_write(_buffer, buffer_f64, self.vertical);
        }

        // field: fast_sensitivity, type: optional<Float64>
        if (is_undefined(self.fast_sensitivity))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.fast_sensitivity)) show_error($"{_where} :: self.fast_sensitivity expected number", true);
            buffer_write(_buffer, buffer_f64, self.fast_sensitivity);
        }

        // field: slow_speed, type: optional<Float64>
        if (is_undefined(self.slow_speed))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.slow_speed)) show_error($"{_where} :: self.slow_speed expected number", true);
            buffer_write(_buffer, buffer_f64, self.slow_speed);
        }

        // field: fast_speed, type: optional<Float64>
        if (is_undefined(self.fast_speed))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.fast_speed)) show_error($"{_where} :: self.fast_speed expected number", true);
            buffer_write(_buffer, buffer_f64, self.fast_speed);
        }

        // field: tighten, type: optional<Float64>
        if (is_undefined(self.tighten))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.tighten)) show_error($"{_where} :: self.tighten expected number", true);
            buffer_write(_buffer, buffer_f64, self.tighten);
        }

        // field: smooth, type: optional<Float64>
        if (is_undefined(self.smooth))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.smooth)) show_error($"{_where} :: self.smooth expected number", true);
            buffer_write(_buffer, buffer_f64, self.smooth);
        }

        // field: smooth_time, type: optional<Float64>
        if (is_undefined(self.smooth_time))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.smooth_time)) show_error($"{_where} :: self.smooth_time expected number", true);
            buffer_write(_buffer, buffer_f64, self.smooth_time);
        }

        // field: invert_x, type: optional<Bool>
        if (is_undefined(self.invert_x))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.invert_x)) show_error($"{_where} :: self.invert_x expected bool", true);
            buffer_write(_buffer, buffer_bool, self.invert_x);
        }

        // field: invert_y, type: optional<Bool>
        if (is_undefined(self.invert_y))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.invert_y)) show_error($"{_where} :: self.invert_y expected bool", true);
            buffer_write(_buffer, buffer_bool, self.invert_y);
        }

    }
}

/**
 * @func __SdlGamepadAimSettings_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.SdlGamepadAimSettings}
 * @ignore
 */
function __SdlGamepadAimSettings_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new SdlGamepadAimSettings();
    with (_inst)
    {
        // field: space, type: optional<enum SdlGamepadAimSpace>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.space = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.space = undefined;
        }

        // field: source, type: optional<enum SdlGamepadMotion>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.source = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.source = undefined;
        }

        // field: sensitivity, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.sensitivity = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.sensitivity = undefined;
        }

        // field: vertical, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.vertical = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.vertical = undefined;
        }

        // field: fast_sensitivity, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.fast_sensitivity = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.fast_sensitivity = undefined;
        }

        // field: slow_speed, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.slow_speed = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.slow_speed = undefined;
        }

        // field: fast_speed, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.fast_speed = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.fast_speed = undefined;
        }

        // field: tighten, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.tighten = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.tighten = undefined;
        }

        // field: smooth, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.smooth = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.smooth = undefined;
        }

        // field: smooth_time, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.smooth_time = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.smooth_time = undefined;
        }

        // field: invert_x, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.invert_x = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.invert_x = undefined;
        }

        // field: invert_y, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.invert_y = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.invert_y = undefined;
        }

    }

    return _inst;
}

/**
 * @func __SdlGamepadAim_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.SdlGamepadAim} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __SdlGamepadAim_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: x, type: Float64
        if (!is_numeric(self.x)) show_error($"{_where} :: self.x expected number", true);
        buffer_write(_buffer, buffer_f64, self.x);

        // field: y, type: Float64
        if (!is_numeric(self.y)) show_error($"{_where} :: self.y expected number", true);
        buffer_write(_buffer, buffer_f64, self.y);

    }
}

/**
 * @func __SdlGamepadAim_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.SdlGamepadAim}
 * @ignore
 */
function __SdlGamepadAim_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new SdlGamepadAim();
    with (_inst)
    {
        // field: x, type: Float64
        self.x = buffer_read(_buffer, buffer_f64);

        // field: y, type: Float64
        self.y = buffer_read(_buffer, buffer_f64);

    }

    return _inst;
}

/**
 * @func __SdlGamepadCalibration_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.SdlGamepadCalibration} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __SdlGamepadCalibration_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: success, type: Bool
        if (!is_bool(self.success)) show_error($"{_where} :: self.success expected bool", true);
        buffer_write(_buffer, buffer_bool, self.success);

        // field: error, type: Int32
        if (!is_numeric(self.error)) show_error($"{_where} :: self.error expected number", true);
        buffer_write(_buffer, buffer_s32, self.error);

        // field: message, type: String
        if (!is_string(self.message)) show_error($"{_where} :: self.message expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.message));
        buffer_write(_buffer, buffer_string, self.message);

        // field: pad, type: Float64
        if (!is_numeric(self.pad)) show_error($"{_where} :: self.pad expected number", true);
        buffer_write(_buffer, buffer_f64, self.pad);

        // field: offset_x, type: Float64
        if (!is_numeric(self.offset_x)) show_error($"{_where} :: self.offset_x expected number", true);
        buffer_write(_buffer, buffer_f64, self.offset_x);

        // field: offset_y, type: Float64
        if (!is_numeric(self.offset_y)) show_error($"{_where} :: self.offset_y expected number", true);
        buffer_write(_buffer, buffer_f64, self.offset_y);

        // field: offset_z, type: Float64
        if (!is_numeric(self.offset_z)) show_error($"{_where} :: self.offset_z expected number", true);
        buffer_write(_buffer, buffer_f64, self.offset_z);

        // field: noise, type: Float64
        if (!is_numeric(self.noise)) show_error($"{_where} :: self.noise expected number", true);
        buffer_write(_buffer, buffer_f64, self.noise);

        // field: samples, type: Int32
        if (!is_numeric(self.samples)) show_error($"{_where} :: self.samples expected number", true);
        buffer_write(_buffer, buffer_s32, self.samples);

    }
}

/**
 * @func __SdlGamepadCalibration_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.SdlGamepadCalibration}
 * @ignore
 */
function __SdlGamepadCalibration_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new SdlGamepadCalibration();
    with (_inst)
    {
        // field: success, type: Bool
        self.success = bool(buffer_read(_buffer, buffer_bool));

        // field: error, type: Int32
        self.error = buffer_read(_buffer, buffer_s32);

        // field: message, type: String
        buffer_read(_buffer, buffer_u32);
        self.message = buffer_read(_buffer, buffer_string);

        // field: pad, type: Float64
        self.pad = buffer_read(_buffer, buffer_f64);

        // field: offset_x, type: Float64
        self.offset_x = buffer_read(_buffer, buffer_f64);

        // field: offset_y, type: Float64
        self.offset_y = buffer_read(_buffer, buffer_f64);

        // field: offset_z, type: Float64
        self.offset_z = buffer_read(_buffer, buffer_f64);

        // field: noise, type: Float64
        self.noise = buffer_read(_buffer, buffer_f64);

        // field: samples, type: Int32
        self.samples = buffer_read(_buffer, buffer_s32);

    }

    return _inst;
}

/**
 * @func __SdlGamepadCapture_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.SdlGamepadCapture} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __SdlGamepadCapture_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: success, type: Bool
        if (!is_bool(self.success)) show_error($"{_where} :: self.success expected bool", true);
        buffer_write(_buffer, buffer_bool, self.success);

        // field: error, type: Int32
        if (!is_numeric(self.error)) show_error($"{_where} :: self.error expected number", true);
        buffer_write(_buffer, buffer_s32, self.error);

        // field: message, type: String
        if (!is_string(self.message)) show_error($"{_where} :: self.message expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.message));
        buffer_write(_buffer, buffer_string, self.message);

        // field: pad, type: Float64
        if (!is_numeric(self.pad)) show_error($"{_where} :: self.pad expected number", true);
        buffer_write(_buffer, buffer_f64, self.pad);

        // field: source, type: String
        if (!is_string(self.source)) show_error($"{_where} :: self.source expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.source));
        buffer_write(_buffer, buffer_string, self.source);

        // field: axis, type: String
        if (!is_string(self.axis)) show_error($"{_where} :: self.axis expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.axis));
        buffer_write(_buffer, buffer_string, self.axis);

    }
}

/**
 * @func __SdlGamepadCapture_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.SdlGamepadCapture}
 * @ignore
 */
function __SdlGamepadCapture_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new SdlGamepadCapture();
    with (_inst)
    {
        // field: success, type: Bool
        self.success = bool(buffer_read(_buffer, buffer_bool));

        // field: error, type: Int32
        self.error = buffer_read(_buffer, buffer_s32);

        // field: message, type: String
        buffer_read(_buffer, buffer_u32);
        self.message = buffer_read(_buffer, buffer_string);

        // field: pad, type: Float64
        self.pad = buffer_read(_buffer, buffer_f64);

        // field: source, type: String
        buffer_read(_buffer, buffer_u32);
        self.source = buffer_read(_buffer, buffer_string);

        // field: axis, type: String
        buffer_read(_buffer, buffer_u32);
        self.axis = buffer_read(_buffer, buffer_string);

    }

    return _inst;
}

/**
 * @func __SdlGamepadForceSettings_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.SdlGamepadForceSettings} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __SdlGamepadForceSettings_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: strength, type: optional<Float64>
        if (is_undefined(self.strength))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.strength)) show_error($"{_where} :: self.strength expected number", true);
            buffer_write(_buffer, buffer_f64, self.strength);
        }

        // field: end_strength, type: optional<Float64>
        if (is_undefined(self.end_strength))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.end_strength)) show_error($"{_where} :: self.end_strength expected number", true);
            buffer_write(_buffer, buffer_f64, self.end_strength);
        }

        // field: direction, type: optional<Float64>
        if (is_undefined(self.direction))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.direction)) show_error($"{_where} :: self.direction expected number", true);
            buffer_write(_buffer, buffer_f64, self.direction);
        }

        // field: length, type: optional<Float64>
        if (is_undefined(self.length))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.length)) show_error($"{_where} :: self.length expected number", true);
            buffer_write(_buffer, buffer_f64, self.length);
        }

        // field: period, type: optional<Float64>
        if (is_undefined(self.period))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.period)) show_error($"{_where} :: self.period expected number", true);
            buffer_write(_buffer, buffer_f64, self.period);
        }

        // field: fade_in, type: optional<Float64>
        if (is_undefined(self.fade_in))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.fade_in)) show_error($"{_where} :: self.fade_in expected number", true);
            buffer_write(_buffer, buffer_f64, self.fade_in);
        }

        // field: fade_out, type: optional<Float64>
        if (is_undefined(self.fade_out))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.fade_out)) show_error($"{_where} :: self.fade_out expected number", true);
            buffer_write(_buffer, buffer_f64, self.fade_out);
        }

        // field: center, type: optional<Float64>
        if (is_undefined(self.center))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.center)) show_error($"{_where} :: self.center expected number", true);
            buffer_write(_buffer, buffer_f64, self.center);
        }

        // field: dead, type: optional<Float64>
        if (is_undefined(self.dead))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.dead)) show_error($"{_where} :: self.dead expected number", true);
            buffer_write(_buffer, buffer_f64, self.dead);
        }

    }
}

/**
 * @func __SdlGamepadForceSettings_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.SdlGamepadForceSettings}
 * @ignore
 */
function __SdlGamepadForceSettings_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new SdlGamepadForceSettings();
    with (_inst)
    {
        // field: strength, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.strength = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.strength = undefined;
        }

        // field: end_strength, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.end_strength = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.end_strength = undefined;
        }

        // field: direction, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.direction = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.direction = undefined;
        }

        // field: length, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.length = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.length = undefined;
        }

        // field: period, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.period = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.period = undefined;
        }

        // field: fade_in, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.fade_in = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.fade_in = undefined;
        }

        // field: fade_out, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.fade_out = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.fade_out = undefined;
        }

        // field: center, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.center = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.center = undefined;
        }

        // field: dead, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.dead = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.dead = undefined;
        }

    }

    return _inst;
}

/**
 * @func __SdlGamepadVirtualOptions_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.SdlGamepadVirtualOptions} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __SdlGamepadVirtualOptions_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: name, type: optional<String>
        if (is_undefined(self.name))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_string(self.name)) show_error($"{_where} :: self.name expected string", true);
            buffer_write(_buffer, buffer_u32, string_byte_length(self.name));
            buffer_write(_buffer, buffer_string, self.name);
        }

        // field: type, type: optional<enum SdlGamepadType>
        if (is_undefined(self.type))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);

            if (!is_numeric(self.type)) show_error($"{_where} :: self.type expected number", true);
            buffer_write(_buffer, buffer_s32, self.type);
        }

        // field: sensors, type: optional<Bool>
        if (is_undefined(self.sensors))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.sensors)) show_error($"{_where} :: self.sensors expected bool", true);
            buffer_write(_buffer, buffer_bool, self.sensors);
        }

        // field: touchpad, type: optional<Bool>
        if (is_undefined(self.touchpad))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.touchpad)) show_error($"{_where} :: self.touchpad expected bool", true);
            buffer_write(_buffer, buffer_bool, self.touchpad);
        }

        // field: unmapped, type: optional<Bool>
        if (is_undefined(self.unmapped))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.unmapped)) show_error($"{_where} :: self.unmapped expected bool", true);
            buffer_write(_buffer, buffer_bool, self.unmapped);
        }

    }
}

/**
 * @func __SdlGamepadVirtualOptions_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.SdlGamepadVirtualOptions}
 * @ignore
 */
function __SdlGamepadVirtualOptions_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new SdlGamepadVirtualOptions();
    with (_inst)
    {
        // field: name, type: optional<String>
        if (buffer_read(_buffer, buffer_bool))
        {
            buffer_read(_buffer, buffer_u32);
            self.name = buffer_read(_buffer, buffer_string);
        }
        else
        {
            self.name = undefined;
        }

        // field: type, type: optional<enum SdlGamepadType>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.type = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.type = undefined;
        }

        // field: sensors, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.sensors = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.sensors = undefined;
        }

        // field: touchpad, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.touchpad = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.touchpad = undefined;
        }

        // field: unmapped, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.unmapped = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.unmapped = undefined;
        }

    }

    return _inst;
}

/**
 * @func __SdlGamepadVirtualOutput_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.SdlGamepadVirtualOutput} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __SdlGamepadVirtualOutput_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: rumble_low, type: Float64
        if (!is_numeric(self.rumble_low)) show_error($"{_where} :: self.rumble_low expected number", true);
        buffer_write(_buffer, buffer_f64, self.rumble_low);

        // field: rumble_high, type: Float64
        if (!is_numeric(self.rumble_high)) show_error($"{_where} :: self.rumble_high expected number", true);
        buffer_write(_buffer, buffer_f64, self.rumble_high);

        // field: rumble_left, type: Float64
        if (!is_numeric(self.rumble_left)) show_error($"{_where} :: self.rumble_left expected number", true);
        buffer_write(_buffer, buffer_f64, self.rumble_left);

        // field: rumble_right, type: Float64
        if (!is_numeric(self.rumble_right)) show_error($"{_where} :: self.rumble_right expected number", true);
        buffer_write(_buffer, buffer_f64, self.rumble_right);

        // field: color, type: Int32
        if (!is_numeric(self.color)) show_error($"{_where} :: self.color expected number", true);
        buffer_write(_buffer, buffer_s32, self.color);

        // field: player, type: Int32
        if (!is_numeric(self.player)) show_error($"{_where} :: self.player expected number", true);
        buffer_write(_buffer, buffer_s32, self.player);

        // field: sensors, type: Bool
        if (!is_bool(self.sensors)) show_error($"{_where} :: self.sensors expected bool", true);
        buffer_write(_buffer, buffer_bool, self.sensors);

        // field: effects, type: Int32
        if (!is_numeric(self.effects)) show_error($"{_where} :: self.effects expected number", true);
        buffer_write(_buffer, buffer_s32, self.effects);

        // field: effect, type: String
        if (!is_string(self.effect)) show_error($"{_where} :: self.effect expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.effect));
        buffer_write(_buffer, buffer_string, self.effect);

    }
}

/**
 * @func __SdlGamepadVirtualOutput_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.SdlGamepadVirtualOutput}
 * @ignore
 */
function __SdlGamepadVirtualOutput_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new SdlGamepadVirtualOutput();
    with (_inst)
    {
        // field: rumble_low, type: Float64
        self.rumble_low = buffer_read(_buffer, buffer_f64);

        // field: rumble_high, type: Float64
        self.rumble_high = buffer_read(_buffer, buffer_f64);

        // field: rumble_left, type: Float64
        self.rumble_left = buffer_read(_buffer, buffer_f64);

        // field: rumble_right, type: Float64
        self.rumble_right = buffer_read(_buffer, buffer_f64);

        // field: color, type: Int32
        self.color = buffer_read(_buffer, buffer_s32);

        // field: player, type: Int32
        self.player = buffer_read(_buffer, buffer_s32);

        // field: sensors, type: Bool
        self.sensors = bool(buffer_read(_buffer, buffer_bool));

        // field: effects, type: Int32
        self.effects = buffer_read(_buffer, buffer_s32);

        // field: effect, type: String
        buffer_read(_buffer, buffer_u32);
        self.effect = buffer_read(_buffer, buffer_string);

    }

    return _inst;
}

// #####################################################################
// # Functions
// #####################################################################

// Skipping function sdl_gamepad_get_version (no wrapper is required)


// Skipping function sdl_gamepad_get_sdl_version (no wrapper is required)


/**
 * @param {Struct.SdlGamepadOptions} _options
 * @param {Function} _callback
 * @returns {Real}
 */
function sdl_gamepad_init(_options, _callback)
{
    var __available__ = __GMSDLGamepad_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMSDLGamepad_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _options, type: optional<struct SdlGamepadOptions>
    if (is_undefined(_options))
    {
        buffer_write(__args_buffer__, buffer_bool, false);
    }
    else
    {
        buffer_write(__args_buffer__, buffer_bool, true);
        if (_options.__uid != 4162206557) show_error($"{_GMFUNCTION_} :: _options expected SdlGamepadOptions", true);
        __SdlGamepadOptions_encode(_options, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);
    }

    // param: _callback, type: optional<Function>
    if (is_undefined(_callback))
    {
        buffer_write(__args_buffer__, buffer_bool, false);
    }
    else
    {
        buffer_write(__args_buffer__, buffer_bool, true);
        if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
        var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
        buffer_write(__args_buffer__, buffer_u64, _callback_handle);
    }

    var __return_value__ = __sdl_gamepad_init(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function sdl_gamepad_is_ready (no wrapper is required)


// Skipping function sdl_gamepad_shutdown (no wrapper is required)


// Skipping function sdl_gamepad_update (no wrapper is required)


// Skipping function sdl_gamepad_last_error (no wrapper is required)


// Skipping function sdl_gamepad_set_hint (no wrapper is required)


// Skipping function sdl_gamepad_set_exclusive (no wrapper is required)


// Skipping function sdl_gamepad_count (no wrapper is required)


// Skipping function sdl_gamepad_at (no wrapper is required)


/**
 * @param {Real} _pad
 * @returns {Struct.SdlGamepadInfo}
 */
function sdl_gamepad_get_info(_pad)
{
    var __available__ = __GMSDLGamepad_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __sdl_gamepad_get_info(_pad, buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    if (buffer_read(__ret_buffer__, buffer_bool))
    {
        __result__ = __SdlGamepadInfo_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    }
    else
    {
        __result__ = undefined;
    }
    return __result__;
}

// Skipping function sdl_gamepad_is_connected (no wrapper is required)


// Skipping function sdl_gamepad_get_name (no wrapper is required)


// Skipping function sdl_gamepad_get_type (no wrapper is required)


// Skipping function sdl_gamepad_can (no wrapper is required)


// Skipping function sdl_gamepad_get_battery (no wrapper is required)


// Skipping function sdl_gamepad_get_power (no wrapper is required)


// Skipping function sdl_gamepad_in_slot (no wrapper is required)


// Skipping function sdl_gamepad_get_slot (no wrapper is required)


// Skipping function sdl_gamepad_set_slot (no wrapper is required)


// Skipping function sdl_gamepad_find_pressed (no wrapper is required)


/**
 * @param {Real} _pad
 * @returns {Struct.SdlGamepadState}
 */
function sdl_gamepad_get_state(_pad)
{
    var __available__ = __GMSDLGamepad_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __sdl_gamepad_get_state(_pad, buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    if (buffer_read(__ret_buffer__, buffer_bool))
    {
        __result__ = __SdlGamepadState_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    }
    else
    {
        __result__ = undefined;
    }
    return __result__;
}

// Skipping function sdl_gamepad_button (no wrapper is required)


// Skipping function sdl_gamepad_button_pressed (no wrapper is required)


// Skipping function sdl_gamepad_button_released (no wrapper is required)


// Skipping function sdl_gamepad_button_time (no wrapper is required)


// Skipping function sdl_gamepad_axis (no wrapper is required)


// Skipping function sdl_gamepad_axis_raw (no wrapper is required)


// Skipping function sdl_gamepad_set_deadzone (no wrapper is required)


// Skipping function sdl_gamepad_set_trigger_point (no wrapper is required)


/**
 * @param {Real} _pad
 * @param {Real} _touchpad
 * @param {Real} _finger
 * @returns {Struct.SdlGamepadTouch}
 */
function sdl_gamepad_get_touch(_pad, _touchpad, _finger)
{
    var __available__ = __GMSDLGamepad_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _pad, type: Float64
    if (!is_numeric(_pad)) show_error($"{_GMFUNCTION_} :: _pad expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _pad);

    // param: _touchpad, type: Int32
    if (!is_numeric(_touchpad)) show_error($"{_GMFUNCTION_} :: _touchpad expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _touchpad);

    // param: _finger, type: Int32
    if (!is_numeric(_finger)) show_error($"{_GMFUNCTION_} :: _finger expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _finger);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __sdl_gamepad_get_touch(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    if (buffer_read(__ret_buffer__, buffer_bool))
    {
        __result__ = __SdlGamepadTouch_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    }
    else
    {
        __result__ = undefined;
    }
    return __result__;
}

// Skipping function sdl_gamepad_button_label (no wrapper is required)


// Skipping function sdl_gamepad_button_glyph (no wrapper is required)


// Skipping function sdl_gamepad_axis_label (no wrapper is required)


// Skipping function sdl_gamepad_axis_glyph (no wrapper is required)


// Skipping function sdl_gamepad_type_label (no wrapper is required)


// Skipping function sdl_gamepad_type_glyph (no wrapper is required)


// Skipping function sdl_gamepad_type_name (no wrapper is required)


// Skipping function sdl_gamepad_get_confirm_button (no wrapper is required)


// Skipping function sdl_gamepad_rumble (no wrapper is required)


// Skipping function sdl_gamepad_rumble_triggers (no wrapper is required)


// Skipping function sdl_gamepad_rumble_stop (no wrapper is required)


// Skipping function sdl_gamepad_set_light (no wrapper is required)


// Skipping function sdl_gamepad_set_player_lights (no wrapper is required)


// Skipping function sdl_gamepad_set_microphone_light (no wrapper is required)


// Skipping function sdl_gamepad_trigger_off (no wrapper is required)


// Skipping function sdl_gamepad_trigger_feedback (no wrapper is required)


// Skipping function sdl_gamepad_trigger_slope (no wrapper is required)


// Skipping function sdl_gamepad_trigger_weapon (no wrapper is required)


// Skipping function sdl_gamepad_trigger_vibration (no wrapper is required)


/**
 * @param {Real} _pad
 * @param {Real} _side
 * @param {Array[Real]} _strengths
 * @returns {Real}
 */
function sdl_gamepad_trigger_positions(_pad, _side, _strengths)
{
    var __available__ = __GMSDLGamepad_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _pad, type: Float64
    if (!is_numeric(_pad)) show_error($"{_GMFUNCTION_} :: _pad expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _pad);

    // param: _side, type: Int32
    if (!is_numeric(_side)) show_error($"{_GMFUNCTION_} :: _side expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _side);

    // param: _strengths, type: Float64[]
    if (!is_array(_strengths)) show_error($"{_GMFUNCTION_} :: _strengths expected array", true);
    var __length__ = array_length(_strengths);
    buffer_write(__args_buffer__, buffer_u32, __length__);
    for (var _i = 0; _i < __length__; ++_i)
    {
        if (!is_numeric(_strengths[_i])) show_error($"{_GMFUNCTION_} :: _strengths[_i] expected number", true);
        buffer_write(__args_buffer__, buffer_f64, _strengths[_i]);
    }

    var __return_value__ = __sdl_gamepad_trigger_positions(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _pad
 * @param {Real} _side
 * @param {Array[Real]} _strengths
 * @param {Real} _frequency
 * @returns {Real}
 */
function sdl_gamepad_trigger_positions_vibration(_pad, _side, _strengths, _frequency)
{
    var __available__ = __GMSDLGamepad_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _pad, type: Float64
    if (!is_numeric(_pad)) show_error($"{_GMFUNCTION_} :: _pad expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _pad);

    // param: _side, type: Int32
    if (!is_numeric(_side)) show_error($"{_GMFUNCTION_} :: _side expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _side);

    // param: _strengths, type: Float64[]
    if (!is_array(_strengths)) show_error($"{_GMFUNCTION_} :: _strengths expected array", true);
    var __length__ = array_length(_strengths);
    buffer_write(__args_buffer__, buffer_u32, __length__);
    for (var _i = 0; _i < __length__; ++_i)
    {
        if (!is_numeric(_strengths[_i])) show_error($"{_GMFUNCTION_} :: _strengths[_i] expected number", true);
        buffer_write(__args_buffer__, buffer_f64, _strengths[_i]);
    }

    // param: _frequency, type: Int32
    if (!is_numeric(_frequency)) show_error($"{_GMFUNCTION_} :: _frequency expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _frequency);

    var __return_value__ = __sdl_gamepad_trigger_positions_vibration(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _pad
 * @param {Real} _side
 * @param {Array[Real]} _bytes
 * @returns {Real}
 */
function sdl_gamepad_trigger_raw(_pad, _side, _bytes)
{
    var __available__ = __GMSDLGamepad_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _pad, type: Float64
    if (!is_numeric(_pad)) show_error($"{_GMFUNCTION_} :: _pad expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _pad);

    // param: _side, type: Int32
    if (!is_numeric(_side)) show_error($"{_GMFUNCTION_} :: _side expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _side);

    // param: _bytes, type: Float64[]
    if (!is_array(_bytes)) show_error($"{_GMFUNCTION_} :: _bytes expected array", true);
    var __length__ = array_length(_bytes);
    buffer_write(__args_buffer__, buffer_u32, __length__);
    for (var _i = 0; _i < __length__; ++_i)
    {
        if (!is_numeric(_bytes[_i])) show_error($"{_GMFUNCTION_} :: _bytes[_i] expected number", true);
        buffer_write(__args_buffer__, buffer_f64, _bytes[_i]);
    }

    var __return_value__ = __sdl_gamepad_trigger_raw(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function sdl_gamepad_set_sensors (no wrapper is required)


/**
 * @param {Real} _pad
 * @param {Real} _source
 * @returns {Struct.SdlGamepadMotionState}
 */
function sdl_gamepad_get_motion(_pad, _source)
{
    var __available__ = __GMSDLGamepad_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __sdl_gamepad_get_motion(_pad, _source, buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    if (buffer_read(__ret_buffer__, buffer_bool))
    {
        __result__ = __SdlGamepadMotionState_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    }
    else
    {
        __result__ = undefined;
    }
    return __result__;
}

// Skipping function sdl_gamepad_motion_reset (no wrapper is required)


/**
 * @param {Real} _pad
 * @param {Real} _seconds
 * @param {Function} _callback
 * @returns {Real}
 */
function sdl_gamepad_calibrate(_pad, _seconds, _callback)
{
    var __available__ = __GMSDLGamepad_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMSDLGamepad_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _pad, type: Float64
    if (!is_numeric(_pad)) show_error($"{_GMFUNCTION_} :: _pad expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _pad);

    // param: _seconds, type: Float64
    if (!is_numeric(_seconds)) show_error($"{_GMFUNCTION_} :: _seconds expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _seconds);

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __sdl_gamepad_calibrate(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function sdl_gamepad_calibrate_cancel (no wrapper is required)


// Skipping function sdl_gamepad_set_auto_calibrate (no wrapper is required)


// Skipping function sdl_gamepad_set_gyro_offset (no wrapper is required)


/**
 * @param {Real} _pad
 * @param {Struct.SdlGamepadAimSettings} _settings
 * @returns {Real}
 */
function sdl_gamepad_aim_set(_pad, _settings)
{
    var __available__ = __GMSDLGamepad_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _pad, type: Float64
    if (!is_numeric(_pad)) show_error($"{_GMFUNCTION_} :: _pad expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _pad);

    // param: _settings, type: optional<struct SdlGamepadAimSettings>
    if (is_undefined(_settings))
    {
        buffer_write(__args_buffer__, buffer_bool, false);
    }
    else
    {
        buffer_write(__args_buffer__, buffer_bool, true);
        if (_settings.__uid != 1437277499) show_error($"{_GMFUNCTION_} :: _settings expected SdlGamepadAimSettings", true);
        __SdlGamepadAimSettings_encode(_settings, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);
    }

    var __return_value__ = __sdl_gamepad_aim_set(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _pad
 * @returns {Struct.SdlGamepadAim}
 */
function sdl_gamepad_aim(_pad)
{
    var __available__ = __GMSDLGamepad_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __sdl_gamepad_aim(_pad, buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    if (buffer_read(__ret_buffer__, buffer_bool))
    {
        __result__ = __SdlGamepadAim_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    }
    else
    {
        __result__ = undefined;
    }
    return __result__;
}

// Skipping function sdl_gamepad_flick_stick (no wrapper is required)


// Skipping function sdl_gamepad_add_mappings (no wrapper is required)


// Skipping function sdl_gamepad_get_mapping (no wrapper is required)


// Skipping function sdl_gamepad_set_mapping (no wrapper is required)


// Skipping function sdl_gamepad_export_mappings (no wrapper is required)


/**
 * @param {Real} _pad
 * @param {Real} _seconds
 * @param {Function} _callback
 * @returns {Real}
 */
function sdl_gamepad_capture(_pad, _seconds, _callback)
{
    var __available__ = __GMSDLGamepad_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMSDLGamepad_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _pad, type: Float64
    if (!is_numeric(_pad)) show_error($"{_GMFUNCTION_} :: _pad expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _pad);

    // param: _seconds, type: Float64
    if (!is_numeric(_seconds)) show_error($"{_GMFUNCTION_} :: _seconds expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _seconds);

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __sdl_gamepad_capture(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function sdl_gamepad_capture_cancel (no wrapper is required)


// Skipping function sdl_gamepad_bind (no wrapper is required)


// Skipping function sdl_gamepad_get_binding (no wrapper is required)


// Skipping function sdl_gamepad_button_target (no wrapper is required)


// Skipping function sdl_gamepad_axis_target (no wrapper is required)


// Skipping function sdl_gamepad_raw_axis_count (no wrapper is required)


// Skipping function sdl_gamepad_raw_button_count (no wrapper is required)


// Skipping function sdl_gamepad_raw_hat_count (no wrapper is required)


// Skipping function sdl_gamepad_raw_axis (no wrapper is required)


// Skipping function sdl_gamepad_raw_button (no wrapper is required)


// Skipping function sdl_gamepad_raw_hat (no wrapper is required)


// Skipping function sdl_gamepad_force_can (no wrapper is required)


/**
 * @param {Real} _pad
 * @param {Real} _force
 * @param {Struct.SdlGamepadForceSettings} _settings
 * @returns {Real}
 */
function sdl_gamepad_force_create(_pad, _force, _settings)
{
    var __available__ = __GMSDLGamepad_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _pad, type: Float64
    if (!is_numeric(_pad)) show_error($"{_GMFUNCTION_} :: _pad expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _pad);

    // param: _force, type: Int32
    if (!is_numeric(_force)) show_error($"{_GMFUNCTION_} :: _force expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _force);

    // param: _settings, type: optional<struct SdlGamepadForceSettings>
    if (is_undefined(_settings))
    {
        buffer_write(__args_buffer__, buffer_bool, false);
    }
    else
    {
        buffer_write(__args_buffer__, buffer_bool, true);
        if (_settings.__uid != 3212513521) show_error($"{_GMFUNCTION_} :: _settings expected SdlGamepadForceSettings", true);
        __SdlGamepadForceSettings_encode(_settings, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);
    }

    var __return_value__ = __sdl_gamepad_force_create(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _pad
 * @param {Real} _effect
 * @param {Struct.SdlGamepadForceSettings} _settings
 * @returns {Real}
 */
function sdl_gamepad_force_update(_pad, _effect, _settings)
{
    var __available__ = __GMSDLGamepad_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _pad, type: Float64
    if (!is_numeric(_pad)) show_error($"{_GMFUNCTION_} :: _pad expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _pad);

    // param: _effect, type: Int32
    if (!is_numeric(_effect)) show_error($"{_GMFUNCTION_} :: _effect expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _effect);

    // param: _settings, type: optional<struct SdlGamepadForceSettings>
    if (is_undefined(_settings))
    {
        buffer_write(__args_buffer__, buffer_bool, false);
    }
    else
    {
        buffer_write(__args_buffer__, buffer_bool, true);
        if (_settings.__uid != 3212513521) show_error($"{_GMFUNCTION_} :: _settings expected SdlGamepadForceSettings", true);
        __SdlGamepadForceSettings_encode(_settings, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);
    }

    var __return_value__ = __sdl_gamepad_force_update(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function sdl_gamepad_force_run (no wrapper is required)


// Skipping function sdl_gamepad_force_stop (no wrapper is required)


// Skipping function sdl_gamepad_force_destroy (no wrapper is required)


// Skipping function sdl_gamepad_force_set_gain (no wrapper is required)


// Skipping function sdl_gamepad_force_set_center (no wrapper is required)


/**
 * @param {Struct.SdlGamepadVirtualOptions} _options
 * @returns {Real}
 */
function sdl_gamepad_virtual_create(_options)
{
    var __available__ = __GMSDLGamepad_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _options, type: optional<struct SdlGamepadVirtualOptions>
    if (is_undefined(_options))
    {
        buffer_write(__args_buffer__, buffer_bool, false);
    }
    else
    {
        buffer_write(__args_buffer__, buffer_bool, true);
        if (_options.__uid != 1558574506) show_error($"{_GMFUNCTION_} :: _options expected SdlGamepadVirtualOptions", true);
        __SdlGamepadVirtualOptions_encode(_options, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);
    }

    var __return_value__ = __sdl_gamepad_virtual_create(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function sdl_gamepad_virtual_destroy (no wrapper is required)


// Skipping function sdl_gamepad_virtual_button (no wrapper is required)


// Skipping function sdl_gamepad_virtual_axis (no wrapper is required)


// Skipping function sdl_gamepad_virtual_touch (no wrapper is required)


// Skipping function sdl_gamepad_virtual_motion (no wrapper is required)


// Skipping function sdl_gamepad_virtual_raw (no wrapper is required)


/**
 * @param {Real} _pad
 * @returns {Struct.SdlGamepadVirtualOutput}
 */
function sdl_gamepad_virtual_get_output(_pad)
{
    var __available__ = __GMSDLGamepad_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __sdl_gamepad_virtual_get_output(_pad, buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    if (buffer_read(__ret_buffer__, buffer_bool))
    {
        __result__ = __SdlGamepadVirtualOutput_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    }
    else
    {
        __result__ = undefined;
    }
    return __result__;
}

/// @ignore
function __GMSDLGamepad_get_decoders()
{
    static __decoders__ = [
        __SdlGamepadOptions_decode,
        __SdlGamepadEvent_decode,
        __SdlGamepadInfo_decode,
        __SdlGamepadState_decode,
        __SdlGamepadTouch_decode,
        __SdlGamepadMotionState_decode,
        __SdlGamepadAimSettings_decode,
        __SdlGamepadAim_decode,
        __SdlGamepadCalibration_decode,
        __SdlGamepadCapture_decode,
        __SdlGamepadForceSettings_decode,
        __SdlGamepadVirtualOptions_decode,
        __SdlGamepadVirtualOutput_decode
    ];
    return __decoders__;
}
/// @ignore
function __GMSDLGamepad_get_dispatcher()
{
    static __dispatcher__ = new __GMNativeFunctionDispatcher(function(_buffer, _size) {
        // tools/patch_callbacks_web.py
        var _n = __GMSDLGamepad_invocation_handler(_buffer, _size);
        if (_n > 0 && os_browser != browser_not_a_browser)
        {
            var _b = __ext_core_get_async_buffer(); // writes "undefined" over the first byte
            buffer_set_used_size(_b, _n);
            buffer_poke(_b, 0, buffer_u8, EXT_CORE_GM_TYPE_ARRAY);
        }
        return _n;
    }, __GMSDLGamepad_get_decoders());
    return __dispatcher__;
}
/// @ignore
function __GMSDLGamepad_is_available()
{
    static __available__ = extension_exists("GMSDLGamepad");
    return __available__;
}
// #####################################################################
// # Exports
// #####################################################################

#export SdlGamepadError, SdlGamepadEventType, SdlGamepadType, SdlGamepadButton, SdlGamepadAxis, SdlGamepadSide, SdlGamepadConnection, SdlGamepadPower, SdlGamepadCapability, SdlGamepadMotion, SdlGamepadAimSpace, SdlGamepadForce, SdlGamepadOptions, SdlGamepadEvent, SdlGamepadInfo, SdlGamepadState, SdlGamepadTouch, SdlGamepadMotionState, SdlGamepadAimSettings, SdlGamepadAim, SdlGamepadCalibration, SdlGamepadCapture, SdlGamepadForceSettings, SdlGamepadVirtualOptions, SdlGamepadVirtualOutput, sdl_gamepad_init, sdl_gamepad_get_info, sdl_gamepad_get_state, sdl_gamepad_get_touch, sdl_gamepad_trigger_positions, sdl_gamepad_trigger_positions_vibration, sdl_gamepad_trigger_raw, sdl_gamepad_get_motion, sdl_gamepad_calibrate, sdl_gamepad_aim_set, sdl_gamepad_aim, sdl_gamepad_capture, sdl_gamepad_force_create, sdl_gamepad_force_update, sdl_gamepad_virtual_create, sdl_gamepad_virtual_get_output
