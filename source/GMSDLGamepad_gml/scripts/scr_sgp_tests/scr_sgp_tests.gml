// The autotest. Virtual controllers do what a player would do; what the extension says about them is compared with what was put
// in, and with the same calculation written a second time in GML. Parts that need several frames return a function that is
// called every frame until it returns true.

#macro GT_G 9.80665

function gt_start()
{
    global.gt_state = { passed: 0, failed: 0, lines: [], part: "", index: -1, frames: 0, done: false, before: 0, bad: 0, time: 0, seed: 1, wait: undefined, parts: [], shared: {}, events: [], others: 0 };
    var _p = global.gt_state.parts;
    array_push(_p, ["before init", gt_before], ["names", gt_names], ["init and options", gt_init], ["every type", gt_types], ["buttons", gt_buttons], ["sticks and triggers", gt_axes]);
    array_push(_p, ["slots", gt_slots], ["press to join", gt_join], ["events", gt_events], ["rumble and lights", gt_rumble], ["trigger effects", gt_triggers], ["touchpad", gt_touch]);
    array_push(_p, ["motion", gt_motion], ["orientation", gt_orientation], ["calibration", gt_calibration], ["gyro aiming", gt_aiming], ["flick stick", gt_flick], ["Joy-Cons", gt_joycons]);
    array_push(_p, ["mappings", gt_mappings], ["remapping", gt_remapping], ["unknown joystick", gt_unmapped], ["waiting for a button", gt_capture], ["force feedback", gt_force]);
    array_push(_p, ["pads that are gone", gt_gone], ["random input", gt_random_input], ["GML tools", gt_tools]);
    if (gt_wants("fakepads")) array_push(_p, ["browser's controllers", gt_browser]);
    if (os_type == os_linux && environment_get_variable("GMSDLGAMEPAD_EXPECT") == "dualsense") array_push(_p, ["a DualSense", gt_dualsense]);
    array_push(_p, ["shutdown", gt_shutdown]);
}

/// Call every frame until global.gt_state.done
function gt_step()
{
    var _t = global.gt_state;
    if (_t.done) return;
    _t.frames++;
    if (_t.wait != undefined)
    {
        var _w = _t.wait;
        if (!_w())
        {
            if (_t.frames < 900) return;
            gt_ok(false, "this never ended");
        }
        _t.wait = undefined;
    }
    if (_t.index >= 0)
    {
        gt_clear();
        gt_log($"{_t.part}: {_t.passed + _t.failed - _t.before} checks, {_t.failed - _t.bad} failed, {(get_timer() - _t.time) div 1000} ms");
    }
    _t.index++;
    _t.frames = 0;
    if (_t.index >= array_length(_t.parts)) { _t.part = ""; _t.done = true; return; }
    _t.part = _t.parts[_t.index][0];
    _t.before = _t.passed + _t.failed;
    _t.bad = _t.failed;
    _t.time = get_timer();
    _t.shared = {};
    var _f = _t.parts[_t.index][1];
    _t.wait = _f();
}

function gt_log(_line) { array_push(global.gt_state.lines, _line); show_debug_message("GSG: " + _line); }

function gt_ok(_good, _what)
{
    if (_good) { global.gt_state.passed++; return true; }
    global.gt_state.failed++;
    if (global.gt_state.failed - global.gt_state.bad <= 12) gt_log($"  FAILED {global.gt_state.part}: {_what}   [{sdl_gamepad_last_error()}]");
    return false;
}
function gt_same(_value, _expected, _what) { return gt_ok(_value == _expected, $"{_what}: \"{_value}\", expected \"{_expected}\""); }
function gt_near(_value, _expected, _error, _what) { return gt_ok(is_numeric(_value) && abs(_value - _expected) <= _error, $"{_what}: {_value}, expected {_expected}"); }
/// A SdlGamepadError, with words in sdl_gamepad_last_error when it isn't Ok
function gt_code(_code, _expected, _what) { return gt_ok(_code == _expected && (sdl_gamepad_last_error() != "") == (_expected != 0), $"{_what}: {_code}, expected {_expected}"); }

/// 0 to count - 1, the same on every platform
function gt_random(_count)
{
    global.gt_state.seed = (global.gt_state.seed * 75 + 74) mod 65537;
    return global.gt_state.seed mod _count;
}

/// A virtual controller that is connected already
function gt_pad(_type = SdlGamepadType.Standard, _name = undefined, _unmapped = false)
{
    var _o = new SdlGamepadVirtualOptions();
    _o.type = _type;
    _o.name = _name;
    _o.unmapped = _unmapped;
    var _pad = sdl_gamepad_virtual_create(_o);
    gt_ok(_pad > 0, $"virtual_create gives {_pad}");
    sdl_gamepad_update();
    return _pad;
}

/// Removes all virtual controllers
function gt_clear()
{
    if (!sdl_gamepad_is_ready()) return;
    sdl_gamepad_update();
    for (var _i = sdl_gamepad_count() - 1; _i >= 0; _i--)
    {
        var _pad = sdl_gamepad_at(_i), _info = sdl_gamepad_get_info(_pad);
        if (_info != undefined && _info.virtual_pad) sdl_gamepad_virtual_destroy(_pad);
    }
    sdl_gamepad_update();
}

/// init with options, and the events into global.gt_state.events
function gt_open(_options = undefined)
{
    global.gt_state.events = [];
    return sdl_gamepad_init(_options, function(_event) { array_push(global.gt_state.events, _event); });
}

/// How many events of this type came for a pad; the last one is put into shared.event
function gt_heard(_type, _pad)
{
    var _n = 0, _all = global.gt_state.events;
    for (var _i = 0; _i < array_length(_all); _i++) if (_all[_i].type == _type && _all[_i].pad == _pad) { _n++; global.gt_state.shared.event = _all[_i]; }
    return _n;
}

// ------------------------------------------------------------------------------------------------ start

function gt_before()
{
    gt_same(sdl_gamepad_get_version(), "1.0.0", "version");
    gt_same(sdl_gamepad_get_sdl_version(), "3.4.22", "SDL's version");
    sdl_gamepad_shutdown();
    gt_ok(!sdl_gamepad_is_ready(), "not ready");
    gt_code(sdl_gamepad_update(), SdlGamepadError.NotInitialized, "update");
    gt_code(sdl_gamepad_rumble(1, 1, 1, 1), SdlGamepadError.NotInitialized, "rumble");
    gt_code(sdl_gamepad_set_slot(1, 0), SdlGamepadError.NotInitialized, "set_slot");
    gt_code(sdl_gamepad_add_mappings("x"), SdlGamepadError.NotInitialized, "add_mappings");
    gt_code(sdl_gamepad_virtual_create(undefined), SdlGamepadError.NotInitialized, "virtual_create");
    gt_code(sdl_gamepad_virtual_button(1, 0, true), SdlGamepadError.NotInitialized, "virtual_button");
    gt_ok(sdl_gamepad_count() == 0 && sdl_gamepad_at(0) == 0 && sdl_gamepad_in_slot(0) == 0, "no controllers");
    gt_ok(sdl_gamepad_get_info(1) == undefined && sdl_gamepad_get_state(1) == undefined && sdl_gamepad_aim(1) == undefined, "undefined instead of structs");
    var _o = new SdlGamepadOptions();
    _o.slots = 17;
    gt_code(sdl_gamepad_init(_o, undefined), SdlGamepadError.InvalidArgument, "17 slots");
    _o.slots = 0;
    gt_code(sdl_gamepad_init(_o, undefined), SdlGamepadError.InvalidArgument, "no slots");
    gt_ok(!sdl_gamepad_is_ready(), "still not ready");
}

/// What is written on the buttons: South, East, West, North, Back, Guide, Start, LeftShoulder, RightShoulder, LeftTrigger, RightTrigger
function gt_names()
{
    var _buttons = [0, 1, 2, 3, 4, 5, 6, 9, 10, 26, 27], _table = [
        [SdlGamepadType.Standard, "A", "B", "X", "Y", "Back", "Guide", "Start", "LB", "RB", "LT", "RT"],
        [SdlGamepadType.Xbox360, "A", "B", "X", "Y", "Back", "Guide", "Start", "LB", "RB", "LT", "RT"],
        [SdlGamepadType.XboxOne, "A", "B", "X", "Y", "View", "Xbox", "Menu", "LB", "RB", "LT", "RT"],
        [SdlGamepadType.PS3, "Cross", "Circle", "Square", "Triangle", "Select", "PS", "Start", "L1", "R1", "L2", "R2"],
        [SdlGamepadType.PS4, "Cross", "Circle", "Square", "Triangle", "Share", "PS", "Options", "L1", "R1", "L2", "R2"],
        [SdlGamepadType.PS5, "Cross", "Circle", "Square", "Triangle", "Create", "PS", "Options", "L1", "R1", "L2", "R2"],
        [SdlGamepadType.SwitchPro, "B", "A", "Y", "X", "Minus", "Home", "Plus", "L", "R", "ZL", "ZR"],
        [SdlGamepadType.JoyConLeft, "Left", "Down", "Up", "Right", "", "Capture", "Minus", "SL", "SR", "", ""],
        [SdlGamepadType.JoyConRight, "A", "X", "B", "Y", "", "Home", "Plus", "SL", "SR", "", ""],
        [SdlGamepadType.JoyConPair, "B", "A", "Y", "X", "Minus", "Home", "Plus", "L", "R", "ZL", "ZR"],
        [SdlGamepadType.GameCube, "A", "X", "B", "Y", "Back", "Guide", "Start", "", "Z", "L", "R"],
        [SdlGamepadType.Steam, "A", "B", "X", "Y", "View", "Steam", "Menu", "L1", "R1", "L2", "R2"]];
    for (var _t = 0; _t < array_length(_table); _t++) for (var _b = 0; _b < array_length(_buttons); _b++)
        gt_same(sdl_gamepad_type_label(_table[_t][0], _buttons[_b]), _table[_t][_b + 1], $"{sdl_gamepad_type_name(_table[_t][0])}, button {_buttons[_b]}");
    gt_same(sdl_gamepad_type_glyph(SdlGamepadType.XboxOne, SdlGamepadButton.South), "xbox_a", "glyph");
    gt_same(sdl_gamepad_type_glyph(SdlGamepadType.PS5, SdlGamepadButton.East), "ps5_circle", "glyph");
    gt_same(sdl_gamepad_type_glyph(SdlGamepadType.PS4, SdlGamepadButton.DpadUp), "ps4_dpad_up", "glyph");
    gt_same(sdl_gamepad_type_glyph(SdlGamepadType.SwitchPro, SdlGamepadButton.RightTrigger), "switch_zr", "glyph");
    gt_same(sdl_gamepad_type_glyph(SdlGamepadType.JoyConLeft, SdlGamepadButton.LeftTrigger), "", "glyph of a button that isn't there");
    gt_same(sdl_gamepad_type_label(99, 0) + sdl_gamepad_type_label(-1, 0) + sdl_gamepad_type_label(1, 28) + sdl_gamepad_type_label(1, -1) + sdl_gamepad_type_name(13), "", "wrong numbers");
    gt_same(sdl_gamepad_type_name(SdlGamepadType.PS5), "PlayStation 5", "type name");

    var _names = ["a", "b", "x", "y", "back", "guide", "start", "leftstick", "rightstick", "leftshoulder", "rightshoulder", "dpup", "dpdown", "dpleft", "dpright", "misc1", "paddle1",
        "paddle2", "paddle3", "paddle4", "touchpad", "misc2", "misc3", "misc4", "misc5", "misc6", "lefttrigger", "righttrigger"];
    for (var _i = 0; _i < 28; _i++) gt_same(sdl_gamepad_button_target(_i), _names[_i], "target of a button");
    gt_same(sdl_gamepad_button_target(28) + sdl_gamepad_button_target(-1) + sdl_gamepad_axis_target(6) + sdl_gamepad_axis_target(-1), "", "targets that don't exist");
    gt_same(sdl_gamepad_axis_target(SdlGamepadAxis.LeftY) + sdl_gamepad_axis_target(SdlGamepadAxis.RightTrigger), "leftyrighttrigger", "targets of axes");
}

function gt_init()
{
    gt_code(gt_open(), 0, "init");
    gt_ok(sdl_gamepad_is_ready(), "ready");
    sdl_gamepad_update();
    global.gt_state.others = sdl_gamepad_count();
    gt_log($"{global.gt_state.others} real controllers are connected");
    for (var _i = 0; _i < global.gt_state.others; _i++)
    {
        var _real = sdl_gamepad_get_info(sdl_gamepad_at(_i));
        gt_log($"  {_real.name}: type {_real.type}, guid {_real.guid}, capabilities {_real.capabilities}, battery {_real.battery}");
    }
    var _pad = gt_pad();
    gt_same(sdl_gamepad_count(), global.gt_state.others + 1, "count");
    gt_same(sdl_gamepad_at(sdl_gamepad_count() - 1), _pad, "the newest is the last");
    gt_ok(sdl_gamepad_at(-1) == 0 && sdl_gamepad_at(sdl_gamepad_count()) == 0, "outside the list");
    // again, with other options: the pads stay
    var _o = new SdlGamepadOptions();
    _o.slots = 4;
    gt_code(gt_open(_o), 0, "init again");
    gt_ok(sdl_gamepad_is_connected(_pad), "the pad is still there");
    gt_code(sdl_gamepad_set_slot(_pad, 4), SdlGamepadError.InvalidArgument, "slot 4 of 0 to 3");
    gt_code(sdl_gamepad_set_hint("", "1"), SdlGamepadError.InvalidArgument, "a hint without a name");
    gt_code(sdl_gamepad_set_hint("SDL_JOYSTICK_HIDAPI_STEAM", "0"), 0, "a hint");
    gt_code(sdl_gamepad_set_exclusive(false), 0, "exclusive off");
    gt_code(sdl_gamepad_set_exclusive(true), 0, "exclusive on");
    gt_open();
}

// ------------------------------------------------------------------------------------------------ what a controller is

