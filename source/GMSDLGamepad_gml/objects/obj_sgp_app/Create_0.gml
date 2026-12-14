/// The demo's controller: opens the extension, shows one page at a time, and runs the autotest
names = ["F1 Controllers", "F2 Gyro aiming", "F3 Triggers", "F4 Remap", "F5 Tests"];
page = -1;
scene = undefined;
pad = 0;             // the controller in use
keyboard_pad = undefined;
news = [];           // what happened, for the lower left corner
draw_set_font(-1);
display_set_gui_size(DEMO_W, DEMO_H);
if (os_browser == browser_not_a_browser && os_type != os_android && os_type != os_ios) window_set_size(DEMO_W, DEMO_H);

// Unattended run: GMSDLGAMEPAD_AUTOTEST=1, the argument -autotest, or ?autotest=1 in a browser. Tests, then pictures of every
// page, then the log file, and the game ends
autotest = DEMO_AUTOTEST || (os_browser == browser_not_a_browser && environment_get_variable("GMSDLGAMEPAD_AUTOTEST") != "");
for (var _i = 0; _i <= parameter_count(); _i++) if (string_pos("autotest", parameter_string(_i)) > 0) autotest = true;
order = [4, 0, 1, 2, 3];
turn = -1;
frames = 0;
shot = "";

/// Opens the extension for the demo. The tests open it for themselves
open_gamepads = function()
{
    var _o = new SdlGamepadOptions();
    _o.device_gyro = true; // a phone in a grip
    sdl_gamepad_init(_o, function(_event)
    {
        var _what = ["connected", "disconnected", "has a new mapping", $"battery {_event.value}%", $"is player {_event.slot + 1} now"];
        array_insert(news, 0, $"{_event.name} {_what[_event.type]}");
        if (array_length(news) > 4) array_pop(news);
        if (_event.type == SdlGamepadEventType.Connected && !sdl_gamepad_is_connected(pad)) pad = _event.pad;
    });
    if (file_exists(DEMO_MAPPINGS)) sdl_gamepad_load_mappings(DEMO_MAPPINGS);
};

open_page = function(_page)
{
    if (scene != undefined && variable_struct_exists(scene, "clean")) scene.clean(pad);
    if (page == 4) { open_gamepads(); keyboard_pad = undefined; pad = 0; }
    scene = undefined;
    page = _page;
    switch (_page)
    {
        case 0: scene = new DemoTester(); break;
        case 1: scene = new DemoAiming(); break;
        case 2: scene = new DemoTriggers(); break;
        case 3: scene = new DemoRemap(); break;
        case 4: if (!variable_global_exists("gt_state") || global.gt_state.done) gt_start(); break;
    }
};

if (autotest) exception_unhandled_handler(function(_e)
{
    show_debug_message($"GSG: exception {_e.longMessage}");
    if (os_browser == browser_not_a_browser)
    {
        var _f = file_text_open_write("gmsdlgamepad_autotest_log.txt");
        if (variable_global_exists("gt_state")) for (var _i = 0; _i < array_length(global.gt_state.lines); _i++) file_text_write_string(_f, global.gt_state.lines[_i] + "\n");
        file_text_write_string(_f, $"{_e.longMessage}\nRESULT=FAIL\n");
        file_text_close(_f);
    }
    return 1;
});
else
{
    open_gamepads();
    open_page(0);
}
