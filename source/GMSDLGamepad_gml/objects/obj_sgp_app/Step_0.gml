/// @desc Controllers first, then the page
if (page == 4) gt_step();
else if (turn < 0 && autotest) { frames++; if (frames > 30) { turn = 0; frames = 0; open_page(order[0]); } exit; } // let the window appear
else
{
    if (keyboard_pad != undefined && !autotest) keyboard_pad.drive();
    if (autotest) demo_play(id);
    sdl_gamepad_update();
    // the pad whose buttons the player touches is the one on the screen
    var _pressed = sdl_gamepad_find_pressed(-1, false);
    if (_pressed > 0 && !(page == 3 && scene.waiting)) pad = _pressed;
    if (!sdl_gamepad_is_connected(pad)) pad = sdl_gamepad_at(0);
    if (scene != undefined) scene.step(pad);
}

if (!autotest)
{
    for (var _i = 0; _i < 5; _i++) if (keyboard_check_pressed(vk_f1 + _i)) open_page(_i);
    if (mouse_check_button_pressed(mb_left) && device_mouse_y_to_gui(0) < 44) open_page(clamp(device_mouse_x_to_gui(0) div (DEMO_W / 5), 0, 4));
    if (page != 4 && keyboard_check_pressed(ord("V")))
    {
        if (keyboard_pad == undefined) { keyboard_pad = new DemoKeyboardPad(); pad = keyboard_pad.pad; }
        else { keyboard_pad.destroy(); keyboard_pad = undefined; }
    }
    exit;
}

// the autotest: each page for a while, and a picture of it
frames++;
if (page == 4 && !global.gt_state.done) { frames = 0; exit; }
if (frames == (page == 4 ? 5 : 100)) shot = ["controllers", "aiming", "triggers", "remap", "tests"][page];
if (frames < (page == 4 ? 8 : 103) + (os_browser == browser_not_a_browser ? 0 : 90)) exit; // in a browser the picture is taken from outside, a little later
frames = 0;
turn++;
if (turn < array_length(order)) { open_page(order[turn]); exit; }
var _t = global.gt_state, _text = $"GMSDLGamepad {sdl_gamepad_get_version()}, SDL {sdl_gamepad_get_sdl_version()}, on os {os_type}, browser {os_browser}\n", _result = _t.failed == 0 && _t.passed > 1000 ? "PASS" : "FAIL";
for (var _i = 0; _i < array_length(_t.lines); _i++) _text += _t.lines[_i] + "\n";
_text += $"{_t.passed} passed, {_t.failed} failed\nRESULT={_result}\n";
show_debug_message($"GSG: {_t.passed} passed, {_t.failed} failed RESULT={_result}");
turn = 0;
autotest = false;
if (os_browser == browser_not_a_browser)
{
    var _f = file_text_open_write("gmsdlgamepad_autotest_log.txt");
    file_text_write_string(_f, _text);
    file_text_close(_f);
    if (environment_get_variable("GMSDLGAMEPAD_GLYPHS") != "") demo_write_glyphs("gmsdlgamepad_glyphs.txt"); // for docs/GLYPHS.md
    game_end();
}