function gt_types()
{
    var _cap = SdlGamepadCapability.Rumble, _gyro = SdlGamepadCapability.Gyro | SdlGamepadCapability.Accelerometer, _player = SdlGamepadCapability.PlayerLight;
    var _caps = [_cap, _cap, _cap | _player, _cap | SdlGamepadCapability.TriggerRumble, _cap | _player | _gyro, _cap | SdlGamepadCapability.ColorLight | _gyro | SdlGamepadCapability.Touchpad,
        _cap | SdlGamepadCapability.ColorLight | _player | _gyro | SdlGamepadCapability.Touchpad | SdlGamepadCapability.TriggerEffects, _cap | _player | _gyro, _cap | _player | _gyro,
        _cap | _player | _gyro, _cap | _player | _gyro, _cap, _cap | _gyro | SdlGamepadCapability.Touchpad];
    for (var _type = 1; _type <= 12; _type++)
    {
        var _pad = gt_pad(_type), _i = sdl_gamepad_get_info(_pad), _name = sdl_gamepad_type_name(_type);
        if (!gt_ok(_i != undefined, $"{_name}: info")) continue;
        gt_same(_i.pad, _pad, _name + ": pad");
        gt_same(_i.type, _type, _name + ": type");
        gt_same(sdl_gamepad_get_type(_pad), _type, _name + ": get_type");
        gt_ok(_i.mapped && _i.virtual_pad && !_i.steam, _name + ": mapped, virtual, not Steam's");
        gt_same(_i.capabilities, _caps[_type], _name + ": capabilities");
        gt_ok(sdl_gamepad_can(_pad, _caps[_type]) && !sdl_gamepad_can(_pad, SdlGamepadCapability.ForceFeedback) && !sdl_gamepad_can(_pad, _caps[_type] | SdlGamepadCapability.ForceFeedback) && !sdl_gamepad_can(_pad, 0), _name + ": can");
        gt_ok(string_pos("Virtual", _i.name) == 1 && _i.name == sdl_gamepad_get_name(_pad), $"{_name}: name {_i.name}");
        gt_same(string_length(_i.guid), 32, _name + ": guid");
        gt_same(_i.touchpads, _type == 5 || _type == 6 || _type == 12 ? 1 : 0, _name + ": touchpads");
        gt_same(_i.touch_fingers, _i.touchpads * 2, _name + ": fingers");
        gt_ok(_i.battery == -1 && sdl_gamepad_get_battery(_pad) == -1 && sdl_gamepad_get_power(_pad) == _i.power, _name + ": battery");
        // every button it has: pressed, held, let go, and its name
        for (var _b = 0; _b < 28; _b++)
        {
            var _has = ((_i.buttons >> _b) & 1) == 1, _code = sdl_gamepad_virtual_button(_pad, _b, true);
            if (!_has) { gt_ok(_code == SdlGamepadError.InvalidArgument, $"{_name}: button {_b} isn't there, {_code}"); continue; }
            sdl_gamepad_update();
            var _s = sdl_gamepad_get_state(_pad);
            gt_ok(_code == 0 && _s.buttons == (1 << _b) && _s.pressed == (1 << _b) && _s.released == 0, $"{_name}: button {_b} down: {_code}, {_s}");
            if (_b == SdlGamepadButton.Guide) gt_guide_wait();
            sdl_gamepad_virtual_button(_pad, _b, false);
            sdl_gamepad_update();
            _s = sdl_gamepad_get_state(_pad);
            gt_ok(_s.buttons == 0 && _s.pressed == 0 && _s.released == (1 << _b), $"{_name}: button {_b} up: {_s}");
            var _label = sdl_gamepad_button_label(_pad, _b);
            gt_ok(_label != "" && _label == sdl_gamepad_type_label(_type, _b), $"{_name}: button {_b} is \"{_label}\", its type says \"{sdl_gamepad_type_label(_type, _b)}\"");
            gt_ok(sdl_gamepad_button_glyph(_pad, _b) == sdl_gamepad_type_glyph(_type, _b), $"{_name}: glyph of {_b}");
        }
        gt_same(sdl_gamepad_get_confirm_button(_pad), _type == 7 || _type == 10 ? SdlGamepadButton.East : SdlGamepadButton.South, _name + ": yes");
        gt_code(sdl_gamepad_virtual_destroy(_pad), 0, _name + ": destroy");
        sdl_gamepad_update();
        gt_ok(!sdl_gamepad_is_connected(_pad), _name + ": gone");
    }
    // an own name, and the parts switched off
    var _o = new SdlGamepadVirtualOptions();
    _o.type = SdlGamepadType.PS5;
    _o.name = "Ñandú ✓";
    _o.sensors = false;
    _o.touchpad = false;
    var _pad = sdl_gamepad_virtual_create(_o);
    sdl_gamepad_update();
    gt_same(sdl_gamepad_get_name(_pad), "Ñandú ✓", "own name");
    gt_ok(!sdl_gamepad_can(_pad, SdlGamepadCapability.Gyro) && !sdl_gamepad_can(_pad, SdlGamepadCapability.Touchpad), "without sensors and touchpad");
    gt_same(sdl_gamepad_axis_label(_pad, SdlGamepadAxis.LeftX) + sdl_gamepad_axis_glyph(_pad, SdlGamepadAxis.RightX) + sdl_gamepad_axis_label(_pad, SdlGamepadAxis.LeftTrigger), "Left stickps5_right_stickL2", "names of axes");
}

function gt_buttons()
{
    var _pad = gt_pad();
    sdl_gamepad_virtual_button(_pad, SdlGamepadButton.South, true);
    sdl_gamepad_virtual_button(_pad, SdlGamepadButton.DpadLeft, true);
    gt_ok(!sdl_gamepad_button(_pad, SdlGamepadButton.South), "nothing happens before the update");
    sdl_gamepad_update();
    gt_ok(sdl_gamepad_button(_pad, SdlGamepadButton.South) && sdl_gamepad_button_pressed(_pad, SdlGamepadButton.South) && !sdl_gamepad_button_released(_pad, SdlGamepadButton.South), "down and pressed");
    gt_ok(sdl_gamepad_button(_pad, SdlGamepadButton.DpadLeft) && !sdl_gamepad_button(_pad, SdlGamepadButton.DpadRight), "the d-pad");
    gt_same(sdl_gamepad_find_pressed(SdlGamepadButton.South, false), _pad, "find_pressed");
    gt_same(sdl_gamepad_find_pressed(-1, false), _pad, "find_pressed, any");
    gt_same(sdl_gamepad_find_pressed(SdlGamepadButton.North, false), 0, "find_pressed, another button");
    gt_same(sdl_gamepad_find_pressed(-1, true), 0, "find_pressed, without a slot");
    gt_ok(sdl_gamepad_button_time(_pad, SdlGamepadButton.South) > 0 && sdl_gamepad_button_time(_pad, SdlGamepadButton.North) == 0, "button_time");
    sdl_gamepad_update();
    gt_ok(sdl_gamepad_button(_pad, SdlGamepadButton.South) && !sdl_gamepad_button_pressed(_pad, SdlGamepadButton.South), "still down, pressed only once");
    gt_ok(!sdl_gamepad_button(_pad, 28) && !sdl_gamepad_button(_pad, -1) && !sdl_gamepad_button_pressed(_pad, 99) && sdl_gamepad_button_time(_pad, 40) == 0, "buttons that don't exist");
    global.gt_state.shared.pad = _pad;
    global.gt_state.shared.start = get_timer();
    return function()
    {
        var _s = global.gt_state.shared, _gone = (get_timer() - _s.start) / 1000000;
        if (_gone < 0.5) return false;
        sdl_gamepad_update();
        var _time = sdl_gamepad_button_time(_s.pad, SdlGamepadButton.South);
        gt_near(_time, (get_timer() - _s.start) / 1000000, 0.1, "seconds held");
        sdl_gamepad_virtual_button(_s.pad, SdlGamepadButton.South, false);
        sdl_gamepad_update();
        gt_ok(sdl_gamepad_button_released(_s.pad, SdlGamepadButton.South) && sdl_gamepad_button_time(_s.pad, SdlGamepadButton.South) == 0, "released");
        return true;
    };
}

/// The round dead zone once more, in GML
function gt_stick(_x, _y, _dead, _outer)
{
    var _l = sqrt(_x * _x + _y * _y);
    if (_l <= _dead) return [0, 0];
    var _k = min(1, (_l - _dead) / (_outer - _dead)) / _l;
    return [_x * _k, _y * _k];
}

function gt_axes()
{
    var _pad = gt_pad(), _places = [[0, 0], [0.1, 0.05], [0.15, 0.1], [0.5, 0], [0, -0.5], [1, 0], [-1, 0], [0.7, 0.7], [-0.9, 0.9], [1, 1], [0.3, -0.8]];
    for (var _z = 0; _z < 2; _z++)
    {
        var _dead = _z == 0 ? 0.15 : 0.3, _outer = _z == 0 ? 0.97 : 0.8, _trigger = _z == 0 ? 0.04 : 0.2;
        if (_z == 1) gt_code(sdl_gamepad_set_deadzone(_pad, _dead, _outer, _trigger), 0, "set_deadzone");
        for (var _i = 0; _i < array_length(_places); _i++)
        {
            var _x = _places[_i][0], _y = _places[_i][1];
            sdl_gamepad_virtual_axis(_pad, SdlGamepadAxis.LeftX, _x);
            sdl_gamepad_virtual_axis(_pad, SdlGamepadAxis.LeftY, _y);
            sdl_gamepad_virtual_axis(_pad, SdlGamepadAxis.RightX, _y);
            sdl_gamepad_virtual_axis(_pad, SdlGamepadAxis.RightY, _x);
            sdl_gamepad_virtual_axis(_pad, SdlGamepadAxis.LeftTrigger, abs(_x));
            sdl_gamepad_update();
            var _l = gt_stick(_x, _y, _dead, _outer), _r = gt_stick(_y, _x, _dead, _outer), _s = sdl_gamepad_get_state(_pad);
            gt_ok(abs(_s.left_x - _l[0]) + abs(_s.left_y - _l[1]) + abs(_s.right_x - _r[0]) + abs(_s.right_y - _r[1]) < 0.002, $"sticks at {_places[_i]}: {_s}, expected {_l} {_r}");
            gt_near(sdl_gamepad_axis(_pad, SdlGamepadAxis.LeftX), _s.left_x, 0.00001, "axis");
            gt_near(sdl_gamepad_axis_raw(_pad, SdlGamepadAxis.LeftX), _x, 0.0002, "axis_raw");
            gt_near(_s.left_trigger, abs(_x) <= _trigger ? 0 : (abs(_x) - _trigger) / (1 - _trigger), 0.002, "trigger");
        }
    }
    gt_code(sdl_gamepad_set_deadzone(_pad, 0.5, 0.4, 0), SdlGamepadError.InvalidArgument, "outer inside stick");
    gt_code(sdl_gamepad_set_deadzone(_pad, -0.1, 0.4, 0), SdlGamepadError.InvalidArgument, "below 0");
    gt_code(sdl_gamepad_set_deadzone(_pad, 0.1, 0.9, 1), SdlGamepadError.InvalidArgument, "a trigger that never moves");
    gt_ok(sdl_gamepad_axis(_pad, 6) == 0 && sdl_gamepad_axis(_pad, -1) == 0 && sdl_gamepad_axis_raw(_pad, 6) == 0, "axes that don't exist");

    // a trigger as a button, with some slack so that it doesn't flicker
    sdl_gamepad_virtual_axis(_pad, SdlGamepadAxis.LeftTrigger, 0);
    sdl_gamepad_update();
    gt_code(sdl_gamepad_set_trigger_point(_pad, 0.5), 0, "set_trigger_point");
    var _moves = [[0.49, false], [0.51, true], [0.45, true], [0.4, false], [0.48, false], [1, true], [0, false]];
    for (var _i = 0; _i < array_length(_moves); _i++)
    {
        sdl_gamepad_virtual_axis(_pad, SdlGamepadAxis.RightTrigger, _moves[_i][0]);
        sdl_gamepad_update();
        gt_same(sdl_gamepad_button(_pad, SdlGamepadButton.RightTrigger), _moves[_i][1], $"trigger at {_moves[_i][0]}");
    }
    gt_code(sdl_gamepad_set_trigger_point(_pad, 0), SdlGamepadError.InvalidArgument, "point 0");
    gt_code(sdl_gamepad_set_trigger_point(_pad, 1.1), SdlGamepadError.InvalidArgument, "point 1.1");
    gt_code(sdl_gamepad_virtual_axis(_pad, 6, 0), SdlGamepadError.InvalidArgument, "a virtual axis that isn't there");
}

// ------------------------------------------------------------------------------------------------ players

function gt_slots()
{
    var _n = global.gt_state.others; // real ones keep the first slots
    var _o = new SdlGamepadOptions();
    _o.slots = _n + 3;
    gt_open(_o);
    var _a = gt_pad(SdlGamepadType.PS5), _b = gt_pad(SdlGamepadType.XboxOne), _c = gt_pad(SdlGamepadType.SwitchPro), _d = gt_pad(SdlGamepadType.PS4);
    gt_ok(sdl_gamepad_get_slot(_a) == _n && sdl_gamepad_get_slot(_b) == _n + 1 && sdl_gamepad_get_slot(_c) == _n + 2, "slots in the order of arrival");
    gt_same(sdl_gamepad_get_slot(_d), -1, "no slot left for the fourth");
    gt_ok(sdl_gamepad_in_slot(_n + 1) == _b && sdl_gamepad_in_slot(_n + 3) == 0 && sdl_gamepad_in_slot(-1) == 0, "in_slot");
    gt_same(sdl_gamepad_virtual_get_output(_b).player, _n + 1, "the controller knows its number");
    // two change places
    gt_code(sdl_gamepad_set_slot(_a, _n + 1), 0, "set_slot");
    gt_ok(sdl_gamepad_get_slot(_a) == _n + 1 && sdl_gamepad_get_slot(_b) == _n, "they changed places");
    gt_ok(sdl_gamepad_virtual_get_output(_a).player == _n + 1 && sdl_gamepad_virtual_get_output(_b).player == _n, "their lights too");
    // the one without a slot takes one: the other is out
    gt_code(sdl_gamepad_set_slot(_d, _n + 2), 0, "a slot for the fourth");
    gt_ok(sdl_gamepad_get_slot(_d) == _n + 2 && sdl_gamepad_get_slot(_c) == -1, "the third is out");
    gt_code(sdl_gamepad_set_slot(_d, _n + 2), 0, "the same again");
    gt_code(sdl_gamepad_set_slot(_d, -1), 0, "no slot");
    gt_same(sdl_gamepad_in_slot(_n + 2), 0, "the slot is free");
    gt_code(sdl_gamepad_set_slot(_a, -2), SdlGamepadError.InvalidArgument, "slot -2");
    // unplugged and plugged in again: back to the same player, though another slot is free
    sdl_gamepad_virtual_destroy(_a);
    sdl_gamepad_virtual_destroy(_b);
    sdl_gamepad_update();
    _a = gt_pad(SdlGamepadType.PS5);
    gt_same(sdl_gamepad_get_slot(_a), _n + 1, "the PS5 controller has its slot again");
    _b = gt_pad(SdlGamepadType.XboxOne);
    gt_same(sdl_gamepad_get_slot(_b), _n, "the Xbox controller too");
    // fewer slots
    _o.slots = _n + 1;
    gt_open(_o);
    gt_ok(sdl_gamepad_get_slot(_a) == -1 && sdl_gamepad_get_slot(_b) == _n, "fewer slots");
    gt_open(new SdlGamepadOptions());
}

