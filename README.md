# GMSDLGamepad

SDL 3's controller support for GameMaker (`sdl_gamepad_*`): gyro and gyro aiming, touchpads, DualSense trigger effects, trigger
rumble, light bar and player lights, battery level, paddles, Joy-Con pairs, the right button names for each controller, remapping,
player slots, and force feedback wheels. [SDL](https://github.com/libsdl-org/SDL) 3.4.22 is inside (only its controller parts: no
window, no video, no sound); it knows a few hundred models by itself.

GameMaker 2024.14, extgen. Windows x64, macOS (Apple silicon and Intel), Linux x64, Android 6 and later (arm64-v8a, armeabi-v7a,
x86_64), iOS 15 and later, HTML5.

## When to use it

**A good choice for:**

- Gyro aiming, DualSense trigger effects, lights, touchpads and battery level of modern controllers.
- Games with several players: each keeps their place when a controller is unplugged, and Joy-Cons work as pairs or alone.
- Force feedback wheels on Windows, Mac and Linux.

**Better with something else:**

- Only buttons and sticks: GameMaker's own gamepad functions do that on every platform with no extension.
- Games that already use gamepad functions or an input library: don't read the same controllers with both.
- A release without your own tests: we used virtual controllers only, and no real one has been connected yet.

## When you need it

