// The demo's pages: controller tester, gyro aiming, DualSense triggers, remapping. obj_sgp_app shows one at a time.

#macro DEMO_W 1280
#macro DEMO_H 720
#macro DEMO_AUTOTEST false // tools/windows/sgp_apk.ps1 -Autotest turns it on: Android has no environment variables
#macro DEMO_BACK #141a22
#macro DEMO_PANEL #1f2833
#macro DEMO_LINE #3a4a5c
#macro DEMO_TEXT #dce6f0
#macro DEMO_SOFT #8fa3b8
#macro DEMO_HOT #ffb347
#macro DEMO_GOOD #81c995

function demo_text(_x, _y, _text, _color = DEMO_TEXT, _scale = 1, _align = fa_left)
{
    draw_set_halign(_align);
    draw_text_transformed_color(_x, _y, _text, _scale, _scale, 0, _color, _color, _color, _color, 1);
    draw_set_halign(fa_left);
}
function demo_box(_x, _y, _w, _h, _color, _outline = false, _round = 10)
{
    draw_set_color(_color);
    draw_roundrect_ext(_x, _y, _x + _w, _y + _h, _round, _round, _outline);
    draw_set_color(c_white);
}
function demo_dot(_x, _y, _r, _color, _outline = false)
{
    draw_set_color(_color);
    draw_circle(_x, _y, _r, _outline);
    draw_set_color(c_white);
}
/// A bar from 0 to 1, or from the middle when _signed
function demo_bar(_x, _y, _w, _value, _color, _signed = false)
{
    demo_box(_x, _y, _w, 10, #2b3746, false, 4);
    draw_set_color(_color);
    if (_signed) { if (_value != 0) draw_line_width(_x + _w / 2, _y + 5, _x + _w / 2 + _w / 2 * clamp(_value, -1, 1), _y + 5, 8); }
    else if (_value > 0) draw_line_width(_x, _y + 5, _x + _w * clamp(_value, 0, 1), _y + 5, 8);
    draw_set_color(c_white);
}
/// A button on the screen: true when it was clicked or touched just now
function demo_click(_x, _y, _w, _h, _text, _on = true)
{
    var _mx = device_mouse_x_to_gui(0), _my = device_mouse_y_to_gui(0), _over = _on && point_in_rectangle(_mx, _my, _x, _y, _x + _w, _y + _h);
    demo_box(_x, _y, _w, _h, _over ? #3f5f80 : #2b3b4d);
    demo_text(_x + _w / 2, _y + _h / 2 - 8, _text, _on ? DEMO_TEXT : #566577, 1, fa_center);
    return _over && mouse_check_button_pressed(mb_left);
}

/// Colours as they are printed on the four buttons
function demo_button_color(_label)
{
    switch (_label)
    {
        case "A": return #6cc24a;
        case "B": return #e4572e;
        case "X": return #3f8efc;
        case "Y": return #f3c623;
        case "Cross": return #7fa8ff;
        case "Circle": return #ff7b7b;
        case "Square": return #f2a0d8;
        case "Triangle": return #72e0b5;
    }
    return DEMO_SOFT;
}

/// A closed line through points, 2 wide. Not GameMaker's outline shapes: they came out broken in the iOS simulator
function demo_outline(_points)
{
    var _n = array_length(_points);
    for (var _i = 0; _i < _n; _i += 2) draw_line_width(_points[_i], _points[_i + 1], _points[(_i + 2) mod _n], _points[(_i + 3) mod _n], 2);
}

/// One button with its name; PlayStation's symbols are drawn
function demo_button(_x, _y, _r, _label, _down)
{
    var _c = demo_button_color(_label);
    demo_dot(_x, _y, _r, _down ? _c : #2b3746);
    demo_dot(_x, _y, _r, _c, true);
    var _in = _down ? #141a22 : _c, _s = _r * 0.45;
    draw_set_color(_in);
    switch (_label)
    {
        case "Cross": draw_line_width(_x - _s, _y - _s, _x + _s, _y + _s, 3); draw_line_width(_x - _s, _y + _s, _x + _s, _y - _s, 3); break;
        case "Circle": draw_circle(_x, _y, _s + 1, true); draw_circle(_x, _y, _s, true); break;
        case "Square": demo_outline([_x - _s, _y - _s, _x + _s, _y - _s, _x + _s, _y + _s, _x - _s, _y + _s]); break;
        case "Triangle": demo_outline([_x, _y - _s - 1, _x + _s + 1, _y + _s - 1, _x - _s - 1, _y + _s - 1]); break;
        default: demo_text(_x, _y - 8, _label, _in, 1, fa_center); break;
    }
    draw_set_color(c_white);
}

// ------------------------------------------------------------------------------------------------ a controller from the keyboard

/// Without a controller the demo makes a virtual one. Keys: WASD and IJKL sticks, arrows d-pad, space south, F east, R west, T north,
/// Q and E triggers, 1 and 2 shoulders, backspace back, enter start, and the mouse turns it
function DemoKeyboardPad() constructor
{
    var _o = new SdlGamepadVirtualOptions();
    _o.type = SdlGamepadType.PS5;
    _o.name = "Keyboard as a DualSense";
    pad = sdl_gamepad_virtual_create(_o);
    mouse_old = [device_mouse_x_to_gui(0), device_mouse_y_to_gui(0)];
    last = current_time;
    gyro = [0, 0, 0];

    static drive = function()
    {
        var _keys = [[vk_space, SdlGamepadButton.South], [ord("F"), SdlGamepadButton.East], [ord("R"), SdlGamepadButton.West], [ord("T"), SdlGamepadButton.North],
            [vk_backspace, SdlGamepadButton.Back], [vk_enter, SdlGamepadButton.Start], [ord("1"), SdlGamepadButton.LeftShoulder], [ord("2"), SdlGamepadButton.RightShoulder],
            [vk_up, SdlGamepadButton.DpadUp], [vk_down, SdlGamepadButton.DpadDown], [vk_left, SdlGamepadButton.DpadLeft], [vk_right, SdlGamepadButton.DpadRight],
            [ord("Q"), SdlGamepadButton.LeftTrigger], [ord("E"), SdlGamepadButton.RightTrigger]];
        for (var _i = 0; _i < array_length(_keys); _i++) sdl_gamepad_virtual_button(pad, _keys[_i][1], keyboard_check(_keys[_i][0]));
        sdl_gamepad_virtual_axis(pad, SdlGamepadAxis.LeftX, keyboard_check(ord("D")) - keyboard_check(ord("A")));
        sdl_gamepad_virtual_axis(pad, SdlGamepadAxis.LeftY, keyboard_check(ord("S")) - keyboard_check(ord("W")));
        sdl_gamepad_virtual_axis(pad, SdlGamepadAxis.RightX, keyboard_check(ord("L")) - keyboard_check(ord("J")));
        sdl_gamepad_virtual_axis(pad, SdlGamepadAxis.RightY, keyboard_check(ord("K")) - keyboard_check(ord("I")));
        // 10 pixels of the mouse are one degree
        var _mx = device_mouse_x_to_gui(0), _my = device_mouse_y_to_gui(0), _time = clamp((current_time - last) / 1000, 0.002, 0.1);
        move(_time, (mouse_old[1] - _my) / 10 / _time, (mouse_old[0] - _mx) / 10 / _time);
        mouse_old = [_mx, _my];
        last = current_time;
    };
    /// Turns it for one step: up and left, degrees per second
    static move = function(_time, _up, _left)
    {
        sdl_gamepad_virtual_motion(pad, _time, _up, _left, 0, 0, 9.8, 0);
    };
    static destroy = function() { sdl_gamepad_virtual_destroy(pad); };
}

// ------------------------------------------------------------------------------------------------ page 1: the tester

function DemoTester() constructor
{
    color = 0;
    colors = [ #2060ff, #ff3020, #20ff60, #ffb000, #c040ff];
    note = "";

    static step = function(_pad) {};

    static act = function(_code, _what) { note = _code == 0 ? _what : $"{_what}: {sdl_gamepad_last_error()}"; };

    static draw = function(_pad)
    {
        // who is there
        demo_text(24, 60, "Connected", DEMO_TEXT, 1.4);
        for (var _i = 0; _i < min(6, sdl_gamepad_count()); _i++)
        {
            var _p = sdl_gamepad_at(_i), _y = 96 + _i * 74, _me = _p == _pad, _info = sdl_gamepad_get_info(_p);
            demo_box(24, _y, 340, 66, _me ? #2f4a66 : DEMO_PANEL);
            demo_text(38, _y + 8, string_copy(_info.name, 1, 34));
            var _power = ["", "battery", "cable", "charging", "full"], _b = _info.battery < 0 ? _power[_info.power] : $"{_info.battery}% {_power[_info.power]}";
            demo_text(38, _y + 34, $"{_info.slot < 0 ? "no player" : "player " + string(_info.slot + 1)}   {sdl_gamepad_type_name(_info.type)}   {_b}", DEMO_SOFT);
            if (mouse_check_button_pressed(mb_left) && point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), 24, _y, 364, _y + 66)) obj_sgp_app.pad = _p;
        }
        if (_pad == 0) { demo_text(800, 340, "Connect a controller, or press V for one from the keyboard", DEMO_SOFT, 1.4, fa_center); return; }

        var _s = sdl_gamepad_get_state(_pad), _info = sdl_gamepad_get_info(_pad);
        if (_s == undefined || _info == undefined) return;
        picture(_pad, _s, _info, 830, 250);
        values(_pad, _s, _info);

        var _y = 640;
        if (demo_click(400, _y, 130, 40, "Rumble", _info.capabilities & SdlGamepadCapability.Rumble)) act(sdl_gamepad_rumble(_pad, 1, 0.5, 0.5), "both motors for half a second");
        if (demo_click(540, _y, 150, 40, "Trigger rumble", _info.capabilities & SdlGamepadCapability.TriggerRumble)) act(sdl_gamepad_rumble_triggers(_pad, 0.6, 0.6, 0.5), "motors in the triggers");
        if (demo_click(700, _y, 130, 40, "Light", _info.capabilities & SdlGamepadCapability.ColorLight))
        {
            color = (color + 1) mod array_length(colors);
            act(sdl_gamepad_set_light(_pad, colors[color]), "another colour");
        }
        if (demo_click(840, _y, 130, 40, "Next player", true)) act(sdl_gamepad_set_slot(_pad, (_info.slot + 1) mod 8), "another player's slot");
        if (demo_click(980, _y, 130, 40, "Calibrate", _info.capabilities & SdlGamepadCapability.Gyro))
            act(sdl_gamepad_calibrate(_pad, 2, function(_r) { note = _r.success ? $"calibrated with {_r.samples} readings" : _r.message; }), "leave it on the table for two seconds");
        demo_text(400, 692, note, DEMO_HOT);
    };

    /// The controller, with what is written on this kind of it
    static picture = function(_pad, _s, _info, _x, _y)
    {
        var _has = _info.buttons, _down = _s.buttons;
        var _light = _info.capabilities & SdlGamepadCapability.ColorLight ? colors[color] : DEMO_LINE;
        // grips and body
        demo_dot(_x - 190, _y + 70, 92, #26313d);
        demo_dot(_x + 190, _y + 70, 92, #26313d);
        demo_box(_x - 270, _y - 110, 540, 190, #26313d, false, 120);
        demo_box(_x - 60, _y - 112, 120, 5, _light, false, 4);
        // triggers and shoulders
        for (var _side = -1; _side <= 1; _side += 2)
        {
            var _left = _side < 0, _t = _left ? SdlGamepadButton.LeftTrigger : SdlGamepadButton.RightTrigger, _b = _left ? SdlGamepadButton.LeftShoulder : SdlGamepadButton.RightShoulder;
            var _v = _left ? _s.left_trigger : _s.right_trigger, _bx = _x + _side * 190 - 55;
            if ((_has >> _t) & 1)
            {
                demo_box(_bx, _y - 180, 110, 34, #2b3746);
                if (_v > 0) demo_box(_bx, _y - 180 + 34 * (1 - _v), 110, 34 * _v, DEMO_HOT, false, 6);
                demo_text(_bx + 55, _y - 171, sdl_gamepad_button_label(_pad, _t), _v > 0.5 ? DEMO_BACK : DEMO_TEXT, 1, fa_center);
            }
            if ((_has >> _b) & 1)
            {
                var _on = (_down >> _b) & 1;
                demo_box(_bx, _y - 140, 110, 24, _on ? DEMO_HOT : #2b3746);
                demo_text(_bx + 55, _y - 136, sdl_gamepad_button_label(_pad, _b), _on ? DEMO_BACK : DEMO_TEXT, 1, fa_center);
            }
        }
        // touchpad
        if (_info.touchpads > 0)
        {
            var _on = (_down >> SdlGamepadButton.Touchpad) & 1;
            demo_box(_x - 72, _y - 92, 144, 78, _on ? #4a6a8c : #334152);
            for (var _f = 0; _f < _info.touch_fingers; _f++)
            {
                var _t = sdl_gamepad_get_touch(_pad, 0, _f);
                if (_t != undefined && _t.down) demo_dot(_x - 64 + _t.x * 128, _y - 87 + _t.y * 68, 9, _f == 0 ? DEMO_HOT : DEMO_GOOD);
            }
        }
        // the four buttons, by place
        var _at = [[0, 34], [34, 0], [-34, 0], [0, -34]];
        for (var _i = 0; _i < 4; _i++) if ((_has >> _i) & 1) demo_button(_x + 190 + _at[_i][0], _y - 34 + _at[_i][1], 18, sdl_gamepad_button_label(_pad, _i), (_down >> _i) & 1);
        // d-pad: up, down, left, right
        var _d = [[0, -1], [0, 1], [-1, 0], [1, 0]];
        for (var _i = 0; _i < 4; _i++) if ((_has >> (SdlGamepadButton.DpadUp + _i)) & 1)
        {
            var _cx = _x - 190 + _d[_i][0] * 26, _cy = _y - 34 + _d[_i][1] * 26;
            demo_box(_cx - 13, _cy - 13, 26, 26, (_down >> (SdlGamepadButton.DpadUp + _i)) & 1 ? DEMO_HOT : #3a4a5c, false, 6);
        }
        // sticks
        for (var _i = 0; _i < 2; _i++) if ((_info.axes >> (_i * 2)) & 1)
        {
            var _cx = _x + (_i == 0 ? -95 : 95), _cy = _y + 42, _on = (_down >> (SdlGamepadButton.LeftStick + _i)) & 1;
            demo_dot(_cx, _cy, 42, #1a222c);
            demo_dot(_cx, _cy, 42, DEMO_LINE, true);
            demo_dot(_cx + (_i == 0 ? _s.left_x : _s.right_x) * 18, _cy + (_i == 0 ? _s.left_y : _s.right_y) * 18, 25, _on ? DEMO_HOT : #4a5d73);
        }
        // the small ones in the middle
        var _small = [[SdlGamepadButton.Back, -116, -84], [SdlGamepadButton.Start, 116, -84], [SdlGamepadButton.Guide, 0, 20], [SdlGamepadButton.Misc1, 0, 52]];
        for (var _i = 0; _i < 4; _i++) if ((_has >> _small[_i][0]) & 1)
        {
            var _cx = _x + _small[_i][1], _cy = _y + _small[_i][2], _on = (_down >> _small[_i][0]) & 1, _label = sdl_gamepad_button_label(_pad, _small[_i][0]), _w = string_width(_label) + 12;
            demo_box(_cx - _w / 2, _cy - 10, _w, 20, _on ? DEMO_HOT : #3a4a5c, false, 8);
            demo_text(_cx, _cy - 8, _label, _on ? DEMO_BACK : DEMO_TEXT, 1, fa_center);
        }
        // paddles, below
        var _row = [];
        for (var _i = SdlGamepadButton.RightPaddle1; _i <= SdlGamepadButton.LeftPaddle2; _i++) if ((_has >> _i) & 1) array_push(_row, _i);
        for (var _i = 0; _i < array_length(_row); _i++)
        {
            var _cx = _x + (_i - (array_length(_row) - 1) / 2) * 104, _on = (_down >> _row[_i]) & 1;
            demo_box(_cx - 48, _y + 140, 96, 24, _on ? DEMO_HOT : #2b3746);
            demo_text(_cx, _y + 144, sdl_gamepad_button_label(_pad, _row[_i]), _on ? DEMO_BACK : DEMO_TEXT, 1, fa_center);
        }
    };

    static values = function(_pad, _s, _info)
    {
        var _y = 440;
        demo_box(400, _y, 400, 180, DEMO_PANEL);
        var _names = ["Left stick", "Right stick", "Triggers"], _v = [[_s.left_x, _s.left_y], [_s.right_x, _s.right_y], [_s.left_trigger, _s.right_trigger]];
        for (var _i = 0; _i < 3; _i++)
        {
            demo_text(416, _y + 14 + _i * 34, _names[_i], DEMO_SOFT);
            for (var _k = 0; _k < 2; _k++) demo_bar(530 + _k * 130, _y + 17 + _i * 34, 115, _v[_i][_k], DEMO_HOT, _i < 2);
        }
        demo_text(416, _y + 118, "USB " + demo_hex(_info.vendor) + ":" + demo_hex(_info.product), DEMO_SOFT);
        demo_text(416, _y + 144, $"mapping: {_info.mapped ? "yes" : "none, see the page Remap"}", DEMO_SOFT);

        demo_box(820, _y, 436, 180, DEMO_PANEL);
        var _m = sdl_gamepad_get_motion(_pad, SdlGamepadMotion.Main);
        if (_m == undefined) { demo_text(836, _y + 14, "no gyro", DEMO_SOFT); return; }
        demo_text(836, _y + 14, $"Gyro, degrees per second{_m.calibrated ? "" : " (not calibrated)"}", DEMO_SOFT);
        var _g = [_m.gyro_x, _m.gyro_y, _m.gyro_z], _xyz = ["x", "y", "z"];
        for (var _i = 0; _i < 3; _i++)
        {
            demo_text(836, _y + 42 + _i * 24, _xyz[_i], DEMO_SOFT);
            demo_bar(856, _y + 46 + _i * 24, 150, _g[_i] / 300, DEMO_GOOD, true);
            demo_text(1066, _y + 42 + _i * 24, string_format(_g[_i], 1, 1), DEMO_TEXT, 1, fa_right);
        }
        demo_text(836, _y + 122, $"pitch {round(_m.pitch)}  yaw {round(_m.yaw)}  roll {round(_m.roll)}");
        demo_text(836, _y + 148, _m.still ? "lying still" : "moving", _m.still ? DEMO_GOOD : DEMO_SOFT);
        // how it is held: a small box turned by the quaternion
        demo_tilt(1165, _y + 92, _m);
    };
}

function demo_hex(_n)
{
    var _h = "0123456789abcdef", _s = "";
    for (var _i = 0; _i < 4; _i++) { _s = string_char_at(_h, (_n mod 16) + 1) + _s; _n = _n div 16; }
    return _s;
}

/// A flat box seen from behind and above, turned like the controller
function demo_tilt(_x, _y, _m)
{
    var _c = [], _size = [56, 9, 34];
    for (var _i = 0; _i < 8; _i++)
    {
        var _v = [(_i & 1 ? 1 : -1) * _size[0], (_i & 2 ? 1 : -1) * _size[1], (_i & 4 ? 1 : -1) * _size[2]];
        // v + 2 * (w * (q x v) + q x (q x v))
        var _tx = 2 * (_m.qy * _v[2] - _m.qz * _v[1]), _ty = 2 * (_m.qz * _v[0] - _m.qx * _v[2]), _tz = 2 * (_m.qx * _v[1] - _m.qy * _v[0]);
        var _rx = _v[0] + _m.qw * _tx + _m.qy * _tz - _m.qz * _ty, _ry = _v[1] + _m.qw * _ty + _m.qz * _tx - _m.qx * _tz, _rz = _v[2] + _m.qw * _tz + _m.qx * _ty - _m.qy * _tx;
        array_push(_c, [_x + _rx, _y - _ry * 0.87 + _rz * 0.5]);
    }
    var _edges = [[0, 1], [2, 3], [4, 5], [6, 7], [0, 2], [1, 3], [4, 6], [5, 7], [0, 4], [1, 5], [2, 6], [3, 7]];
    for (var _i = 0; _i < 12; _i++)
    {
        var _a = _c[_edges[_i][0]], _b = _c[_edges[_i][1]], _top = (_edges[_i][0] & 2) && (_edges[_i][1] & 2);
        draw_line_width_color(_a[0], _a[1], _b[0], _b[1], _top ? 3 : 1, _top ? DEMO_HOT : DEMO_SOFT, _top ? DEMO_HOT : DEMO_SOFT);
    }
}

// ------------------------------------------------------------------------------------------------ page 2: aiming

function DemoAiming() constructor
{
    yaw = 0;
    pitch = 0;
    hits = 0;
    shots = 0;
    flash = 0;
    space = SdlGamepadAimSpace.Player;
    spaces = ["Player space", "Yaw", "Roll", "World space"];
    sensitivity = 3;
    flick = true;
    last = 0;
    targets = [];
    static place = function() { return { yaw: yaw + random_range(-38, 38), pitch: random_range(-14, 16), size: random_range(2, 3.4) }; };
    repeat (6) array_push(targets, place());

    static apply = function(_pad)
    {
        var _s = new SdlGamepadAimSettings();
        _s.space = space;
        _s.sensitivity = sensitivity;
        _s.fast_sensitivity = sensitivity * 1.6;
        _s.tighten = 2;
        sdl_gamepad_aim_set(_pad, _s);
        last = _pad;
    };

    static step = function(_pad)
    {
        flash = max(0, flash - delta_time / 120000);
        if (_pad == 0) return;
        if (last != _pad) apply(_pad);
        if (sdl_gamepad_button_pressed(_pad, SdlGamepadButton.DpadRight)) { space = (space + 1) mod 4; apply(_pad); }
        if (sdl_gamepad_button_pressed(_pad, SdlGamepadButton.DpadLeft)) { space = (space + 3) mod 4; apply(_pad); }
        if (sdl_gamepad_button_pressed(_pad, SdlGamepadButton.DpadUp)) { sensitivity = min(10, sensitivity + 0.5); apply(_pad); }
        if (sdl_gamepad_button_pressed(_pad, SdlGamepadButton.DpadDown)) { sensitivity = max(0.5, sensitivity - 0.5); apply(_pad); }
        if (sdl_gamepad_button_pressed(_pad, SdlGamepadButton.North)) flick = !flick;
        // the gyro aims, except while South is held: that is how a player brings the hands back to the middle
        var _a = sdl_gamepad_aim(_pad);
        if (!sdl_gamepad_button(_pad, SdlGamepadButton.South)) { yaw += _a.x; pitch -= _a.y; }
        if (flick) yaw += sdl_gamepad_flick_stick(_pad, SdlGamepadSide.Right, 0.1);
        else
        {
            yaw += sdl_gamepad_axis(_pad, SdlGamepadAxis.RightX) * 180 * delta_time / 1000000;
            pitch -= sdl_gamepad_axis(_pad, SdlGamepadAxis.RightY) * 120 * delta_time / 1000000;
        }
        pitch = clamp(pitch, -40, 40);
        if (sdl_gamepad_button_pressed(_pad, SdlGamepadButton.RightTrigger)) shoot(_pad);
    };

    static shoot = function(_pad)
    {
        shots++;
        flash = 1;
        sdl_gamepad_rumble(_pad, 0.3, 0.8, 0.08);
        for (var _i = 0; _i < array_length(targets); _i++)
        {
            var _t = targets[_i];
            if (point_distance(0, 0, angle_difference(_t.yaw, yaw), _t.pitch - pitch) > _t.size) continue;
            hits++;
            targets[_i] = place();
            sdl_gamepad_rumble(_pad, 1, 1, 0.15);
            break;
        }
    };

    static draw = function(_pad)
    {
        // 14 pixels for a degree around the middle of the view
        var _cx = 640, _cy = 400, _k = 14, _horizon = _cy + pitch * _k;
        draw_rectangle_color(0, 44, DEMO_W, max(44, _horizon), #16314a, #16314a, #3d6e8f, #3d6e8f, false);
        draw_rectangle_color(0, max(44, _horizon), DEMO_W, DEMO_H, #2f5a45, #2f5a45, #173024, #173024, false);
        for (var _d = floor((yaw - 48) / 15) * 15; _d <= yaw + 48; _d += 15)
        {
            var _x = _cx + (_d - yaw) * _k, _name = string(((_d mod 360) + 360) mod 360);
            draw_line_width_color(_x, _horizon, _x, _horizon - 12, 2, c_white, c_white);
            demo_text(_x, _horizon + 4, _name, #b7d0c2, 1, fa_center);
        }
        for (var _i = 0; _i < array_length(targets); _i++)
        {
            var _t = targets[_i], _dx = angle_difference(_t.yaw, yaw);
            if (abs(_dx) > 50) continue;
            var _x = _cx + _dx * _k, _y = _cy - (_t.pitch - pitch) * _k, _r = _t.size * _k;
            if (_y < 60) continue;
            demo_dot(_x, _y, _r, #d8463c);
            demo_dot(_x, _y, _r * 0.66, c_white);
            demo_dot(_x, _y, _r * 0.33, #d8463c);
        }
        if (flash > 0) demo_dot(_cx, _cy, 10 + 24 * (1 - flash), merge_color(DEMO_HOT, c_white, flash), true);
        draw_line_width_color(_cx - 16, _cy, _cx + 16, _cy, 2, c_white, c_white);
        draw_line_width_color(_cx, _cy - 16, _cx, _cy + 16, 2, c_white, c_white);

        draw_set_alpha(0.75);
        demo_box(20, 60, 420, 178, DEMO_BACK);
        draw_set_alpha(1);
        var _l = function(_p, _b) { return _p == 0 ? "" : sdl_gamepad_button_label(_p, _b); };
        demo_text(36, 72, $"{hits} hits, {shots} shots", DEMO_HOT, 1.4);
        demo_text(36, 104, $"D-pad left and right: {spaces[space]}");
        demo_text(36, 128, $"D-pad up and down: {sensitivity} degrees for one");
        demo_text(36, 152, $"{_l(_pad, SdlGamepadButton.North)}: {flick ? "flick stick" : "normal stick"} on the right stick");
        demo_text(36, 176, $"hold {_l(_pad, SdlGamepadButton.South)}: the gyro rests");
        demo_text(36, 200, $"{_l(_pad, SdlGamepadButton.RightTrigger)}: shoot");
        if (_pad == 0 || !sdl_gamepad_can(_pad, SdlGamepadCapability.Gyro)) demo_text(640, 80, "This controller has no gyro: use the right stick, or press V", DEMO_HOT, 1.2, fa_center);
    };
}

// ------------------------------------------------------------------------------------------------ page 3: the DualSense's triggers

function DemoTriggers() constructor
{
    at = 1;
    applied = [0, 0];
    result = "";
    // name, what it feels like, strength at the ten places, frequency, how to switch it on
    list = [
        ["Off", "nothing", array_create(10, 0), 0, function(_p, _s) { return sdl_gamepad_trigger_off(_p, _s); }],
        ["Brake", "resists from place 2 on", [0, 0, 5, 5, 5, 5, 5, 5, 5, 5], 0, function(_p, _s) { return sdl_gamepad_trigger_feedback(_p, _s, 2, 5); }],
        ["Bow", "harder and harder", [0, 1, 2, 3, 4, 5, 6, 7, 8, 8], 0, function(_p, _s) { return sdl_gamepad_trigger_slope(_p, _s, 1, 8, 1, 8); }],
        ["Gun", "resists, then gives way", [0, 0, 0, 8, 8, 8, 0, 0, 0, 0], 0, function(_p, _s) { return sdl_gamepad_trigger_weapon(_p, _s, 3, 6, 8); }],
        ["Machine gun", "shakes 12 times per second", [0, 0, 0, 7, 7, 7, 7, 7, 7, 7], 12, function(_p, _s) { return sdl_gamepad_trigger_vibration(_p, _s, 3, 7, 12); }],
        ["Stairs", "a step at every other place", [0, 6, 0, 6, 0, 6, 0, 6, 0, 8], 0, function(_p, _s) { return sdl_gamepad_trigger_positions(_p, _s, [0, 6, 0, 6, 0, 6, 0, 6, 0, 8]); }],
        ["Engine", "shakes more the further it goes", [1, 1, 2, 2, 3, 4, 5, 6, 7, 8], 30, function(_p, _s) { return sdl_gamepad_trigger_positions_vibration(_p, _s, [1, 1, 2, 2, 3, 4, 5, 6, 7, 8], 30); }]
    ];

    static pick_trigger = function(_pad, _i)
    {
        at = _i;
        if (_pad == 0) return;
        var _f = list[_i][4], _e = _f(_pad, SdlGamepadSide.Both);
        result = _e == 0 ? "" : sdl_gamepad_last_error();
        if (_e == 0) applied = [_pad, _i];
    };

    static step = function(_pad)
    {
        if (_pad == 0) return;
        var _n = array_length(list);
        if (sdl_gamepad_button_pressed(_pad, SdlGamepadButton.DpadDown)) pick_trigger(_pad, (at + 1) mod _n);
        if (sdl_gamepad_button_pressed(_pad, SdlGamepadButton.DpadUp)) pick_trigger(_pad, (at + _n - 1) mod _n);
        if (applied[0] != _pad && result == "") pick_trigger(_pad, at);
    };
    static clean = function(_pad) { if (_pad != 0 && sdl_gamepad_can(_pad, SdlGamepadCapability.TriggerEffects)) sdl_gamepad_trigger_off(_pad, SdlGamepadSide.Both); };

    static draw = function(_pad)
    {
        demo_text(24, 60, "Trigger effects (DualSense)", DEMO_TEXT, 1.4);
        for (var _i = 0; _i < array_length(list); _i++)
        {
            var _y = 100 + _i * 66;
            demo_box(24, _y, 360, 58, _i == at ? #2f4a66 : DEMO_PANEL);
            demo_text(40, _y + 8, list[_i][0], _i == at ? DEMO_HOT : DEMO_TEXT);
            demo_text(40, _y + 30, list[_i][1], DEMO_SOFT);
            if (mouse_check_button_pressed(mb_left) && point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), 24, _y, 384, _y + 58)) pick_trigger(_pad, _i);
        }
        demo_text(24, 576, "D-pad up and down, or click", DEMO_SOFT);
        if (result != "") demo_text(24, 604, result, DEMO_HOT);

        for (var _side = 0; _side < 2; _side++)
        {
            var _x = 440 + _side * 420, _v = _pad == 0 ? 0 : sdl_gamepad_axis_raw(_pad, SdlGamepadAxis.LeftTrigger + _side), _l = list[at];
            demo_box(_x, 100, 390, 500, DEMO_PANEL);
            demo_text(_x + 20, 114, _pad == 0 ? "" : sdl_gamepad_button_label(_pad, SdlGamepadButton.LeftTrigger + _side), DEMO_TEXT, 1.4);
            demo_text(_x + 370, 118, _l[3] > 0 ? $"{_l[3]} times per second" : "", DEMO_SOFT, 1, fa_right);
            // strength at each place
            for (var _i = 0; _i < 10; _i++)
            {
                var _bx = _x + 22 + _i * 35, _h = _l[2][_i] * 34, _here = floor(min(_v, 0.999) * 10) == _i && _v > 0.01;
                demo_box(_bx, 152, 30, 272, #26313d, false, 4);
                if (_h > 0) demo_box(_bx, 424 - _h, 30, _h, _here ? DEMO_HOT : #4f86b8, false, 4);
                demo_text(_bx + 15, 430, _i, _here ? DEMO_HOT : DEMO_SOFT, 1, fa_center);
            }
            demo_text(_x + 20, 462, "released", DEMO_SOFT);
            demo_text(_x + 370, 462, "pulled", DEMO_SOFT, 1, fa_right);
            demo_bar(_x + 20, 492, 350, _v, DEMO_HOT);
            demo_text(_x + 20, 520, $"{round(_v * 100)}%");
        }
    };
}

// ------------------------------------------------------------------------------------------------ page 4: remapping

#macro DEMO_MAPPINGS "gmsdlgamepad_demo_mappings.txt"

function DemoRemap() constructor
{
    at = 0;
    waiting = false;
    note = "";
    list = ["a", "b", "x", "y", "leftshoulder", "rightshoulder", "lefttrigger", "righttrigger", "back", "start", "guide", "misc1", "leftstick", "rightstick", "dpup", "dpdown", "dpleft",
        "dpright", "leftx", "lefty", "rightx", "righty"];
    names = ["South", "East", "West", "North", "Left shoulder", "Right shoulder", "Left trigger", "Right trigger", "Back", "Start", "Guide", "Misc 1", "Press left stick", "Press right stick", "D-pad up",
        "D-pad down", "D-pad left", "D-pad right", "Left stick: right", "Left stick: down", "Right stick: right", "Right stick: down"];

    static save = function()
    {
        var _f = file_text_open_write(DEMO_MAPPINGS), _lines = string_split(sdl_gamepad_export_mappings(), "\n");
        for (var _i = 0; _i < array_length(_lines); _i++) { file_text_write_string(_f, _lines[_i]); file_text_writeln(_f); }
        file_text_close(_f);
    };

    static ask = function(_pad)
    {
        note = "";
        waiting = sdl_gamepad_capture(_pad, 5, function(_r)
        {
            waiting = false;
            if (!_r.success) { note = _r.message; return; }
            var _target = list[at], _stick = at >= 18;
            if (_stick && _r.axis == "") { note = "a stick's direction needs an axis"; return; }
            var _e = sdl_gamepad_bind(_r.pad, _target, _stick || string_pos("trigger", _target) > 0 && _r.axis != "" ? _r.axis : _r.source);
            note = _e == 0 ? $"{names[at]} is {sdl_gamepad_get_binding(_r.pad, _target)} now" : sdl_gamepad_last_error();
            save();
        }) == 0;
    };

    static step = function(_pad)
    {
        if (_pad == 0 || waiting) return;
        var _n = array_length(list);
        if (sdl_gamepad_button_pressed(_pad, SdlGamepadButton.DpadDown)) at = (at + 1) mod _n;
        if (sdl_gamepad_button_pressed(_pad, SdlGamepadButton.DpadUp)) at = (at + _n - 1) mod _n;
        if (sdl_gamepad_button_pressed(_pad, SdlGamepadButton.DpadLeft) || sdl_gamepad_button_pressed(_pad, SdlGamepadButton.DpadRight)) at = (at + 11) mod _n;
        if (sdl_gamepad_button_pressed(_pad, sdl_gamepad_get_confirm_button(_pad))) ask(_pad);
    };
    static clean = function(_pad) { if (waiting) sdl_gamepad_capture_cancel(_pad); };

    static draw = function(_pad)
    {
        demo_text(24, 60, _pad == 0 ? "Remap" : "Remap " + sdl_gamepad_get_name(_pad), DEMO_TEXT, 1.4);
        if (_pad == 0) { demo_text(640, 340, "Connect a controller, or press V for one from the keyboard", DEMO_SOFT, 1.4, fa_center); return; }
        var _mouse = mouse_check_button_pressed(mb_left) && !waiting;
        for (var _i = 0; _i < array_length(list); _i++)
        {
            var _x = 24 + (_i div 11) * 420, _y = 100 + (_i mod 11) * 48, _b = sdl_gamepad_get_binding(_pad, list[_i]);
            demo_box(_x, _y, 400, 42, _i == at ? (waiting ? #6a4a20 : #2f4a66) : DEMO_PANEL);
            demo_text(_x + 14, _y + 13, names[_i], _i == at ? DEMO_HOT : DEMO_TEXT);
            var _label = _i < 18 ? sdl_gamepad_button_label(_pad, demo_target_button(list[_i])) : sdl_gamepad_axis_label(_pad, _i - 18);
            demo_text(_x + 190, _y + 13, _label, DEMO_SOFT);
            demo_text(_x + 386, _y + 13, _i == at && waiting ? "press..." : (_b == "" ? "-" : _b), _b == "" ? #e07a5f : DEMO_GOOD, 1, fa_right);
            if (_mouse && point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), _x, _y, _x + 400, _y + 42)) { at = _i; ask(_pad); }
        }
        demo_box(864, 100, 392, 310, DEMO_PANEL);
        demo_text(884, 116, waiting ? "Press a button or move a stick" : "Choose a line, then press a button", waiting ? DEMO_HOT : DEMO_TEXT);
        demo_text(884, 146, "D-pad and " + sdl_gamepad_button_label(_pad, sdl_gamepad_get_confirm_button(_pad)) + ", or click", DEMO_SOFT);
        draw_text_ext_transformed_color(884, 180, note, 20, 350, 1, 1, 0, DEMO_HOT, DEMO_HOT, DEMO_HOT, DEMO_HOT, 1);
        if (demo_click(884, 300, 352, 40, "Back to normal", !waiting)) { sdl_gamepad_set_mapping(_pad, ""); save(); note = "normal mapping"; }
        if (demo_click(884, 352, 352, 40, "Nothing on this line", !waiting)) { sdl_gamepad_bind(_pad, list[at], ""); save(); }
        demo_text(864, 424, "Saved in " + DEMO_MAPPINGS, DEMO_SOFT);
        // what the controller sends, without a mapping
        demo_box(864, 452, 392, 176, DEMO_PANEL);
        for (var _i = 0; _i < min(8, sdl_gamepad_raw_axis_count(_pad)); _i++)
        {
            demo_text(884, 462 + _i * 20, $"a{_i}", DEMO_SOFT);
            demo_bar(914, 466 + _i * 20, 130, sdl_gamepad_raw_axis(_pad, _i), DEMO_HOT, true);
        }
        for (var _i = 0; _i < min(32, sdl_gamepad_raw_button_count(_pad)); _i++)
            demo_box(1066 + (_i mod 8) * 22, 466 + (_i div 8) * 22, 18, 18, sdl_gamepad_raw_button(_pad, _i) ? DEMO_HOT : #2b3746, false, 4);
    };
}

/// The SdlGamepadButton of a target's name
function demo_target_button(_target)
{
    for (var _i = 0; _i < 28; _i++) if (sdl_gamepad_button_target(_i) == _target) return _i;
    return -1;
}

/// For the pictures of the autotest: three virtual controllers, and somebody who uses one of them. Call before sdl_gamepad_update
function demo_play(_app)
{
    static _by = 0;
    if (_app.keyboard_pad == undefined)
    {
        _app.keyboard_pad = new DemoKeyboardPad();
        _by = 0;
        var _types = [SdlGamepadType.XboxOne, SdlGamepadType.JoyConPair];
        for (var _i = 0; _i < 2; _i++)
        {
            var _o = new SdlGamepadVirtualOptions();
            _o.type = _types[_i];
            sdl_gamepad_virtual_create(_o);
        }
    }
    var _p = _app.keyboard_pad.pad;
    _by++;
    _app.pad = _p;
    sdl_gamepad_virtual_axis(_p, SdlGamepadAxis.LeftX, dcos(_by * 3) * 0.8);
    sdl_gamepad_virtual_axis(_p, SdlGamepadAxis.LeftY, dsin(_by * 3) * 0.8);
    sdl_gamepad_virtual_axis(_p, SdlGamepadAxis.RightTrigger, 0.5 + 0.5 * dsin(_by * 4));
    sdl_gamepad_virtual_axis(_p, SdlGamepadAxis.LeftTrigger, 0.35);
    sdl_gamepad_virtual_button(_p, SdlGamepadButton.South, _app.page == 0 && _app.frames > 90);
    sdl_gamepad_virtual_button(_p, SdlGamepadButton.North, _app.page == 0 && _app.frames > 90);
    sdl_gamepad_virtual_button(_p, SdlGamepadButton.DpadRight, _app.page == 0 && _app.frames > 90);
    sdl_gamepad_virtual_button(_p, SdlGamepadButton.DpadDown, _app.page >= 2 && (_app.frames == 40 || (_app.page == 2 && _app.frames == 60)));
    sdl_gamepad_virtual_touch(_p, 0, _app.frames > 20, 0.3 + 0.1 * dcos(_by * 5), 0.4);
    sdl_gamepad_virtual_touch(_p, 1, _app.frames > 40, 0.75, 0.6);
    _app.keyboard_pad.move(1 / 60, (_app.page == 1 ? 4 : 30) * dcos(_by * 3), (_app.page == 1 ? 12 : 40) * dsin(_by * 2));
}

// ------------------------------------------------------------------------------------------------ GameMaker's own gamepads

/// @func demo_find_gm_device(pad)
/// @desc The device number under which GameMaker's own gamepad_* functions see the same model of controller, or -1. GameMaker
///       doesn't say which one of two equal controllers it means, and on Windows it tells nothing about Xbox controllers (devices
///       0 to 3): a game that uses this extension shouldn't read gamepad_* at all.
///       Not part of the extension: a project with any gamepad_* function in it makes GameMaker open the controllers too. See README.md, "Double input".
/// @param {Real} _pad
function demo_find_gm_device(_pad)
{
    var _info = sdl_gamepad_get_info(_pad);
    if (_info == undefined || _info.vendor == 0) return -1;
    // both write the USB numbers into the same places of the GUID
    var _ids = string_copy(_info.guid, 9, 4) + string_copy(_info.guid, 17, 4);
    for (var _i = 0; _i < gamepad_get_device_count(); _i++)
    {
        if (!gamepad_is_connected(_i)) continue;
        var _guid = string_lower(string(gamepad_get_guid(_i)));
        if (string_length(_guid) >= 20 && string_copy(_guid, 9, 4) + string_copy(_guid, 17, 4) == _ids) return _i;
    }
    return -1;
}

/// The tables of docs/GLYPHS.md: tools/glyphs.py puts them there
function demo_write_glyphs(_file)
{
    var _f = file_text_open_write(_file);
    for (var _t = 0; _t <= SdlGamepadType.Steam; _t++)
    {
        file_text_write_string(_f, $"\n## {sdl_gamepad_type_name(_t)}\n\n| Button | Label | Glyph |\n|---|---|---|\n");
        for (var _b = 0; _b <= SdlGamepadButton.RightTrigger; _b++)
        {
            var _label = sdl_gamepad_type_label(_t, _b);
            if (_label != "") file_text_write_string(_f, $"| {_b} | {_label} | `{sdl_gamepad_type_glyph(_t, _b)}` |\n");
        }
    }
    file_text_close(_f);
}