function gt_join()
{
    var _o = new SdlGamepadOptions();
    _o.slots = 16;
    _o.auto_slots = false;
    gt_open(_o);
    var _pad = gt_pad(SdlGamepadType.GameCube, "Joiner");
    gt_same(sdl_gamepad_get_slot(_pad), -1, "no slot by itself");
    gt_same(sdl_gamepad_find_pressed(-1, true), 0, "nobody pressed");
    sdl_gamepad_virtual_button(_pad, SdlGamepadButton.Start, true);
    sdl_gamepad_update();
    gt_same(sdl_gamepad_find_pressed(SdlGamepadButton.Start, true), _pad, "this one");
    gt_code(sdl_gamepad_set_slot(_pad, 15), 0, "it joins");
    gt_same(sdl_gamepad_find_pressed(SdlGamepadButton.Start, true), 0, "nobody else");
    gt_open(new SdlGamepadOptions());
}

function gt_events()
{
    global.gt_state.events = [];
    var _s = global.gt_state.shared;
    _s.a = gt_pad(SdlGamepadType.PS4, "Event A");
    _s.b = gt_pad(SdlGamepadType.Xbox360, "Event B");
    _s.slot_a = sdl_gamepad_get_slot(_s.a);
    _s.slot_b = sdl_gamepad_get_slot(_s.b);
    sdl_gamepad_set_slot(_s.a, _s.slot_b);
    sdl_gamepad_virtual_destroy(_s.a);
    sdl_gamepad_update();
    return function()
    {
        var _s = global.gt_state.shared;
        if (gt_heard(SdlGamepadEventType.Disconnected, _s.a) == 0) return false;
        gt_ok(_s.event.slot == _s.slot_b && _s.event.name == "Event A", $"disconnected: {_s.event}");
        gt_same(gt_heard(SdlGamepadEventType.Connected, _s.a), 1, "A connected once");
        gt_ok(_s.event.slot == _s.slot_a && _s.event.name == "Event A", $"connected: {_s.event}");
        gt_same(gt_heard(SdlGamepadEventType.Connected, _s.b), 1, "B connected once");
        gt_same(gt_heard(SdlGamepadEventType.SlotChanged, _s.a), 1, "A changed its slot");
        gt_ok(_s.event.slot == _s.slot_b && _s.event.value == _s.slot_a, $"slot changed: {_s.event}");
        gt_same(gt_heard(SdlGamepadEventType.SlotChanged, _s.b), 1, "B changed its slot");
        gt_same(gt_heard(SdlGamepadEventType.Disconnected, _s.b), 0, "B is still there");
        return true;
    };
}

// ------------------------------------------------------------------------------------------------ output