GameMaker's own `gamepad_*` functions do buttons, sticks, hats, mappings and connection events on every platform. For a game that
needs no more than that, they are enough. This is what they lack (GameMaker's manual, checked on 2026-12-12, runtime 2024.14.4.268):

| | `gamepad_*` | GMSDLGamepad |
|---|---|---|
| Gyro, accelerometer | on PS4 and PS5 only | every controller that has them; calibrated, in degrees and metres per second squared |
| Gyro aiming, flick stick | - | yes |
| Rumble | Windows (XInput controllers only), PlayStation, Xbox | all platforms, also PlayStation and Switch controllers |
| Trigger rumble, DualSense trigger effects | - | yes |
| Light | light of PlayStation controllers | light bar, player lights, microphone light |
| Battery | - | percent and charging, with an event |
| Touchpad | pressing it | fingers with position, plus pressing it |
| Type and button names | a description text | 12 kinds, "A" or "Cross", names for your pictures |
| Joy-Cons | - | a pair as one controller, or two small ones |
| Players | device numbers | slots that survive unplugging, "press to join" |
| Force feedback wheels | - | yes |
| Virtual controllers | - | yes, for touch controls, bots and tests |

## Start

```gml
// Create event of one persistent object
var _options = new SdlGamepadOptions();
_options.slots = 4;
sdl_gamepad_init(_options, function(_event)
{
    switch (_event.type)
    {
        case SdlGamepadEventType.Connected:    show_debug_message($"player {_event.slot}: {_event.name}"); break;
        case SdlGamepadEventType.Disconnected: show_debug_message($"player {_event.slot} lost the controller"); break;
    }
});

// Begin Step event of the same object: once per step
sdl_gamepad_update();

// Step event of the player
var _pad = sdl_gamepad_in_slot(0); // 0 = nobody there, and everything below then gives 0 or false
hspeed = sdl_gamepad_axis(_pad, SdlGamepadAxis.LeftX) * 6;
if (sdl_gamepad_button_pressed(_pad, SdlGamepadButton.South)) jump();

// Draw GUI event
draw_text(20, 20, $"{sdl_gamepad_button_label(_pad, SdlGamepadButton.South)}: jump"); // "A: jump", "Cross: jump", "B: jump"
```

Copy the extension `GMSDLGamepad` and the scripts `GMSDLGamepad_API`, `GMSDLGamepad_Tools` and `ExtensionCore_api` (with the
extension `ExtensionCore`, if the project doesn't have it yet) into your project.

- A controller, or **pad**, is a number above 0 that is never used twice. A **slot** is a player. Keep the slot, ask for its pad
  in every step.
- `SdlGamepadButton.South` is a **place**: the lower of the four buttons, whatever is printed on it.
  `sdl_gamepad_get_confirm_button` gives the one that means "yes" (East on Nintendo's controllers).
- Functions that change something return a `SdlGamepadError`, 0 if it worked. `sdl_gamepad_last_error()` says what went wrong.
- `sdl_gamepad_get_state` gives all buttons and axes in one call. On Android use it instead of many single calls.

Every function is described in [spec.gmidl](source/GMSDLGamepad_gml/extensions/GMSDLGamepad/source/spec.gmidl).

## Double input

Two programs can read the same controller, and so can two libraries in one game. What happens, and what to do:

**GameMaker's `gamepad_*`.** GameMaker opens the controllers only if the project contains at least one `gamepad_*` function or
action, anywhere. So: **use one or the other in a project, not both.** Then nothing is read twice. Also search libraries you have
imported (input libraries usually use `gamepad_*`). The extension itself uses none.

If both must be there, for example while an old game is being changed:

- *Reading twice does no harm by itself.* Trouble starts when one press does two things, so let each action listen to one side.
  `demo_find_gm_device` in the demo's scripts finds GameMaker's device number for a pad, by make and model.
- *Lights and rumble can clash*: the last one to send wins. Don't call `gamepad_set_vibration` or `gamepad_set_colour`.
- *Android*: while the extension runs, GameMaker gets nothing from controllers, not even the back key that some of their buttons
  send (`SdlGamepadOptions.exclusive`, on by default; `sdl_gamepad_set_exclusive` at any time).
- *HTML5*: keys are not involved; both only read the browser's list.

**Steam Input.** With Steam Input on, Steam hides the real controller from the game and shows an Xbox one in its place; SDL follows
Steam's list of hidden controllers, so there is one pad, not two. `SdlGamepadInfo.steam` is true for it. Such a pad has no gyro,
touchpad or trigger effects: for those the player has to turn Steam Input off for the game, or the game uses Steam's own API.
Not tested here: it needs Steam and a controller.

**GMHID and other extensions with hidapi.** The HIDAPI inside this library is invisible from outside, as are all of SDL's names, so
the two can be in one game. Don't open the same controller with both: on Windows and macOS both get the reports, and what they
send gets mixed. `SdlGamepadOptions.direct = false` keeps this extension away from direct HID access, at a price: PlayStation and
Switch controllers then lose gyro, lights, trigger effects and touchpad.

## What works where

| | Windows | macOS | Linux | Android | iOS | HTML5 |
|---|---|---|---|---|---|---|
| Buttons, sticks, types, names, remapping, slots | yes | yes | yes | yes | yes | yes (1) |
| Rumble | yes | yes | yes | yes (2) | yes | Chrome, Edge, Safari |
| Trigger rumble | yes | yes | yes | - | yes | Chrome, Edge |
| Gyro, accelerometer | yes | yes | yes | yes (2) | yes | - |
| Touchpad fingers | yes | yes | yes | (3) | yes | - |
| Light bar, player lights | yes | yes | yes | (3) | light bar | - |
| DualSense trigger effects | yes | yes | yes | (3) | - | - |
| Battery | yes | yes | yes | yes | yes | - |
| Force feedback wheels | yes | yes | yes | - | - | - |
| The device's own gyro (`device_gyro`) | yes | - | - | yes | yes | - |

This is what SDL's code for each platform supports. [What was tested](#tested) is less.

1. Browsers show a controller only after a button was pressed on it, only on https or localhost, and in a frame of another site only
   if that site allows it (`allow="gamepad"`). Controllers the browser doesn't know (`mapping` is not `"standard"`) are there
   without a mapping: `sdl_gamepad_raw_*`, `sdl_gamepad_capture` and `sdl_gamepad_bind` work. The library adds about 129 KB (gzipped).
2. What Android itself offers for the controller: rumble and sensors from Android 12 on, mostly.
3. Only for controllers on a USB cable with `SdlGamepadOptions.android_usb`: Android asks the player for permission.

**Linux:** for gyro, lights and trigger effects the player must be allowed to open the controller (`/dev/hidraw*`). Steam's
installer sets that up (`steam-devices` on Debian and Ubuntu); without it the basic functions work.

**Android:** the extension adds the permission `VIBRATE`, which asks the player nothing.

## Features

### Rumble, lights

```gml
sdl_gamepad_rumble(_pad, 0.8, 0.3, 0.25);          // heavy motor, light motor, seconds (0 = until told otherwise)
sdl_gamepad_rumble_triggers(_pad, 0, 1, 0.1);      // Xbox One and Series
sdl_gamepad_set_light(_pad, c_aqua);
```

They answer `SdlGamepadError.Unsupported` where the controller can't; ask first with
`sdl_gamepad_can(_pad, SdlGamepadCapability.Rumble)`.

### DualSense triggers

Places go from 0 (released) to 9 (pulled), strengths from 0 to 8. An effect stays until another one comes.

```gml
sdl_gamepad_trigger_weapon(_pad, SdlGamepadSide.Right, 3, 6, 8);     // resists, then gives way: a gun
sdl_gamepad_trigger_feedback(_pad, SdlGamepadSide.Left, 2, 5);       // a brake
sdl_gamepad_trigger_vibration(_pad, SdlGamepadSide.Right, 1, 6, 12); // a machine gun, 12 times per second
sdl_gamepad_trigger_off(_pad, SdlGamepadSide.Both);
```

### Gyro aiming

```gml
// Create
var _aim = new SdlGamepadAimSettings();
_aim.sensitivity = 3;              // the view turns 3 degrees for 1 of the controller
sdl_gamepad_aim_set(_pad, _aim);

// Step
if (sdl_gamepad_axis(_pad, SdlGamepadAxis.LeftTrigger) > 0.3) // only while aiming, or always, with a button that stops it
{
    var _turn = sdl_gamepad_aim(_pad);
    camera_yaw += _turn.x;         // + = look right
    camera_pitch += _turn.y;       // + = look down
}
camera_yaw += sdl_gamepad_flick_stick(_pad, SdlGamepadSide.Right, 0.1);
```

- The numbers are real degrees, every reading of the gyro between two steps is counted, so the frame rate doesn't matter.
- `SdlGamepadAimSettings.space`: with `Player` (the default) turning and leaning both work, however the controller is held.
- **Calibration** runs by itself each time the controller lies still for a second. For a menu entry "put the controller on the
  table" use `sdl_gamepad_calibrate(_pad, 3, callback)`, save the offsets and give them back with `sdl_gamepad_set_gyro_offset`.
- `sdl_gamepad_get_motion` has the raw rates, gravity, the attitude as angles and as a quaternion. Yaw drifts slowly: no controller
  knows where north is. `sdl_gamepad_motion_reset` sets it to 0.

Axes, with the controller flat on a table: x to the right, y up, z towards the player.

### Joy-Cons

A left and a right one become one controller (`SdlGamepadType.JoyConPair`) with two gyros (`SdlGamepadMotion.LeftJoyCon`,
`RightJoyCon`). With `joycon_pairs = false` each is a controller of its own, held sideways, or upright with
`joycon_upright = true`.

### Remapping

A mapping says which part of a controller is which button. It belongs to the model.

```gml
sdl_gamepad_capture(_pad, 10, function(_result)      // waits for the player to press something
{
    if (_result.success) sdl_gamepad_bind(_result.pad, "a", _result.source);
    var _file = file_text_open_write("mappings.txt");
    file_text_write_string(_file, sdl_gamepad_export_mappings());
    file_text_close(_file);
});
sdl_gamepad_load_mappings("mappings.txt");           // next time, after sdl_gamepad_init
```

For unknown makes there is the community's list, [SDL_GameControllerDB](https://github.com/mdqinc/SDL_GameControllerDB) (zlib
licence): add its `gamecontrollerdb.txt` to the Included Files and load it the same way. It isn't included here. Lines for other
platforms are skipped.

### Names and pictures

`sdl_gamepad_button_label` gives what is printed on the button, in English. `sdl_gamepad_button_glyph` gives a name such as
`ps5_cross` for your own sprites: the list is in [docs/GLYPHS.md](docs/GLYPHS.md).

### Wheels

```gml
if (sdl_gamepad_can(_pad, SdlGamepadCapability.ForceFeedback))
{
    var _force = new SdlGamepadForceSettings();
    _force.strength = 0.6;
    _force.length = 0; // until stopped
    spring = sdl_gamepad_force_create(_pad, SdlGamepadForce.Spring, _force);
    sdl_gamepad_force_run(_pad, spring, 1);
}
```

Wheels usually have no mapping: read them with `sdl_gamepad_raw_axis` and `sdl_gamepad_raw_button`.

### Virtual controllers

`sdl_gamepad_virtual_create` makes a controller that the rest of the game takes for a real one. Set it from touch buttons, a replay or
a bot; `sdl_gamepad_virtual_get_output` says what rumble and lights the game sent to it.

## Demo

![Controller tester](docs/screenshots/controllers.png)

Five pages (F1 to F5, or click): a controller tester with rumble, lights and calibration, gyro aiming at targets, the trigger
effects, a remapping page, and the tests. **V** turns the keyboard into a DualSense, so all of it can be tried without one: WASD and IJKL are the
sticks, Q and E the triggers, space is Cross.

## Tested

On 2026-12-12, with runtime 2024.14.4.268. **No real controller has been connected to any of them yet**:
[docs/HARDWARE_CHECKLIST.md](docs/HARDWARE_CHECKLIST.md) says what to try with one.

| | Autotest (passed / failed) | How |
|---|---|---|
| Windows 11 x64 | 2,073 / 0 | SDL's virtual controllers |
| macOS, Apple silicon | 2,071 / 0 | the same; the Intel half of the library is built, not run |
| Linux x64, Ubuntu 24.04 | 2,066 / 0 | the same |
| | 2,100 / 0 and 2,101 / 0 | plus a DualSense on USB and on Bluetooth, made with uhid: the kernel and SDL's PS5 driver take it for a real one. Rumble, lights, trigger effects, gyro, touchpad |
| | 2,130 / 0 | plus a force feedback wheel, made with uinput |
| Android 15 emulator, arm64 | 2,072 / 0 | virtual controllers; the demo's pages were not looked at. 32-bit ARM and x86_64 are built, not run |
| iOS 27 simulator, arm64 | 2,067 / 0 | virtual controllers |
| iPhone 13 (real phone) | 2,072 / 0 | virtual controllers, 2026-12-22; no real controller connected |
| Pixel 9, Android 17 (real phone) | 2,072 / 0 | virtual controllers, 2026-12-22; no real controller connected, the demo's pages were not looked at |
| HTML5, Edge | 2,095 / 0 | virtual controllers, and a stand-in for the browser's Gamepad API with a known and an unknown controller. Chrome, Firefox and Safari were not tried |

One check runs once per frame, so the totals differ a little from run to run. Not tested either: YYC builds, Steam Input, GameMaker's
`gamepad_*` and GMHID working on the same real controller, and everything in the Android column of the table above that needs a
controller.

## Building

Nothing has to be built to use the extension. `third_party/SDL` holds SDL's files unchanged
([tools/vendor_sdl.py](tools/vendor_sdl.py) picks them); what is cut off is replaced in `third_party/gmsdl_stubs.c`, and
`third_party/config` switches SDL's parts on and off.

| | |
|---|---|
| Windows | `tools/windows/sgp_build.ps1` (Visual Studio) |
| macOS | `tools/mac/sgp_run_mac.sh`: builds, and runs the autotest |
| Linux | `tools/linux/sgp_build.sh` (Ubuntu 22.04: needs glibc 2.35 or later when it runs) |
| Android | `tools/windows/sgp_android.ps1` (NDK 27) |
| iOS | `tools/mac/sgp_ios_build.sh`. Xcode 27 refuses the minimum of 11.0 in GameMaker's project: set iOS 15.0 in the game options, or pass `IPHONEOS_DEPLOYMENT_TARGET=15.0` |
| HTML5 | `tools/web/build_wasm.sh` (Emscripten), writes `GMSDLGamepad.js` |
| Wrappers from `spec.gmidl` | `tools/mac/extgen.sh`: extgen and then the patches it needs |

Autotest: start the demo with `GMSDLGAMEPAD_AUTOTEST=1` in its environment, or `?autotest=1` in a browser. It writes
`gmsdlgamepad_autotest_log.txt` and pictures of all pages into the save folder and ends. `tools/linux/run_virtual.sh` runs it on Linux
with a DualSense or a wheel that the system takes for real ones.

## Support

GMSDLGamepad is free, also in games that you sell (see the licence). If it helps your game, you can support Kaguva Games
on Ko-fi: https://ko-fi.com/kaguva. Tips pay for new extensions and test devices. They are never required.

## Licence

GMSDLGamepad: free to use, also in games you sell. Your game's credits must say "Uses GMSDLGamepad by Kaguva Games". See [LICENSE](LICENSE). SDL: zlib, see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). The bytes of the DualSense's trigger
effects follow the community's public descriptions of them; Sony has not published any. PlayStation, DualSense, Xbox, Nintendo Switch, Joy-Con
and Steam are trademarks of their owners, who have nothing to do with this project.
