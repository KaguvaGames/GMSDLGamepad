# What needs a real controller

The autotest works with virtual controllers. These checks need real ones; the demo is enough for all of them (F1 to F4).
Do the first block once per platform, the others with the controller they name.

## Any controller

- [ ] It appears when plugged in and when it was there before the start; it goes when pulled out, and gets its slot back.
- [ ] Type, name and the labels of all buttons are right. Every button and stick lights up in its place.
- [ ] Rumble: both motors, and it stops. Battery level (wireless).
- [ ] One press does one thing in a game that also has `gamepad_*` functions (Android: the back key doesn't close the game).
- [ ] Remap a button, start again: it is still remapped.
- [ ] Windows and macOS: the game in the background gets no input, or does, as you expect (`sdl_gamepad_set_hint`,
      `SDL_JOYSTICK_ALLOW_BACKGROUND_EVENTS`).

## DualSense, DualShock 4 (USB and Bluetooth)

- [ ] Gyro: turn it by exactly 90 degrees on a table; yaw says 90, give or take 2. Left is +, far edge up is +, leaning left is +.
- [ ] It drifts less than 1 degree per minute after lying still for two seconds.
- [ ] Both fingers on the touchpad, and pressing it.
- [ ] Light bar, player lights, microphone light. They go back to normal when the game ends.
- [ ] Every trigger effect on F3 feels as its name says, left and right.

## Xbox One, Series, Elite

- [ ] Trigger rumble. The share button, the paddles of an Elite.
- [ ] Windows: more than four controllers.

## Switch Pro, Joy-Cons

- [ ] Gyro directions as above. A press on A is `East`.
- [ ] Two Joy-Cons: one pair, with two gyros. `joycon_pairs = false`: two controllers, held sideways.

## Wheel with force feedback

- [ ] Spring, constant force to the right (direction 0) and to the left (180), shaking; all stop at the end.

## Others

- [ ] Steam Input on: one pad, `info.steam` is true. Off: gyro and touchpad are there.
- [ ] Android with `android_usb`: the question appears once, then gyro and lights of a DualSense on a cable work.
- [ ] An iPhone in a controller grip with `device_gyro`: the directions are right in both landscape positions.
- [ ] A browser: Chrome, Firefox and Safari with one controller each; rumble in Chrome and Safari.