function gt_rumble()
{
    var _pad = gt_pad(SdlGamepadType.XboxOne), _out;
    gt_code(sdl_gamepad_rumble(_pad, 0.5, 1, 2), 0, "rumble");
    _out = sdl_gamepad_virtual_get_output(_pad);
    gt_ok(abs(_out.rumble_low - 0.5) < 0.001 && _out.rumble_high == 1, $"it rumbles: {_out}");
    gt_code(sdl_gamepad_rumble(_pad, 2, -1, 0), 0, "too much is cut");
    _out = sdl_gamepad_virtual_get_output(_pad);
    gt_ok(_out.rumble_low == 1 && _out.rumble_high == 0, $"1 and 0: {_out}");
    gt_code(sdl_gamepad_rumble_triggers(_pad, 0.25, 0.75, 0), 0, "rumble_triggers");
    _out = sdl_gamepad_virtual_get_output(_pad);
    gt_ok(abs(_out.rumble_left - 0.25) < 0.001 && abs(_out.rumble_right - 0.75) < 0.001 && _out.rumble_low == 1, $"triggers: {_out}");
    gt_code(sdl_gamepad_rumble_stop(_pad), 0, "rumble_stop");
    _out = sdl_gamepad_virtual_get_output(_pad);
    gt_ok(_out.rumble_low == 0 && _out.rumble_high == 0 && _out.rumble_left == 0 && _out.rumble_right == 0, $"silence: {_out}");
    gt_code(sdl_gamepad_set_light(_pad, c_red), SdlGamepadError.Unsupported, "no light");
    gt_code(sdl_gamepad_rumble(_pad, NaN, 0, 0), SdlGamepadError.InvalidArgument, "not a number");

    var _ps = gt_pad(SdlGamepadType.PS5);
    gt_same(sdl_gamepad_virtual_get_output(_ps).color, -1, "no colour yet");
    gt_code(sdl_gamepad_set_light(_ps, #ff8020), 0, "set_light");
    gt_same(sdl_gamepad_virtual_get_output(_ps).color, #ff8020, "the colour");
    gt_code(sdl_gamepad_set_light(_ps, -1), SdlGamepadError.InvalidArgument, "not a colour");
    gt_code(sdl_gamepad_rumble_triggers(_ps, 1, 1, 1), SdlGamepadError.Unsupported, "no motors in the triggers");
    gt_code(sdl_gamepad_set_player_lights(_ps, 21), 0, "set_player_lights");
    var _e = sdl_gamepad_virtual_get_output(_ps).effect;
    gt_ok(string_length(_e) == 94 && string_copy(_e, 1, 4) == "0010" && string_copy(_e, 87, 2) == "35", $"player lights: {_e}");
    gt_code(sdl_gamepad_set_player_lights(_ps, 32), SdlGamepadError.InvalidArgument, "lights 32");
    gt_code(sdl_gamepad_set_player_lights(_ps, -1), 0, "the slot's lights again");
    gt_same(sdl_gamepad_virtual_get_output(_ps).player, sdl_gamepad_get_slot(_ps), "player");
    gt_code(sdl_gamepad_set_microphone_light(_ps, 2), 0, "set_microphone_light");
    _e = sdl_gamepad_virtual_get_output(_ps).effect;
    gt_ok(string_copy(_e, 1, 4) == "0001" && string_copy(_e, 17, 2) == "02", $"microphone light: {_e}");
    gt_code(sdl_gamepad_set_microphone_light(_ps, 3), SdlGamepadError.InvalidArgument, "mode 3");
    gt_code(sdl_gamepad_set_player_lights(_pad, 1), SdlGamepadError.Unsupported, "an Xbox controller has no such lights");
    gt_code(sdl_gamepad_set_microphone_light(_pad, 1), SdlGamepadError.Unsupported, "nor that one");

    // seconds: 0.2 and then silence
    sdl_gamepad_rumble(_pad, 1, 1, 0.2);
    global.gt_state.shared.pad = _pad;
    global.gt_state.shared.start = current_time;
    return function()
    {
        var _s = global.gt_state.shared;
        sdl_gamepad_update();
        if (current_time - _s.start < 100) { gt_ok(sdl_gamepad_virtual_get_output(_s.pad).rumble_low == 1, "still rumbling"); return false; }
        if (current_time - _s.start < 400) return false;
        gt_same(sdl_gamepad_virtual_get_output(_s.pad).rumble_low, 0, "it ended by itself");
        return true;
    };
}

function gt_hex(_bytes)
{
    var _h = "0123456789abcdef", _s = "";
    for (var _i = 0; _i < array_length(_bytes); _i++) _s += string_char_at(_h, (_bytes[_i] div 16) + 1) + string_char_at(_h, (_bytes[_i] mod 16) + 1);
    return _s;
}

/// The eleven bytes for ten strengths, written without bit operators: the places in two bytes, three bits of strength each in four
function gt_zones(_mode, _strengths, _frequency)
{
    var _active = 0, _force = 0;
    for (var _i = 0; _i < 10; _i++) if (_strengths[_i] > 0)
    {
        _active += power(2, _i);
        _force += (_strengths[_i] - 1) * power(8, _i);
    }
    if (_active == 0) return [5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
    return [_mode, _active mod 256, _active div 256, _force mod 256, (_force div 256) mod 256, (_force div 65536) mod 256, _force div 16777216, 0, 0, _frequency, 0];
}

/// SDL holds Guide down for at least a quarter of a second, for systems that only send a flash of it
function gt_guide_wait() { var _t = current_time; while (current_time - _t < 270) {} }

/// Compares the packet that went out: for the left side, the right one or both
function gt_packet(_pad, _side, _bytes, _what)
{
    var _e = sdl_gamepad_virtual_get_output(_pad).effect, _none = string_repeat("0", 22), _want = gt_hex(_bytes);
    var _flags = _side == 2 ? "0c" : (_side == 1 ? "04" : "08");
    gt_same(_e, _flags + string_repeat("0", 18) + (_side == 0 ? _none : _want) + (_side == 1 ? _none : _want) + string_repeat("0", 30), _what);
}

function gt_triggers()
{
    var _pad = gt_pad(SdlGamepadType.PS5), _l = SdlGamepadSide.Left, _r = SdlGamepadSide.Right, _b = SdlGamepadSide.Both;
    gt_code(sdl_gamepad_trigger_off(_pad, _b), 0, "off");
    gt_packet(_pad, _b, [5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], "off");
    for (var _start = 0; _start < 10; _start++)
    {
        var _power = 1 + (_start mod 8), _s = array_create(10, 0);
        for (var _i = _start; _i < 10; _i++) _s[_i] = _power;
        gt_code(sdl_gamepad_trigger_feedback(_pad, _start mod 3, _start, _power), 0, "feedback");
        gt_packet(_pad, _start mod 3, gt_zones(0x21, _s, 0), $"feedback from {_start}");
        gt_code(sdl_gamepad_trigger_vibration(_pad, _r, _start, _power, 10 + _start * 20), 0, "vibration");
        gt_packet(_pad, _r, gt_zones(0x26, _s, 10 + _start * 20), $"vibration from {_start}");
    }
    gt_code(sdl_gamepad_trigger_slope(_pad, _l, 2, 8, 1, 7), 0, "slope");
    gt_packet(_pad, _l, gt_zones(0x21, [0, 0, 1, 2, 3, 4, 5, 6, 7, 7], 0), "slope");
    gt_code(sdl_gamepad_trigger_slope(_pad, _r, 0, 9, 8, 1), 0, "slope down");
    gt_packet(_pad, _r, gt_zones(0x21, [8, 7, 6, 6, 5, 4, 3, 3, 2, 1], 0), "slope down");
    gt_code(sdl_gamepad_trigger_weapon(_pad, _r, 2, 5, 8), 0, "weapon");
    gt_packet(_pad, _r, [0x25, 36, 0, 7, 0, 0, 0, 0, 0, 0, 0], "weapon");
    gt_code(sdl_gamepad_trigger_weapon(_pad, _l, 7, 8, 1), 0, "weapon, the last places");
    gt_packet(_pad, _l, [0x25, 128, 1, 0, 0, 0, 0, 0, 0, 0, 0], "weapon, the last places");
    var _many = [0, 8, 0, 7, 1, 0, 2, 3, 0, 8];
    gt_code(sdl_gamepad_trigger_positions(_pad, _b, _many), 0, "positions");
    gt_packet(_pad, _b, gt_zones(0x21, _many, 0), "positions");
    gt_code(sdl_gamepad_trigger_positions_vibration(_pad, _b, _many, 255), 0, "positions_vibration");
    gt_packet(_pad, _b, gt_zones(0x26, _many, 255), "positions_vibration");
    gt_code(sdl_gamepad_trigger_raw(_pad, _l, [0x21, 1, 2, 3, 4, 5, 6, 7, 8, 9, 255]), 0, "raw");
    gt_packet(_pad, _l, [0x21, 1, 2, 3, 4, 5, 6, 7, 8, 9, 255], "raw");
    gt_code(sdl_gamepad_trigger_feedback(_pad, _l, 3, 0), 0, "strength 0");
    gt_packet(_pad, _l, [5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], "strength 0 is off");
    gt_code(sdl_gamepad_trigger_weapon(_pad, _l, 3, 5, 0), 0, "weapon with strength 0");
    gt_packet(_pad, _l, [5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], "also off");

    var _n = sdl_gamepad_virtual_get_output(_pad).effects, _bad = SdlGamepadError.InvalidArgument;
    gt_code(sdl_gamepad_trigger_off(_pad, 3), _bad, "side 3");
    gt_code(sdl_gamepad_trigger_feedback(_pad, _l, 10, 1), _bad, "place 10");
    gt_code(sdl_gamepad_trigger_feedback(_pad, _l, 1, 9), _bad, "strength 9");
    gt_code(sdl_gamepad_trigger_slope(_pad, _l, 5, 5, 1, 2), _bad, "a slope of no length");
    gt_code(sdl_gamepad_trigger_weapon(_pad, _l, 1, 5, 2), _bad, "a weapon from 1");
    gt_code(sdl_gamepad_trigger_weapon(_pad, _l, 4, 9, 2), _bad, "a weapon to 9");
    gt_code(sdl_gamepad_trigger_vibration(_pad, _l, 1, 1, 0), _bad, "frequency 0");
    gt_code(sdl_gamepad_trigger_vibration(_pad, _l, 1, 1, 256), _bad, "frequency 256");
    gt_code(sdl_gamepad_trigger_positions(_pad, _l, [1, 2, 3]), _bad, "three strengths");
    gt_code(sdl_gamepad_trigger_raw(_pad, _l, array_create(12, 0)), _bad, "twelve bytes");
    gt_code(sdl_gamepad_trigger_raw(_pad, _l, [256]), _bad, "byte 256");
    gt_same(sdl_gamepad_virtual_get_output(_pad).effects, _n, "nothing was sent");
    gt_code(sdl_gamepad_trigger_off(gt_pad(SdlGamepadType.PS4), _b), SdlGamepadError.Unsupported, "a PS4 controller");
}

function gt_touch()
{
    var _pad = gt_pad(SdlGamepadType.PS5), _t;
    _t = sdl_gamepad_get_touch(_pad, 0, 0);
    gt_ok(_t != undefined && !_t.down, "no finger");
    sdl_gamepad_virtual_touch(_pad, 0, true, 0.25, 0.5);
    sdl_gamepad_update();
    _t = sdl_gamepad_get_touch(_pad, 0, 0);
    gt_ok(_t.down && _t.x == 0.25 && _t.y == 0.5 && _t.pressure == 1 && _t.dx == 0 && _t.dy == 0, $"one finger: {_t}");
    sdl_gamepad_virtual_touch(_pad, 0, true, 0.5, 0.25);
    sdl_gamepad_virtual_touch(_pad, 1, true, 1.5, 0.125);
    sdl_gamepad_update();
    _t = sdl_gamepad_get_touch(_pad, 0, 0);
    gt_ok(_t.down && _t.dx == 0.25 && _t.dy == -0.25, $"it moved: {_t}");
    _t = sdl_gamepad_get_touch(_pad, 0, 1);
    gt_ok(_t.down && _t.x == 1 && _t.y == 0.125 && _t.dx == 0, $"a second finger, at the edge: {_t}");
    sdl_gamepad_update();
    gt_same(sdl_gamepad_get_touch(_pad, 0, 0).dx, 0, "it rests");
    sdl_gamepad_virtual_touch(_pad, 0, false, 0.5, 0.25);
    sdl_gamepad_update();
    gt_ok(!sdl_gamepad_get_touch(_pad, 0, 0).down && sdl_gamepad_get_touch(_pad, 0, 1).down, "the first finger is gone");
    gt_ok(sdl_gamepad_get_touch(_pad, 1, 0) == undefined && sdl_gamepad_get_touch(_pad, 0, 2) == undefined && sdl_gamepad_get_touch(_pad, -1, 0) == undefined, "fingers that don't exist");
    var _x = gt_pad(SdlGamepadType.XboxOne);
    gt_ok(sdl_gamepad_get_touch(_x, 0, 0) == undefined, "no touchpad");
    gt_code(sdl_gamepad_virtual_touch(_x, 0, true, 0, 0), SdlGamepadError.InvalidArgument, "a virtual one without a touchpad");
}

// ------------------------------------------------------------------------------------------------ motion

/// `seconds` of turning at these speeds, with gravity (a vector of length 1 as the controller sees it), 250 readings per second
function gt_move(_pad, _seconds, _gx, _gy, _gz, _up = [0, 1, 0])
{
    var _n = round(_seconds * 250);
    for (var _i = 0; _i < _n; _i++) sdl_gamepad_virtual_motion(_pad, 0.004, _gx, _gy, _gz, _up[0] * GT_G, _up[1] * GT_G, _up[2] * GT_G);
    sdl_gamepad_update();
}

function gt_motion()
{
    var _pad = gt_pad(SdlGamepadType.PS5), _m;
    sdl_gamepad_set_auto_calibrate(_pad, false);
    gt_ok(sdl_gamepad_virtual_get_output(_pad).sensors, "the sensors are on by themselves");
    gt_move(_pad, 0.004, 0, 0, 0); // the first reading has no time before it
    gt_move(_pad, 0.2, 10, -20, 30);
    _m = sdl_gamepad_get_motion(_pad, SdlGamepadMotion.Main);
    gt_ok(abs(_m.gyro_x - 10) < 0.001 && abs(_m.gyro_y + 20) < 0.001 && abs(_m.gyro_z - 30) < 0.001, $"degrees per second: {_m.gyro_x} {_m.gyro_y} {_m.gyro_z}");
    gt_ok(abs(_m.accel_x) < 0.001 && abs(_m.accel_y - GT_G) < 0.001 && abs(_m.accel_z) < 0.001, $"metres per second squared: {_m.accel_y}");
    gt_same(_m.samples, 50, "readings");
    gt_ok(abs(_m.turned_x - 2) < 0.01 && abs(_m.turned_y + 4) < 0.01 && abs(_m.turned_z - 6) < 0.01, $"turned: {_m.turned_x} {_m.turned_y} {_m.turned_z}");
    sdl_gamepad_update();
    _m = sdl_gamepad_get_motion(_pad, SdlGamepadMotion.Main);
    gt_ok(_m.samples == 0 && _m.turned_x == 0 && abs(_m.gyro_x - 10) < 0.001, "nothing new in the next step");
    gt_code(sdl_gamepad_set_gyro_offset(_pad, 1, 2, 3), 0, "set_gyro_offset");
    gt_move(_pad, 0.1, 1, 2, 3);
    _m = sdl_gamepad_get_motion(_pad, SdlGamepadMotion.Main);
    gt_ok(abs(_m.gyro_x) + abs(_m.gyro_y) + abs(_m.gyro_z) < 0.001 && _m.calibrated, "the offset is taken off");
    gt_code(sdl_gamepad_set_gyro_offset(_pad, NaN, 0, 0), SdlGamepadError.InvalidArgument, "offset without a number");
    gt_ok(sdl_gamepad_get_motion(_pad, 3) == undefined && sdl_gamepad_get_motion(_pad, -1) == undefined && sdl_gamepad_get_motion(_pad, SdlGamepadMotion.LeftJoyCon) == undefined, "gyros it doesn't have");
    gt_code(sdl_gamepad_set_sensors(_pad, false), 0, "sensors off");
    gt_ok(!sdl_gamepad_virtual_get_output(_pad).sensors, "they are off");
    gt_move(_pad, 0.1, 50, 0, 0);
    gt_same(sdl_gamepad_get_motion(_pad, 0).samples, 0, "no readings");
    gt_code(sdl_gamepad_set_sensors(_pad, true), 0, "sensors on");
    var _x = gt_pad(SdlGamepadType.XboxOne);
    gt_ok(sdl_gamepad_get_motion(_x, 0) == undefined, "no gyro");
    gt_code(sdl_gamepad_set_sensors(_x, true), SdlGamepadError.Unsupported, "no sensors");
    gt_code(sdl_gamepad_motion_reset(_x), SdlGamepadError.Unsupported, "nothing to reset");
    gt_code(sdl_gamepad_virtual_motion(_x, 0.1, 0, 0, 0, 0, 0, 0), SdlGamepadError.InvalidArgument, "a virtual one without sensors");
    gt_code(sdl_gamepad_virtual_motion(_pad, 0, 0, 0, 0, 0, 0, 0), SdlGamepadError.InvalidArgument, "no time");
    // off from the start
    var _o = new SdlGamepadOptions();
    _o.sensors = false;
    gt_open(_o);
    var _p = gt_pad(SdlGamepadType.PS4);
    gt_ok(!sdl_gamepad_virtual_get_output(_p).sensors && !sdl_gamepad_virtual_get_output(_pad).sensors, "sensors: false");
    gt_open(new SdlGamepadOptions());
    gt_ok(sdl_gamepad_virtual_get_output(_p).sensors && sdl_gamepad_virtual_get_output(_pad).sensors, "and on again");
}

/// Turns a controller the way a real one would move: gravity turns along
function gt_turn(_pad, _axis, _degrees, _seconds, _up)
{
    var _n = round(_seconds * 250), _speed = _degrees / _seconds, _w = [0, 0, 0];
    _w[_axis] = _speed;
    for (var _i = 1; _i <= _n; _i++)
    {
        // up, seen from the controller, turns the other way
        var _a = -_speed * 0.004, _c = dcos(_a), _s = dsin(_a), _u = [_up[0], _up[1], _up[2]], _p = (_axis + 1) mod 3, _q = (_axis + 2) mod 3;
        _up[_p] = _u[_p] * _c - _u[_q] * _s;
        _up[_q] = _u[_p] * _s + _u[_q] * _c;
        sdl_gamepad_virtual_motion(_pad, 0.004, _w[0], _w[1], _w[2], _up[0] * GT_G, _up[1] * GT_G, _up[2] * GT_G);
    }
    sdl_gamepad_update();
    return _up;
}

function gt_angles(_pad, _pitch, _yaw, _roll, _what)
{
    var _m = sdl_gamepad_get_motion(_pad, 0);
    gt_ok(abs(_m.pitch - _pitch) < 0.5 && abs(angle_difference(_m.yaw, _yaw)) < 0.5 && abs(angle_difference(_m.roll, _roll)) < 0.5, $"{_what}: pitch {_m.pitch} yaw {_m.yaw} roll {_m.roll}, expected {_pitch} {_yaw} {_roll}");
    gt_near(_m.qw * _m.qw + _m.qx * _m.qx + _m.qy * _m.qy + _m.qz * _m.qz, 1, 0.0001, "quaternion of length 1");
    gt_near(_m.gravity_y, dcos(_pitch) * dcos(_roll), 0.01, _what + ": gravity_y");
}

function gt_orientation()
{
    var _pad = gt_pad(SdlGamepadType.PS4), _up;
    sdl_gamepad_set_auto_calibrate(_pad, false);
    gt_move(_pad, 0.02, 0, 0, 0);
    gt_angles(_pad, 0, 0, 0, "flat");
    _up = gt_turn(_pad, 1, 90, 0.5, [0, 1, 0]);
    gt_angles(_pad, 0, 90, 0, "turned left");
    _up = gt_turn(_pad, 0, 30, 0.5, _up);
    gt_angles(_pad, 30, 90, 0, "far edge up");
    _up = gt_turn(_pad, 0, -30, 0.5, _up);
    _up = gt_turn(_pad, 2, 45, 0.5, _up);
    gt_angles(_pad, 0, 90, 45, "leaning left");
    gt_code(sdl_gamepad_motion_reset(_pad), 0, "motion_reset");
    gt_angles(_pad, 0, 0, 45, "forward is here now");
    _up = gt_turn(_pad, 2, -45, 0.5, _up);
    _up = gt_turn(_pad, 1, -450, 1, _up);
    gt_angles(_pad, 0, -90, 0, "once around and a quarter to the right");
    // a gyro that says nothing: the accelerometer alone finds where up is
    var _tilt = [dsin(20), dcos(20), 0];
    gt_move(_pad, 6, 0, 0, 0, _tilt);
    gt_near(sdl_gamepad_get_motion(_pad, 0).roll, 20, 1, "leaning, from gravity");
}

function gt_calibration()
{
    var _s = global.gt_state.shared, _pad = gt_pad(SdlGamepadType.SwitchPro);
    _s.pad = _pad;
    _s.results = [];
    _s.add = function(_result) { array_push(global.gt_state.shared.results, _result); };
    // by itself, after a second on the table
    gt_move(_pad, 0.5, 0.7, -0.4, 0.2);
    gt_ok(!sdl_gamepad_get_motion(_pad, 0).still && !sdl_gamepad_get_motion(_pad, 0).calibrated, "not yet");
    gt_move(_pad, 1, 0.7, -0.4, 0.2);
    var _m = sdl_gamepad_get_motion(_pad, 0);
    gt_ok(_m.still && _m.calibrated && abs(_m.gyro_x) + abs(_m.gyro_y) + abs(_m.gyro_z) < 0.01, $"calibrated by itself: {_m.gyro_x} {_m.gyro_y} {_m.gyro_z}");
    gt_move(_pad, 0.1, 30, 0, 0);
    gt_ok(!sdl_gamepad_get_motion(_pad, 0).still, "it moves");
    // a slow steady turn isn't lying still
    gt_move(_pad, 2, 12, 0, 0);
    gt_ok(!sdl_gamepad_get_motion(_pad, 0).still, "12 degrees per second are a movement");

    gt_code(sdl_gamepad_set_auto_calibrate(_pad, false), 0, "set_auto_calibrate");
    gt_code(sdl_gamepad_calibrate(_pad, 0, _s.add), SdlGamepadError.InvalidArgument, "no seconds");
    gt_code(sdl_gamepad_calibrate(_pad, 0.5, _s.add), 0, "calibrate");
    gt_code(sdl_gamepad_calibrate(_pad, 0.5, _s.add), SdlGamepadError.Busy, "twice");
    for (var _i = 0; _i < 130; _i++) sdl_gamepad_virtual_motion(_pad, 0.004, 1.5 + (_i mod 2) * 0.2, -0.8, 0.25, 0, GT_G, 0);
    sdl_gamepad_update(); // result 1: ok
    gt_code(sdl_gamepad_calibrate(_pad, 0.5, _s.add), 0, "calibrate a moving one");
    gt_move(_pad, 0.2, 0, 0, 0);
    gt_move(_pad, 0.1, 40, 0, 0); // result 2: moving
    gt_code(sdl_gamepad_calibrate(_pad, 5, _s.add), 0, "calibrate and cancel");
    gt_code(sdl_gamepad_calibrate_cancel(_pad), 0, "cancel"); // result 3
    gt_code(sdl_gamepad_calibrate_cancel(_pad), SdlGamepadError.InvalidArgument, "nothing to cancel");
    gt_code(sdl_gamepad_calibrate(_pad, 5, _s.add), 0, "calibrate and unplug");
    gt_ok(abs(sdl_gamepad_get_motion(_pad, 0).gyro_x - 40 + 1.6) < 0.01, "the failed ones left the offset as it was");
    sdl_gamepad_virtual_destroy(_pad);
    sdl_gamepad_update(); // result 4
    _s.pad2 = gt_pad(SdlGamepadType.PS4);
    gt_code(sdl_gamepad_calibrate(_s.pad2, 0.1, _s.add), 0, "calibrate one that says nothing"); // result 5, after 2.2 seconds
    gt_code(sdl_gamepad_calibrate(gt_pad(SdlGamepadType.XboxOne), 1, _s.add), SdlGamepadError.Unsupported, "no gyro");
    return function()
    {
        sdl_gamepad_update();
        var _s = global.gt_state.shared, _r = _s.results;
        if (array_length(_r) < 5) return false;
        gt_ok(_r[0].success && _r[0].error == 0 && _r[0].pad == _s.pad && _r[0].samples >= 125, $"result: {_r[0]}");
        gt_ok(abs(_r[0].offset_x - 1.6) < 0.005 && abs(_r[0].offset_y + 0.8) < 0.001 && abs(_r[0].offset_z - 0.25) < 0.001 && abs(_r[0].noise - 0.1) < 0.005, $"offsets: {_r[0]}");
        gt_ok(!_r[1].success && _r[1].error == SdlGamepadError.Moving && _r[1].message != "", $"moving: {_r[1]}");
        gt_ok(!_r[2].success && _r[2].error == SdlGamepadError.Cancelled, $"cancelled: {_r[2]}");
        gt_ok(!_r[3].success && _r[3].error == SdlGamepadError.Disconnected, $"disconnected: {_r[3]}");
        gt_ok(!_r[4].success && _r[4].error == SdlGamepadError.Failed && _r[4].pad == _s.pad2, $"nothing: {_r[4]}");
        return true;
    };
}

/// Moves and expects this turn of the view
function gt_aim(_pad, _seconds, _g, _up, _x, _y, _what)
{
    gt_move(_pad, _seconds, _g[0], _g[1], _g[2], _up);
    var _a = sdl_gamepad_aim(_pad);
    return gt_ok(abs(_a.x - _x) < 0.02 && abs(_a.y - _y) < 0.02, $"{_what}: {_a.x} {_a.y}, expected {_x} {_y}");
}

function gt_aiming()
{
    var _pad, _flat = [0, 1, 0], _upright = [0, 0, -1], _s = new SdlGamepadAimSettings();
    _pad = gt_pad(SdlGamepadType.PS5);
    sdl_gamepad_set_auto_calibrate(_pad, false);
    gt_move(_pad, 0.02, 0, 0, 0);
    // the defaults: 3 degrees for one. Left is +y for the gyro, and x - for the view; the far edge up is look up
    gt_aim(_pad, 0.1, [0, -100, 0], _flat, 30 * 1, 0, "to the right");
    gt_aim(_pad, 0.1, [50, 0, 0], _flat, 0, -15, "up");
    gt_same(sdl_gamepad_aim(_pad).y, sdl_gamepad_aim(_pad).y, "asking twice gives the same");
    sdl_gamepad_update();
    var _a = sdl_gamepad_aim(_pad);
    gt_ok(_a.x == 0 && _a.y == 0, "nothing in a step without readings");

    var _pads = [gt_pad(SdlGamepadType.PS5), gt_pad(SdlGamepadType.PS4), gt_pad(SdlGamepadType.SwitchPro)];
    for (var _i = 0; _i < 3; _i++) sdl_gamepad_set_auto_calibrate(_pads[_i], false);
    _s.sensitivity = 2;
    _s.vertical = 0.5;
    _s.invert_y = true;
    _s.space = SdlGamepadAimSpace.Yaw;
    gt_code(sdl_gamepad_aim_set(_pads[0], _s), 0, "aim_set");
    gt_move(_pads[0], 0.02, 0, 0, 0);
    gt_aim(_pads[0], 0.1, [40, 30, 70], _flat, -6, 4, "Yaw: leaning doesn't count");
    _s.space = SdlGamepadAimSpace.Roll;
    _s.invert_x = true;
    sdl_gamepad_aim_set(_pads[0], _s);
    gt_aim(_pads[0], 0.1, [0, 30, 70], _flat, 14, 0, "Roll: turning doesn't count");
    // held upright like a phone in front of the face, its back to the player... up is along the controller's own -z
    _s = new SdlGamepadAimSettings();
    _s.sensitivity = 1;
    _s.space = SdlGamepadAimSpace.World;
    sdl_gamepad_aim_set(_pads[1], _s);
    gt_move(_pads[1], 0.02, 0, 0, 0, _upright);
    gt_aim(_pads[1], 0.02, [0, 0, -100], _upright, -2, 0, "World: held upright, leaning is turning");
    gt_aim(_pads[1], 0.02, [0, 100, 0], _upright, 0, 0, "World: and turning is nothing");
    _s.space = SdlGamepadAimSpace.Player;
    sdl_gamepad_aim_set(_pads[2], _s);
    gt_move(_pads[2], 0.02, 0, 0, 0, _upright);
    gt_aim(_pads[2], 0.02, [0, 0, -100], _upright, -2, 0, "Player: held upright");
    // halfway: the whole turn counts as soon as it is within 45 degrees of the upright
    sdl_gamepad_virtual_destroy(_pads[2]);
    _pads[2] = gt_pad(SdlGamepadType.SwitchPro);
    sdl_gamepad_set_auto_calibrate(_pads[2], false);
    sdl_gamepad_aim_set(_pads[2], _s);
    var _half = [0, dcos(40), -dsin(40)];
    gt_move(_pads[2], 0.02, 0, 0, 0, _half);
    gt_aim(_pads[2], 0.02, [0, 100, 0], _half, -2, 0, "Player: tilted by 40 degrees");

    // acceleration: 1 at 10 degrees per second, 3 at 110, 2 in the middle
    _s.space = SdlGamepadAimSpace.Yaw;
    _s.fast_sensitivity = 3;
    _s.slow_speed = 10;
    _s.fast_speed = 110;
    sdl_gamepad_aim_set(_pads[2], _s);
    gt_aim(_pads[2], 0.1, [0, -5, 0], _flat, 0.5, 0, "slow");
    gt_aim(_pads[2], 0.1, [0, -60, 0], _flat, 12, 0, "in the middle");
    gt_aim(_pads[2], 0.1, [0, -200, 0], _flat, 60, 0, "fast");
    // tightening: at half the speed, half the movement
    _s = new SdlGamepadAimSettings();
    _s.space = SdlGamepadAimSpace.Yaw;
    _s.sensitivity = 1;
    _s.tighten = 10;
    sdl_gamepad_aim_set(_pads[2], _s);
    gt_aim(_pads[2], 0.2, [0, -5, 0], _flat, 0.5, 0, "tightened");
    gt_aim(_pads[2], 0.2, [0, -20, 0], _flat, 4, 0, "fast enough");
    // smoothing: jitter around 5 goes away and nothing is lost
    _s.tighten = 0;
    _s.smooth = 40;
    _s.smooth_time = 0.1;
    sdl_gamepad_aim_set(_pads[2], _s);
    gt_move(_pads[2], 0.5, 0, 0, 0);
    var _sum = 0, _low = 1000, _high = -1000;
    for (var _i = 0; _i < 60; _i++)
    {
        for (var _j = 0; _j < 5; _j++) sdl_gamepad_virtual_motion(_pads[2], 0.004, 0, -5 + (_j mod 2 == 0 ? 4 : -4), 0, 0, GT_G, 0);
        sdl_gamepad_update();
        var _x = sdl_gamepad_aim(_pads[2]).x;
        _sum += _x;
        if (_i >= 10) { _low = min(_low, _x); _high = max(_high, _x); }
    }
    gt_ok(_high - _low < 0.02, $"smooth: {_low} to {_high}");
    gt_move(_pads[2], 0.2, 0, 0, 0);
    _sum += sdl_gamepad_aim(_pads[2]).x;
    gt_near(_sum, 60 * 0.004 * (5 * 5 - 4), 0.05, "all of the movement arrives");
    gt_aim(_pads[2], 0.1, [0, -200, 0], _flat, 20, 0, "fast movement isn't delayed");

    _s.sensitivity = -1;
    gt_code(sdl_gamepad_aim_set(_pads[0], _s), SdlGamepadError.InvalidArgument, "a sensitivity below 0");
    gt_code(sdl_gamepad_aim_set(_pads[0], undefined), 0, "the defaults again");
    gt_aim(_pads[0], 0.1, [0, -10, 0], _flat, 3, 0, "as at first");
    var _x = sdl_gamepad_aim(gt_pad(SdlGamepadType.XboxOne));
    gt_ok(_x.x == 0 && _x.y == 0, "no gyro, no aiming");
}

function gt_flick()
{
    var _s = global.gt_state.shared, _pad = gt_pad();
    _s.pad = _pad;
    sdl_gamepad_virtual_axis(_pad, SdlGamepadAxis.RightX, 1);
    sdl_gamepad_update();
    sdl_gamepad_flick_stick(_pad, 1, 0);
    // pushed up: no turn. Sweeping to the right: 90
    sdl_gamepad_virtual_axis(_pad, SdlGamepadAxis.RightX, 0);
    sdl_gamepad_update();
    sdl_gamepad_flick_stick(_pad, 1, 0);
    sdl_gamepad_update();
    sdl_gamepad_flick_stick(_pad, 1, 0);
    sdl_gamepad_virtual_axis(_pad, SdlGamepadAxis.RightY, -1);
    sdl_gamepad_update();
    gt_near(sdl_gamepad_flick_stick(_pad, 1, 0), 0, 0.01, "forward");
    sdl_gamepad_virtual_axis(_pad, SdlGamepadAxis.RightX, 1);
    sdl_gamepad_virtual_axis(_pad, SdlGamepadAxis.RightY, 0);
    sdl_gamepad_update();
    gt_near(sdl_gamepad_flick_stick(_pad, 1, 0), 90, 0.01, "swept to the right");
    gt_near(sdl_gamepad_flick_stick(_pad, 1, 0), 90, 0.01, "the same in the same step");
    sdl_gamepad_virtual_axis(_pad, SdlGamepadAxis.RightX, -0.1);
    sdl_gamepad_virtual_axis(_pad, SdlGamepadAxis.RightY, 1);
    sdl_gamepad_update();
    gt_near(sdl_gamepad_flick_stick(_pad, 1, 0), 90 + darctan2(0.1, 1), 0.1, "and on");
    sdl_gamepad_virtual_axis(_pad, SdlGamepadAxis.RightX, 0);
    sdl_gamepad_virtual_axis(_pad, SdlGamepadAxis.RightY, 0);
    sdl_gamepad_update();
    gt_same(sdl_gamepad_flick_stick(_pad, 1, 0), 0, "let go");
    sdl_gamepad_update();
    sdl_gamepad_flick_stick(_pad, 1, 0);
    sdl_gamepad_virtual_axis(_pad, SdlGamepadAxis.RightX, -1);
    sdl_gamepad_update();
    gt_near(sdl_gamepad_flick_stick(_pad, 1, 0), -90, 0.01, "to the left at once");
    // the left stick, behind, within 0.2 seconds
    sdl_gamepad_flick_stick(_pad, 0, 0.2);
    sdl_gamepad_virtual_axis(_pad, SdlGamepadAxis.LeftX, 0.001);
    sdl_gamepad_virtual_axis(_pad, SdlGamepadAxis.LeftY, 1);
    sdl_gamepad_update();
    _s.sum = sdl_gamepad_flick_stick(_pad, 0, 0.2);
    _s.steps = 0;
    gt_ok(_s.sum < 179, $"not all at once: {_s.sum}");
    return function()
    {
        var _s = global.gt_state.shared;
        sdl_gamepad_update();
        var _v = sdl_gamepad_flick_stick(_s.pad, 0, 0.2);
        _s.sum += _v;
        _s.steps++;
        if (_s.steps < 60) return false;
        gt_near(_s.sum, 180, 0.2, "half a turn");
        gt_same(_v, 0, "and no more");
        return true;
    };
}

function gt_joycons()
{
    var _pair = gt_pad(SdlGamepadType.JoyConPair), _l = gt_pad(SdlGamepadType.JoyConLeft);
    sdl_gamepad_set_auto_calibrate(_pair, false);
    gt_ok(sdl_gamepad_get_motion(_pair, SdlGamepadMotion.LeftJoyCon) != undefined && sdl_gamepad_get_motion(_pair, SdlGamepadMotion.RightJoyCon) != undefined && sdl_gamepad_get_motion(_pair, SdlGamepadMotion.Main) != undefined, "a pair has two gyros");
    gt_move(_pair, 0.1, 10, 20, 30);
    for (var _i = 0; _i < 3; _i++)
    {
        var _m = sdl_gamepad_get_motion(_pair, _i);
        gt_ok(abs(_m.gyro_y - 20) < 0.001 && _m.samples == 25, $"gyro {_i}: {_m.gyro_y}, {_m.samples} readings");
    }
    var _s = new SdlGamepadAimSettings();
    _s.source = SdlGamepadMotion.LeftJoyCon;
    _s.sensitivity = 1;
    _s.space = SdlGamepadAimSpace.Yaw;
    gt_code(sdl_gamepad_aim_set(_pair, _s), 0, "aiming with the left one");
    gt_aim(_pair, 0.1, [0, -20, 0], [0, 1, 0], 2, 0, "the left one");
    // upright, a single Joy-Con has other names
    gt_same(sdl_gamepad_button_label(_l, SdlGamepadButton.South), "Left", "sideways");
    var _o = new SdlGamepadOptions();
    _o.joycon_upright = true;
    gt_open(_o);
    gt_same(sdl_gamepad_type_label(SdlGamepadType.JoyConLeft, SdlGamepadButton.LeftShoulder) + sdl_gamepad_type_label(SdlGamepadType.JoyConLeft, SdlGamepadButton.LeftTrigger) + sdl_gamepad_type_label(SdlGamepadType.JoyConRight, SdlGamepadButton.East), "LZLA", "upright");
    gt_open(new SdlGamepadOptions());
    gt_same(sdl_gamepad_button_label(_l, SdlGamepadButton.South), "Left", "sideways again");
}

// ------------------------------------------------------------------------------------------------ mappings

function gt_mappings()
{
    var _pad = gt_pad(SdlGamepadType.Xbox360), _m = sdl_gamepad_get_mapping(_pad), _guid = sdl_gamepad_get_info(_pad).guid;
    gt_ok(string_pos(_guid + ",", _m) == 1 && string_pos(",a:", _m) > 0, $"the mapping: {_m}");
    gt_same(sdl_gamepad_export_mappings(), "", "nothing to save");
    gt_code(sdl_gamepad_set_mapping(_pad, "nonsense"), SdlGamepadError.InvalidArgument, "nonsense");
    gt_code(sdl_gamepad_set_mapping(_pad, _m + "\n" + _m), SdlGamepadError.InvalidArgument, "two lines");
    gt_same(sdl_gamepad_get_mapping(_pad), _m, "nothing changed");
    gt_code(sdl_gamepad_set_mapping(_pad, _guid + ",Swapped,a:b1,b:b0,start:b6,leftx:a1,lefty:a0~,"), 0, "set_mapping");
    sdl_gamepad_virtual_button(_pad, SdlGamepadButton.South, true); // the first raw button
    sdl_gamepad_virtual_axis(_pad, SdlGamepadAxis.LeftX, 1);
    sdl_gamepad_update();
    gt_ok(sdl_gamepad_button(_pad, SdlGamepadButton.East) && !sdl_gamepad_button(_pad, SdlGamepadButton.South), "A is B");
    gt_near(sdl_gamepad_axis_raw(_pad, SdlGamepadAxis.LeftY), -1, 0.001, "x is y, the other way around");
    var _saved = sdl_gamepad_export_mappings();
    gt_ok(string_pos(_guid, _saved) > 0 && string_count("\n", _saved) == 2, $"to save: {_saved}");
    gt_code(sdl_gamepad_set_mapping(_pad, ""), 0, "back to normal");
    gt_same(sdl_gamepad_export_mappings(), "", "nothing to save again");
    sdl_gamepad_update();
    gt_ok(sdl_gamepad_button(_pad, SdlGamepadButton.South) && !sdl_gamepad_button(_pad, SdlGamepadButton.East), "A is A, and B isn't stuck");
    gt_code(sdl_gamepad_set_mapping(_pad, ""), 0, "back to normal twice");
    // saved text given back: as at the next start of the game
    gt_ok(sdl_gamepad_add_mappings(_saved) >= 0, "add_mappings");
    sdl_gamepad_update();
    gt_ok(sdl_gamepad_button(_pad, SdlGamepadButton.East) && !sdl_gamepad_button(_pad, SdlGamepadButton.South), "the saved one counts");
    gt_same(sdl_gamepad_export_mappings(), _saved, "and is exported again");
    sdl_gamepad_set_mapping(_pad, "");
    gt_code(sdl_gamepad_add_mappings(""), SdlGamepadError.InvalidArgument, "no text");
    gt_code(sdl_gamepad_add_mappings("hello\nworld\n"), 0, "text without mappings");

    // names instead of places: Nintendo's A is on the right
    var _sw = gt_pad(SdlGamepadType.SwitchPro), _id = sdl_gamepad_get_info(_sw).guid;
    gt_code(sdl_gamepad_set_mapping(_sw, _id + ",By label,a:b0,b:b1,x:b2,y:b3,hint:SDL_GAMECONTROLLER_USE_BUTTON_LABELS:=1,"), 0, "a mapping by label");
    sdl_gamepad_virtual_button(_sw, SdlGamepadButton.South, true);
    sdl_gamepad_update();
    gt_ok(sdl_gamepad_button(_sw, SdlGamepadButton.East) && sdl_gamepad_button_label(_sw, SdlGamepadButton.East) == "A", "what says A is A");
    _saved = sdl_gamepad_export_mappings();
    sdl_gamepad_set_mapping(_sw, "");
    sdl_gamepad_add_mappings(_saved);
    sdl_gamepad_update();
    gt_ok(sdl_gamepad_button(_sw, SdlGamepadButton.East) && !sdl_gamepad_button(_sw, SdlGamepadButton.South), "saved and loaded, it isn't swapped twice");
    sdl_gamepad_set_mapping(_sw, "");
    gt_same(sdl_gamepad_export_mappings(), "", "clean");
}

function gt_remapping()
{
    var _types = [SdlGamepadType.XboxOne, SdlGamepadType.GameCube, SdlGamepadType.SwitchPro];
    for (var _t = 0; _t < 3; _t++)
    {
        var _pad = gt_pad(_types[_t]), _a = sdl_gamepad_get_binding(_pad, "a"), _x = sdl_gamepad_get_binding(_pad, "x"), _label = sdl_gamepad_button_label(_pad, SdlGamepadButton.East);
        gt_ok(_a != "" && _x != "" && _a != _x, $"bindings {_a} {_x}");
        gt_code(sdl_gamepad_bind(_pad, "x", _a), 0, "bind");
        gt_ok(sdl_gamepad_get_binding(_pad, "x") == _a && sdl_gamepad_get_binding(_pad, "a") == "", "x has it, a lost it");
        gt_code(sdl_gamepad_bind(_pad, "a", _x), 0, "bind the other");
        sdl_gamepad_virtual_button(_pad, SdlGamepadButton.South, true);
        sdl_gamepad_update();
        gt_ok(sdl_gamepad_button(_pad, SdlGamepadButton.West) && !sdl_gamepad_button(_pad, SdlGamepadButton.South), "south is west");
        gt_same(sdl_gamepad_button_label(_pad, SdlGamepadButton.East), _label, "the names stay");
        var _saved = sdl_gamepad_export_mappings();
        sdl_gamepad_set_mapping(_pad, "");
        gt_same(sdl_gamepad_get_binding(_pad, "a"), _a, "normal");
        sdl_gamepad_add_mappings(_saved);
        gt_ok(sdl_gamepad_get_binding(_pad, "x") == _a && sdl_gamepad_get_binding(_pad, "a") == _x, "saved and loaded");
        sdl_gamepad_set_mapping(_pad, "");
        sdl_gamepad_update();
        gt_same(sdl_gamepad_button_label(_pad, SdlGamepadButton.East), _label, "the names stay, again");
    }
    var _p = gt_pad(SdlGamepadType.PS4);
    // one half of a stick's axis on another thing: the other half stays
    var _lx = sdl_gamepad_get_binding(_p, "leftx"), _b = sdl_gamepad_get_binding(_p, "b");
    gt_code(sdl_gamepad_bind(_p, "-leftx", _b), 0, "a button as half a stick");
    gt_ok(sdl_gamepad_get_binding(_p, "+leftx") == "+" + _lx && sdl_gamepad_get_binding(_p, "leftx") == "" && sdl_gamepad_get_binding(_p, "b") == "", $"halves: {sdl_gamepad_get_mapping(_p)}");
    sdl_gamepad_virtual_button(_p, SdlGamepadButton.East, true);
    sdl_gamepad_update();
    gt_near(sdl_gamepad_axis_raw(_p, SdlGamepadAxis.LeftX), -1, 0.001, "the button pushes the stick to the left");
    gt_code(sdl_gamepad_bind(_p, "leftx", _lx), 0, "the whole axis again");
    gt_ok(sdl_gamepad_get_binding(_p, "-leftx") == "" && sdl_gamepad_get_binding(_p, "+leftx") == "", "no halves left");
    gt_code(sdl_gamepad_bind(_p, "y", ""), 0, "nothing on y");
    gt_same(sdl_gamepad_get_binding(_p, "y"), "", "y has nothing");
    gt_code(sdl_gamepad_bind(_p, "z", "b1"), SdlGamepadError.InvalidArgument, "no such target");
    gt_code(sdl_gamepad_bind(_p, "", "b1"), SdlGamepadError.InvalidArgument, "an empty target");
    gt_code(sdl_gamepad_bind(_p, "+a", "b1"), SdlGamepadError.InvalidArgument, "half a button");
    var _wrong = ["b", "q1", "h0", "h0.3", "a", "a1x", "1", "b1,a:b2", "h.1", "+b1", "b99999"];
    for (var _i = 0; _i < array_length(_wrong); _i++) gt_code(sdl_gamepad_bind(_p, "a", _wrong[_i]), SdlGamepadError.InvalidArgument, "source " + _wrong[_i]);
    sdl_gamepad_set_mapping(_p, "");
}

function gt_unmapped()
{
    var _s = global.gt_state.shared;
    global.gt_state.events = [];
    _s.pad = gt_pad(SdlGamepadType.Standard, "Old joystick", true);
    var _pad = _s.pad, _i = sdl_gamepad_get_info(_pad);
    gt_ok(_i != undefined && !_i.mapped && _i.name == "Old joystick" && _i.type == 0 && _i.buttons == 0, $"not mapped: {_i}");
    gt_ok(sdl_gamepad_raw_axis_count(_pad) == 8 && sdl_gamepad_raw_button_count(_pad) == 32 && sdl_gamepad_raw_hat_count(_pad) == 1, "8 axes, 32 buttons, 1 hat");
    gt_same(sdl_gamepad_get_mapping(_pad), "", "no mapping");
    gt_code(sdl_gamepad_virtual_raw(_pad, 0, 5, -0.5), 0, "an axis");
    gt_code(sdl_gamepad_virtual_raw(_pad, 1, 31, 1), 0, "a button");
    gt_code(sdl_gamepad_virtual_raw(_pad, 2, 0, 9), 0, "the hat");
    sdl_gamepad_update();
    gt_near(sdl_gamepad_raw_axis(_pad, 5), -0.5, 0.001, "raw_axis");
    gt_ok(sdl_gamepad_raw_button(_pad, 31) && !sdl_gamepad_raw_button(_pad, 30) && !sdl_gamepad_raw_button(_pad, 99) && !sdl_gamepad_raw_button(_pad, -1), "raw_button");
    gt_same(sdl_gamepad_raw_hat(_pad, 0), 9, "raw_hat");
    gt_ok(sdl_gamepad_raw_axis(_pad, 9) == 0 && sdl_gamepad_raw_hat(_pad, 1) == 0, "beyond the end");
    gt_same(sdl_gamepad_find_pressed(-1, false), _pad, "any button");
    gt_code(sdl_gamepad_virtual_raw(_pad, 1, 32, 1), SdlGamepadError.InvalidArgument, "button 32");
    gt_code(sdl_gamepad_virtual_raw(_pad, 3, 0, 1), SdlGamepadError.InvalidArgument, "kind 3");
    var _state = sdl_gamepad_get_state(_pad);
    gt_ok(_state.buttons == 0 && _state.left_x == 0, "without a mapping there are no buttons");
    // it gets one
    gt_code(sdl_gamepad_bind(_pad, "a", "b31"), 0, "bind a");
    gt_code(sdl_gamepad_bind(_pad, "leftx", "a5"), 0, "bind leftx");
    gt_code(sdl_gamepad_bind(_pad, "dpup", "h0.1"), 0, "bind dpup");
    _i = sdl_gamepad_get_info(_pad);
    gt_ok(_i.mapped && _i.buttons == (1 | (1 << SdlGamepadButton.DpadUp)) && _i.axes == 1, $"mapped: {_i}");
    sdl_gamepad_update();
    sdl_gamepad_update();
    _state = sdl_gamepad_get_state(_pad);
    gt_ok(_state.buttons == _i.buttons, $"both are down: {_state}");
    gt_near(sdl_gamepad_axis_raw(_pad, SdlGamepadAxis.LeftX), -0.5, 0.001, "the stick");
    sdl_gamepad_virtual_raw(_pad, 1, 31, 0);
    sdl_gamepad_update();
    gt_ok(sdl_gamepad_button_released(_pad, SdlGamepadButton.South), "released");
    return function()
    {
        var _s = global.gt_state.shared;
        if (gt_heard(SdlGamepadEventType.Remapped, _s.pad) == 0) return false;
        gt_ok(_s.event.name != "", "the game hears about the new mapping");
        // the same joystick, plugged in again, is known
        sdl_gamepad_virtual_destroy(_s.pad);
        sdl_gamepad_update();
        var _pad = gt_pad(SdlGamepadType.Standard, "Old joystick", true);
        gt_ok(sdl_gamepad_get_info(_pad).mapped && sdl_gamepad_get_binding(_pad, "a") == "b31", "it is known now");
        gt_code(sdl_gamepad_set_mapping(_pad, ""), 0, "and forgotten");
        gt_same(sdl_gamepad_get_binding(_pad, "a"), "", "no binding");
        return true;
    };
}

function gt_capture()
{
    var _s = global.gt_state.shared;
    _s.results = [];
    _s.add = function(_result) { array_push(global.gt_state.shared.results, _result); };
    _s.pad = gt_pad(SdlGamepadType.Standard, "Capture", true);
    var _pad = _s.pad;
    sdl_gamepad_virtual_raw(_pad, 1, 3, 1);  // held before it begins
    sdl_gamepad_virtual_raw(_pad, 0, 6, -1); // an axis that rests at one end, like a trigger
    sdl_gamepad_update();
    gt_code(sdl_gamepad_capture(_pad, 0, _s.add), 0, "capture");
    gt_code(sdl_gamepad_capture(_pad, 0, _s.add), SdlGamepadError.Busy, "twice");
    sdl_gamepad_update();
    sdl_gamepad_virtual_raw(_pad, 1, 3, 0);
    sdl_gamepad_update();
    sdl_gamepad_virtual_raw(_pad, 1, 3, 1);
    sdl_gamepad_update(); // 0: b3
    sdl_gamepad_capture(_pad, 0, _s.add);
    sdl_gamepad_virtual_raw(_pad, 2, 0, 3); // two directions at once
    sdl_gamepad_update();
    sdl_gamepad_virtual_raw(_pad, 2, 0, 0);
    sdl_gamepad_update();
    sdl_gamepad_virtual_raw(_pad, 2, 0, 4);
    sdl_gamepad_update(); // 1: h0.4
    sdl_gamepad_capture(_pad, 0, _s.add);
    sdl_gamepad_virtual_raw(_pad, 0, 2, 0.3); // too little
    sdl_gamepad_update();
    sdl_gamepad_virtual_raw(_pad, 0, 2, 0.9);
    sdl_gamepad_update(); // 2: +a2, a2
    sdl_gamepad_capture(_pad, 0, _s.add);
    sdl_gamepad_virtual_raw(_pad, 0, 2, 0); // only comes back
    sdl_gamepad_update();
    sdl_gamepad_virtual_raw(_pad, 0, 1, -1);
    sdl_gamepad_update(); // 3: -a1, a1~
    sdl_gamepad_capture(_pad, 0, _s.add);
    sdl_gamepad_virtual_raw(_pad, 0, 6, 1);
    sdl_gamepad_update(); // 4: a6, the whole axis
    sdl_gamepad_capture(_pad, 0, _s.add);
    gt_code(sdl_gamepad_capture_cancel(_pad), 0, "cancel"); // 5
    gt_code(sdl_gamepad_capture_cancel(_pad), SdlGamepadError.InvalidArgument, "nothing to cancel");
    gt_code(sdl_gamepad_capture(_pad, -1, _s.add), SdlGamepadError.InvalidArgument, "seconds below 0");
    var _other = gt_pad(SdlGamepadType.PS5);
    sdl_gamepad_capture(_other, 0, _s.add);
    sdl_gamepad_virtual_destroy(_other);
    sdl_gamepad_update(); // 6: gone
    sdl_gamepad_capture(_pad, 0.2, _s.add); // 7: nobody presses
    return function()
    {
        sdl_gamepad_update();
        var _s = global.gt_state.shared, _r = _s.results;
        if (array_length(_r) < 8) return false;
        var _want = ["b3", "h0.4", "+a2", "-a1", "a6"], _axes = ["", "", "a2", "a1~", "a6"];
        for (var _i = 0; _i < 5; _i++) gt_ok(_r[_i].success && _r[_i].error == 0 && _r[_i].source == _want[_i] && _r[_i].axis == _axes[_i] && _r[_i].pad == _s.pad, $"{_want[_i]}: {_r[_i]}");
        var _errors = [SdlGamepadError.Cancelled, SdlGamepadError.Disconnected, SdlGamepadError.TimedOut];
        for (var _i = 0; _i < 3; _i++) gt_ok(!_r[_i + 5].success && _r[_i + 5].error == _errors[_i] && _r[_i + 5].message != "" && _r[_i + 5].source == "", $"error {_errors[_i]}: {_r[_i + 5]}");
        // what was captured can be bound as it is
        for (var _i = 0; _i < 5; _i++) gt_code(sdl_gamepad_bind(_s.pad, _i < 2 ? sdl_gamepad_button_target(_i) : sdl_gamepad_axis_target(_i), _i < 2 ? _r[_i].source : _r[_i].axis), 0, "bind " + _r[_i].source);
        sdl_gamepad_update();
        sdl_gamepad_update();
        gt_ok(sdl_gamepad_button(_s.pad, SdlGamepadButton.South) && sdl_gamepad_button(_s.pad, SdlGamepadButton.East), "both buttons are down");
        gt_near(sdl_gamepad_axis_raw(_s.pad, SdlGamepadAxis.RightY), 1, 0.001, "the axis the way it was moved");
        // a trigger counts as let go when it gets its mapping, until it moves
        sdl_gamepad_virtual_raw(_s.pad, 0, 6, 0.9);
        sdl_gamepad_update();
        gt_near(sdl_gamepad_axis_raw(_s.pad, SdlGamepadAxis.LeftTrigger), 0.95, 0.001, "the trigger");
        sdl_gamepad_virtual_raw(_s.pad, 0, 6, -1);
        sdl_gamepad_update();
        gt_near(sdl_gamepad_axis_raw(_s.pad, SdlGamepadAxis.LeftTrigger), 0, 0.001, "let go");
        sdl_gamepad_set_mapping(_s.pad, "");
        return true;
    };
}

function gt_force()
{
    var _pad = gt_pad(), _no = SdlGamepadError.Unsupported;
    gt_ok(!sdl_gamepad_force_can(_pad, SdlGamepadForce.Constant), "a gamepad has no force feedback");
    gt_code(sdl_gamepad_force_create(_pad, SdlGamepadForce.Sine, undefined), _no, "create");
    gt_code(sdl_gamepad_force_create(_pad, SdlGamepadForce.Spring, new SdlGamepadForceSettings()), _no, "create with settings");
    gt_code(sdl_gamepad_force_update(_pad, 0, undefined), _no, "update");
    gt_code(sdl_gamepad_force_run(_pad, 0, 1), _no, "run");
    gt_code(sdl_gamepad_force_stop(_pad, 0), _no, "stop");
    gt_code(sdl_gamepad_force_destroy(_pad, 0), _no, "destroy");
    gt_code(sdl_gamepad_force_set_gain(_pad, 1), _no, "set_gain");
    gt_code(sdl_gamepad_force_set_center(_pad, 1), _no, "set_center");
    // a real one: tools/linux/virtual_pads.py makes a wheel
    for (var _i = 0; _i < sdl_gamepad_count(); _i++)
    {
        var _w = sdl_gamepad_at(_i);
        if (!sdl_gamepad_can(_w, SdlGamepadCapability.ForceFeedback)) continue;
        gt_log("force feedback on " + sdl_gamepad_get_name(_w));
        var _f = new SdlGamepadForceSettings();
        _f.strength = 0.5;
        _f.direction = 90;
        _f.length = 0.5;
        for (var _k = 0; _k < 10; _k++)
        {
            if (!sdl_gamepad_force_can(_w, _k)) { gt_code(sdl_gamepad_force_create(_w, _k, _f), _no, $"force {_k} isn't there"); continue; }
            var _e = sdl_gamepad_force_create(_w, _k, _f);
            if (!gt_ok(_e >= 0, $"force {_k}: {_e}")) continue;
            gt_code(sdl_gamepad_force_run(_w, _e, 1), 0, $"run {_k}");
            _f.strength = -_f.strength;
            gt_code(sdl_gamepad_force_update(_w, _e, _f), 0, $"update {_k}");
            gt_code(sdl_gamepad_force_stop(_w, _e), 0, $"stop {_k}");
            gt_code(sdl_gamepad_force_destroy(_w, _e), 0, $"destroy {_k}");
            gt_code(sdl_gamepad_force_run(_w, _e, 1), SdlGamepadError.InvalidArgument, "it is gone");
        }
        gt_ok(sdl_gamepad_force_set_gain(_w, 0.5) == 0 && sdl_gamepad_force_set_gain(_w, 1) == 0, "gain");
        gt_ok(sdl_gamepad_force_set_center(_w, 0.5) == 0 && sdl_gamepad_force_set_center(_w, 0) == 0, "center");
        gt_code(sdl_gamepad_force_set_gain(_w, 2), SdlGamepadError.InvalidArgument, "gain 2");
    }
}

// ------------------------------------------------------------------------------------------------ the rest

function gt_gone()
{
    var _p = gt_pad(SdlGamepadType.PS5), _bad = SdlGamepadError.InvalidPad;
    sdl_gamepad_virtual_destroy(_p);
    sdl_gamepad_update();
    var _pads = [_p, 0, -1, 123456789];
    for (var _i = 0; _i < 4; _i++)
    {
        var _g = _pads[_i];
        gt_ok(!sdl_gamepad_is_connected(_g) && sdl_gamepad_get_info(_g) == undefined && sdl_gamepad_get_state(_g) == undefined && sdl_gamepad_get_motion(_g, 0) == undefined && sdl_gamepad_get_touch(_g, 0, 0) == undefined && sdl_gamepad_aim(_g) == undefined, "structs");
        gt_ok(sdl_gamepad_get_name(_g) == "" && sdl_gamepad_button_label(_g, 0) == "" && sdl_gamepad_button_glyph(_g, 0) == "" && sdl_gamepad_axis_label(_g, 0) == "" && sdl_gamepad_axis_glyph(_g, 0) == "" && sdl_gamepad_get_mapping(_g) == "" && sdl_gamepad_get_binding(_g, "a") == "", "texts");
        gt_ok(!sdl_gamepad_button(_g, 0) && !sdl_gamepad_button_pressed(_g, 0) && !sdl_gamepad_button_released(_g, 0) && sdl_gamepad_button_time(_g, 0) == 0 && sdl_gamepad_axis(_g, 0) == 0 && sdl_gamepad_axis_raw(_g, 0) == 0 && sdl_gamepad_flick_stick(_g, 0, 1) == 0, "input");
        gt_ok(sdl_gamepad_get_type(_g) == 0 && sdl_gamepad_get_battery(_g) == -1 && sdl_gamepad_get_power(_g) == 0 && sdl_gamepad_get_slot(_g) == -1 && !sdl_gamepad_can(_g, 1) && sdl_gamepad_get_confirm_button(_g) == 0, "numbers");
        gt_ok(sdl_gamepad_raw_axis_count(_g) == 0 && sdl_gamepad_raw_button_count(_g) == 0 && sdl_gamepad_raw_hat_count(_g) == 0 && sdl_gamepad_raw_axis(_g, 0) == 0 && !sdl_gamepad_raw_button(_g, 0) && sdl_gamepad_raw_hat(_g, 0) == 0, "raw");
        gt_code(sdl_gamepad_set_slot(_g, 0), _bad, "set_slot");
        gt_code(sdl_gamepad_set_deadzone(_g, 0.1, 0.9, 0), _bad, "set_deadzone");
        gt_code(sdl_gamepad_set_trigger_point(_g, 0.5), _bad, "set_trigger_point");
        gt_code(sdl_gamepad_rumble(_g, 1, 1, 1), _bad, "rumble");
        gt_code(sdl_gamepad_rumble_triggers(_g, 1, 1, 1), _bad, "rumble_triggers");
        gt_code(sdl_gamepad_rumble_stop(_g), _bad, "rumble_stop");
        gt_code(sdl_gamepad_set_light(_g, 0), _bad, "set_light");
        gt_code(sdl_gamepad_set_player_lights(_g, 0), _bad, "set_player_lights");
        gt_code(sdl_gamepad_set_microphone_light(_g, 0), _bad, "set_microphone_light");
        gt_code(sdl_gamepad_trigger_off(_g, 0), _bad, "trigger_off");
        gt_code(sdl_gamepad_trigger_feedback(_g, 0, 1, 1), _bad, "trigger_feedback");
        gt_code(sdl_gamepad_trigger_slope(_g, 0, 1, 2, 1, 2), _bad, "trigger_slope");
        gt_code(sdl_gamepad_trigger_weapon(_g, 0, 2, 4, 1), _bad, "trigger_weapon");
        gt_code(sdl_gamepad_trigger_vibration(_g, 0, 1, 1, 10), _bad, "trigger_vibration");
        gt_code(sdl_gamepad_trigger_positions(_g, 0, array_create(10, 1)), _bad, "trigger_positions");
        gt_code(sdl_gamepad_trigger_positions_vibration(_g, 0, array_create(10, 1), 9), _bad, "trigger_positions_vibration");
        gt_code(sdl_gamepad_trigger_raw(_g, 0, [5]), _bad, "trigger_raw");
        gt_code(sdl_gamepad_set_sensors(_g, true), _bad, "set_sensors");
        gt_code(sdl_gamepad_motion_reset(_g), _bad, "motion_reset");
        gt_code(sdl_gamepad_calibrate(_g, 1, function(_r) {}), _bad, "calibrate");
        gt_code(sdl_gamepad_calibrate_cancel(_g), _bad, "calibrate_cancel");
        gt_code(sdl_gamepad_set_auto_calibrate(_g, true), _bad, "set_auto_calibrate");
        gt_code(sdl_gamepad_set_gyro_offset(_g, 0, 0, 0), _bad, "set_gyro_offset");
        gt_code(sdl_gamepad_aim_set(_g, undefined), _bad, "aim_set");
        gt_code(sdl_gamepad_set_mapping(_g, ""), _bad, "set_mapping");
        gt_code(sdl_gamepad_bind(_g, "a", "b1"), _bad, "bind");
        gt_code(sdl_gamepad_capture(_g, 1, function(_r) {}), _bad, "capture");
        gt_code(sdl_gamepad_capture_cancel(_g), _bad, "capture_cancel");
        gt_ok(!sdl_gamepad_force_can(_g, 0), "force_can");
        gt_code(sdl_gamepad_force_create(_g, 0, undefined), _bad, "force_create");
        gt_code(sdl_gamepad_force_run(_g, 0, 1), _bad, "force_run");
        gt_code(sdl_gamepad_virtual_destroy(_g), _bad, "virtual_destroy");
        gt_code(sdl_gamepad_virtual_button(_g, 0, true), _bad, "virtual_button");
        gt_code(sdl_gamepad_virtual_axis(_g, 0, 1), _bad, "virtual_axis");
        gt_code(sdl_gamepad_virtual_touch(_g, 0, true, 0, 0), _bad, "virtual_touch");
        gt_code(sdl_gamepad_virtual_motion(_g, 1, 0, 0, 0, 0, 0, 0), _bad, "virtual_motion");
        gt_code(sdl_gamepad_virtual_raw(_g, 0, 0, 0), _bad, "virtual_raw");
        gt_ok(sdl_gamepad_virtual_get_output(_g) == undefined, "virtual_get_output");
    }
}

/// Four controllers, random buttons: every step is compared with a list kept in GML
function gt_random_input()
{
    var _pads = [gt_pad(SdlGamepadType.XboxOne), gt_pad(SdlGamepadType.PS5), gt_pad(SdlGamepadType.JoyConPair), gt_pad(SdlGamepadType.GameCube)], _down = [0, 0, 0, 0], _wrong = 0;
    global.gt_state.seed = 77;
    for (var _step = 0; _step < 400; _step++)
    {
        var _before = [_down[0], _down[1], _down[2], _down[3]];
        for (var _i = 0; _i < 6; _i++)
        {
            var _p = gt_random(4), _b = gt_random(28);
            if (_b == SdlGamepadButton.Guide) continue; // see gt_guide_wait
            if (sdl_gamepad_virtual_button(_pads[_p], _b, ((_down[_p] >> _b) & 1) == 0) == 0) _down[_p] = _down[_p] ^ (1 << _b);
        }
        sdl_gamepad_update();
        for (var _p = 0; _p < 4; _p++)
        {
            var _s = sdl_gamepad_get_state(_pads[_p]);
            if (_s.buttons != _down[_p] || _s.pressed != (_down[_p] & ~_before[_p]) || _s.released != (_before[_p] & ~_down[_p])) _wrong++;
        }
    }
    gt_same(_wrong, 0, "steps that differ, of 1600");
}

function gt_tools()
{
    gt_same(sdl_gamepad_load_mappings("no such file.txt"), SdlGamepadError.InvalidArgument, "a file that isn't there");
    var _pad = gt_pad(SdlGamepadType.Xbox360), _normal = sdl_gamepad_get_binding(_pad, "a");
    sdl_gamepad_bind(_pad, "a", "b9");
    var _text = sdl_gamepad_export_mappings(), _b = buffer_create(string_byte_length(_text), buffer_fixed, 1);
    buffer_write(_b, buffer_text, _text);
    buffer_save(_b, "gmsdlgamepad_autotest_mappings.txt");
    buffer_delete(_b);
    sdl_gamepad_set_mapping(_pad, "");
    gt_same(sdl_gamepad_get_binding(_pad, "a"), _normal, "normal");
    gt_ok(sdl_gamepad_load_mappings("gmsdlgamepad_autotest_mappings.txt") >= 0, "load_mappings");
    gt_same(sdl_gamepad_get_binding(_pad, "a"), "b9", "from the file");
    sdl_gamepad_set_mapping(_pad, "");
    gt_same(demo_find_gm_device(_pad), -1, "GameMaker doesn't see virtual ones");
    gt_same(demo_find_gm_device(0), -1, "no pad");
    if (file_exists("gamecontrollerdb.txt"))
    {
        var _time = get_timer(), _n = sdl_gamepad_load_mappings("gamecontrollerdb.txt");
        gt_ok(_n >= 0, "SDL_GameControllerDB");
        gt_log($"gamecontrollerdb.txt: {_n} new mappings for this platform, {(get_timer() - _time) div 1000} ms");
    }
}

/// tools/linux/virtual_pads.py is a DualSense for the system: here SDL's own driver does the talking, and what the controller
/// was told comes back through its sticks, triggers and touchpad
function gt_dualsense()
{
    var _s = global.gt_state.shared;
    _s.pad = 0;
    for (var _i = 0; _i < sdl_gamepad_count(); _i++) if (sdl_gamepad_get_info(sdl_gamepad_at(_i)).product == 0x0ce6) _s.pad = sdl_gamepad_at(_i);
    if (!gt_ok(_s.pad > 0, "it is there")) return undefined;
    var _pad = _s.pad, _info = sdl_gamepad_get_info(_pad);
    gt_log($"{_info.name}, connection {_info.connection}, serial {_info.serial}, firmware {_info.firmware}, gyro {_info.gyro_rate} Hz, path {_info.path}, guid {_info.guid}");
    gt_ok(_info.type == SdlGamepadType.PS5 && _info.mapped && !_info.virtual_pad && _info.firmware == 0x0630, "info");
    gt_same(_info.serial, "aa-bb-cc-dd-ee-f1", "serial");
    var _can = [SdlGamepadCapability.Rumble, SdlGamepadCapability.ColorLight, SdlGamepadCapability.PlayerLight, SdlGamepadCapability.Gyro, SdlGamepadCapability.Accelerometer, SdlGamepadCapability.Touchpad, SdlGamepadCapability.TriggerEffects];
    for (var _i = 0; _i < array_length(_can); _i++) gt_ok(sdl_gamepad_can(_pad, _can[_i]), $"capability {_can[_i]}");
    gt_code(sdl_gamepad_set_light(_pad, make_color_rgb(200, 100, 50)), 0, "light");
    gt_code(sdl_gamepad_set_player_lights(_pad, 21), 0, "player lights");
    gt_code(sdl_gamepad_set_microphone_light(_pad, 1), 0, "microphone light");
    gt_code(sdl_gamepad_trigger_feedback(_pad, SdlGamepadSide.Right, 2, 5), 0, "R2");
    gt_code(sdl_gamepad_trigger_weapon(_pad, SdlGamepadSide.Left, 2, 4, 6), 0, "L2");
    gt_code(sdl_gamepad_rumble(_pad, 0.75, 1, 20), 0, "rumble");
    _s.turned = 0;
    _s.at = current_time;
    return function()
    {
        var _s = global.gt_state.shared, _pad = _s.pad;
        sdl_gamepad_update();
        var _m = sdl_gamepad_get_motion(_pad, SdlGamepadMotion.Main);
        _s.turned += _m.turned_y;
        if (current_time - _s.at < 2000) return false;
        var _seconds = (current_time - _s.at) / 1000;
        gt_near(sdl_gamepad_axis_raw(_pad, SdlGamepadAxis.LeftX), (0x21 * 257 - 32768) / 32767, 0.01, "R2's effect arrived");
        gt_near(sdl_gamepad_axis_raw(_pad, SdlGamepadAxis.LeftY), (0x25 * 257 - 32768) / 32767, 0.01, "L2's effect arrived");
        gt_near(sdl_gamepad_axis_raw(_pad, SdlGamepadAxis.RightX), (200 * 257 - 32768) / 32767, 0.01, "red");
        gt_near(sdl_gamepad_axis_raw(_pad, SdlGamepadAxis.RightY), (100 * 257 - 32768) / 32767, 0.01, "green");
        var _touch = sdl_gamepad_get_touch(_pad, 0, 0);
        gt_ok(_touch.down, "a finger");
        gt_near(_touch.x, 350 / 1920, 0.002, "blue, as a place on the touchpad");
        gt_near(_touch.y, 21 * 20 / 1070, 0.002, "player lights, as a place on the touchpad");
        gt_near(sdl_gamepad_axis_raw(_pad, SdlGamepadAxis.LeftTrigger), 0.75, 0.01, "low motor");
        gt_near(sdl_gamepad_axis_raw(_pad, SdlGamepadAxis.RightTrigger), 1, 0.01, "high motor");
        gt_ok(sdl_gamepad_button(_pad, SdlGamepadButton.South) && sdl_gamepad_button(_pad, SdlGamepadButton.RightShoulder) && sdl_gamepad_button(_pad, SdlGamepadButton.Misc1), "buttons");
        gt_ok(!sdl_gamepad_button(_pad, SdlGamepadButton.East) && !sdl_gamepad_button(_pad, SdlGamepadButton.DpadUp), "no other buttons");
        gt_same(sdl_gamepad_get_battery(_pad), 85, "battery");
        var _m = sdl_gamepad_get_motion(_pad, SdlGamepadMotion.Main);
        gt_near(_m.gyro_y, 10, 0.05, "degrees per second");
        gt_near(_m.accel_y, GT_G, 0.05, "gravity");
        gt_near(_s.turned, 10 * _seconds, 1.5, $"turned in {_seconds} s");
        gt_log($"turned {_s.turned} degrees in {_seconds} s");
        gt_code(sdl_gamepad_rumble_stop(_pad), 0, "stop");
        gt_code(sdl_gamepad_trigger_off(_pad, SdlGamepadSide.Both), 0, "triggers off");
        return true;
    };
}

/// Is this word in the address of the page?
function gt_wants(_word)
{
    if (os_browser == browser_not_a_browser) return false;
    for (var _i = 0; _i <= parameter_count(); _i++) if (string_pos(_word, parameter_string(_i)) > 0) return true;
    return false;
}

/// tools/web/fake_pads.js stands in for the browser's list of controllers: one in the browser's standard order, one that
/// isn't, whose first axes say how strongly the first one was told to shake
function gt_browser()
{
    var _s = global.gt_state.shared;
    _s.step = 0;
    _s.at = current_time;
    show_debug_message("GSG: browser part");
    return function()
    {
        var _s = global.gt_state.shared;
        sdl_gamepad_update();
        var _late = current_time - _s.at;
        switch (_s.step)
        {
            case 0:
                if (sdl_gamepad_count() < global.gt_state.others + 2) return _late > 5000 && !gt_ok(false, "two controllers of the browser");
                var _pads = [];
                for (var _i = 0; _i < sdl_gamepad_count(); _i++) array_push(_pads, sdl_gamepad_at(_i));
                _s.pad = _pads[array_length(_pads) - 2];
                _s.odd = _pads[array_length(_pads) - 1];
                gt_same(sdl_gamepad_get_name(_s.pad), "Wireless Controller", "name");
                var _info = sdl_gamepad_get_info(_s.pad);
                gt_ok(_info.vendor == 0x054c && _info.product == 0x0df2 && !_info.virtual_pad, $"numbers {_info.vendor} {_info.product} {_info.virtual_pad}");
                gt_same(sdl_gamepad_get_type(_s.pad), SdlGamepadType.PS5, "type");
                gt_same(sdl_gamepad_button_label(_s.pad, SdlGamepadButton.South), "Cross", "label");
                gt_ok(sdl_gamepad_can(_s.pad, SdlGamepadCapability.Rumble) && sdl_gamepad_can(_s.pad, SdlGamepadCapability.TriggerRumble), "it shakes");
                gt_ok(!sdl_gamepad_can(_s.pad, SdlGamepadCapability.Gyro) && !sdl_gamepad_can(_s.pad, SdlGamepadCapability.Touchpad), "no gyro or touchpad in browsers");
                gt_same(sdl_gamepad_get_name(_s.odd), "Old Joystick", "name in Firefox's way");
                var _info = sdl_gamepad_get_info(_s.odd);
                gt_ok(_info.vendor == 0x1234 && _info.product == 0x5678 && !_info.mapped, "no mapping");
                gt_same(sdl_gamepad_raw_axis_count(_s.odd), 5, "axes");
                gt_same(sdl_gamepad_raw_button_count(_s.odd), 3, "buttons");
                gt_code(sdl_gamepad_virtual_button(_s.pad, 0, true), SdlGamepadError.InvalidPad, "it isn't a virtual one");
                break;
            case 1: // the stand-in holds Cross, the touchpad, L2 at 0.25, the left stick at 0.5, -1
                if (!sdl_gamepad_button(_s.pad, SdlGamepadButton.South)) return _late > 5000 && !gt_ok(false, "Cross");
                var _state = sdl_gamepad_get_state(_s.pad);
                gt_same(_state.buttons, (1 << SdlGamepadButton.South) | (1 << SdlGamepadButton.Touchpad) | (1 << SdlGamepadButton.DpadLeft), "buttons");
                gt_near(sdl_gamepad_axis_raw(_s.pad, SdlGamepadAxis.LeftTrigger), 0.25, 0.001, "L2");
                gt_near(sdl_gamepad_axis_raw(_s.pad, SdlGamepadAxis.LeftX), 0.5, 0.001, "left stick");
                gt_near(sdl_gamepad_axis_raw(_s.pad, SdlGamepadAxis.LeftY), -1, 0.001, "left stick");
                gt_ok(sdl_gamepad_raw_button(_s.odd, 1) && !sdl_gamepad_raw_button(_s.odd, 0), "the odd one's button");
                gt_code(sdl_gamepad_rumble(_s.pad, 0.5, 0.25, 10), 0, "rumble");
                break;
            case 2: // longer than one order to the browser lasts
                if (_late < 1500) return false;
                gt_near(sdl_gamepad_raw_axis(_s.odd, 0), 0.5, 0.01, "strong motor");
                gt_near(sdl_gamepad_raw_axis(_s.odd, 1), 0.25, 0.01, "weak motor");
                gt_code(sdl_gamepad_rumble(_s.pad, 0, 0, 0), 0, "stop");
                break;
            case 3:
                if (_late < 200) return false;
                gt_near(sdl_gamepad_raw_axis(_s.odd, 0), 0, 0.01, "it stopped");
                gt_code(sdl_gamepad_rumble_triggers(_s.pad, 0.75, 1, 10), 0, "trigger rumble");
                break;
            case 4:
                if (_late < 200) return false;
                gt_near(sdl_gamepad_raw_axis(_s.odd, 2), 0.75, 0.01, "left trigger");
                gt_near(sdl_gamepad_raw_axis(_s.odd, 3), 1, 0.01, "right trigger");
                gt_code(sdl_gamepad_rumble_stop(_s.pad), 0, "rumble_stop");
                gt_code(sdl_gamepad_rumble(_s.pad, 1, 1, 0.3), 0, "a short one");
                break;
            case 5:
                if (_late < 800) return false;
                gt_near(sdl_gamepad_raw_axis(_s.odd, 0), 0, 0.01, "the short one ended");
                show_debug_message("GSG: browser unplug");
                break;
            case 6:
                if (sdl_gamepad_is_connected(_s.pad)) return _late > 5000 && !gt_ok(false, "unplugged");
                gt_ok(sdl_gamepad_is_connected(_s.odd), "the other one stays");
                show_debug_message("GSG: browser away");
                break;
            default:
                if (sdl_gamepad_count() > global.gt_state.others) return _late > 5000 && !gt_ok(false, "all unplugged");
                return true;
        }
        _s.step++;
        _s.at = current_time;
        return false;
    };
}

function gt_shutdown()
{
    var _pad = gt_pad(SdlGamepadType.PS5);
    sdl_gamepad_rumble(_pad, 1, 1, 0);
    sdl_gamepad_trigger_feedback(_pad, 2, 1, 5);
    sdl_gamepad_calibrate(_pad, 5, function(_r) { gt_ok(false, "a callback after the end"); });
    sdl_gamepad_shutdown();
    gt_ok(!sdl_gamepad_is_ready() && sdl_gamepad_count() == 0 && !sdl_gamepad_is_connected(_pad), "nothing is left");
    sdl_gamepad_shutdown();
    for (var _i = 0; _i < 5; _i++)
    {
        gt_ok(gt_open() == 0, "it can start again");
        var _new = gt_pad(SdlGamepadType.PS4);
        sdl_gamepad_virtual_button(_new, SdlGamepadButton.South, true);
        sdl_gamepad_update();
        gt_ok(sdl_gamepad_button(_new, SdlGamepadButton.South), "and works");
        sdl_gamepad_shutdown();
    }
    gt_open();
    sdl_gamepad_update();
    gt_same(sdl_gamepad_count(), global.gt_state.others, "only the real ones");
}
