# Labels and glyph names

What `sdl_gamepad_type_label` and `sdl_gamepad_type_glyph` give for every kind of controller and `SdlGamepadButton`
(`sdl_gamepad_button_label` and `sdl_gamepad_button_glyph` give the same for a connected one, unless its own mapping says that its
letters are printed elsewhere). Name your pictures like the glyphs and draw them with `asset_get_index`. No pictures are included.

`tools/glyphs.py` wrote this file.

Sticks: `sdl_gamepad_axis_glyph` gives `<family>_left_stick` and `<family>_right_stick` (GameCube: `gamecube_c_stick`, a sideways
Joy-Con: `joycon_left_stick` / `joycon_right_stick`), the triggers as in the tables.

## Unknown

| Button | Label | Glyph |
|---|---|---|
| `South` | A | `xbox_a` |
| `East` | B | `xbox_b` |
| `West` | X | `xbox_x` |
| `North` | Y | `xbox_y` |
| `Back` | Back | `xbox_back` |
| `Guide` | Guide | `xbox_guide` |
| `Start` | Start | `xbox_start` |
| `LeftStick` | LS | `xbox_ls` |
| `RightStick` | RS | `xbox_rs` |
| `LeftShoulder` | LB | `xbox_lb` |
| `RightShoulder` | RB | `xbox_rb` |
| `DpadUp` | D-pad up | `xbox_dpad_up` |
| `DpadDown` | D-pad down | `xbox_dpad_down` |
| `DpadLeft` | D-pad left | `xbox_dpad_left` |
| `DpadRight` | D-pad right | `xbox_dpad_right` |
| `Misc1` | Share | `xbox_share` |
| `RightPaddle1` | P1 | `xbox_p1` |
| `LeftPaddle1` | P3 | `xbox_p3` |
| `RightPaddle2` | P2 | `xbox_p2` |
| `LeftPaddle2` | P4 | `xbox_p4` |
| `Touchpad` | Touchpad | `xbox_touchpad` |
| `Misc2` | Extra 2 | `xbox_extra_2` |
| `Misc3` | Extra 3 | `xbox_extra_3` |
| `Misc4` | Extra 4 | `xbox_extra_4` |
| `Misc5` | Extra 5 | `xbox_extra_5` |
| `Misc6` | Extra 6 | `xbox_extra_6` |
| `LeftTrigger` | LT | `xbox_lt` |
| `RightTrigger` | RT | `xbox_rt` |

## Controller

| Button | Label | Glyph |
|---|---|---|
| `South` | A | `xbox_a` |
| `East` | B | `xbox_b` |
| `West` | X | `xbox_x` |
| `North` | Y | `xbox_y` |
| `Back` | Back | `xbox_back` |
| `Guide` | Guide | `xbox_guide` |
| `Start` | Start | `xbox_start` |
| `LeftStick` | LS | `xbox_ls` |
| `RightStick` | RS | `xbox_rs` |
| `LeftShoulder` | LB | `xbox_lb` |
| `RightShoulder` | RB | `xbox_rb` |
| `DpadUp` | D-pad up | `xbox_dpad_up` |
| `DpadDown` | D-pad down | `xbox_dpad_down` |
| `DpadLeft` | D-pad left | `xbox_dpad_left` |
| `DpadRight` | D-pad right | `xbox_dpad_right` |
| `Misc1` | Share | `xbox_share` |
| `RightPaddle1` | P1 | `xbox_p1` |
| `LeftPaddle1` | P3 | `xbox_p3` |
| `RightPaddle2` | P2 | `xbox_p2` |
| `LeftPaddle2` | P4 | `xbox_p4` |
| `Touchpad` | Touchpad | `xbox_touchpad` |
| `Misc2` | Extra 2 | `xbox_extra_2` |
| `Misc3` | Extra 3 | `xbox_extra_3` |
| `Misc4` | Extra 4 | `xbox_extra_4` |
| `Misc5` | Extra 5 | `xbox_extra_5` |
| `Misc6` | Extra 6 | `xbox_extra_6` |
| `LeftTrigger` | LT | `xbox_lt` |
| `RightTrigger` | RT | `xbox_rt` |

## Xbox 360

| Button | Label | Glyph |
|---|---|---|
| `South` | A | `xbox360_a` |
| `East` | B | `xbox360_b` |
| `West` | X | `xbox360_x` |
| `North` | Y | `xbox360_y` |
| `Back` | Back | `xbox360_back` |
| `Guide` | Guide | `xbox360_guide` |
| `Start` | Start | `xbox360_start` |
| `LeftStick` | LS | `xbox360_ls` |
| `RightStick` | RS | `xbox360_rs` |
| `LeftShoulder` | LB | `xbox360_lb` |
| `RightShoulder` | RB | `xbox360_rb` |
| `DpadUp` | D-pad up | `xbox360_dpad_up` |
| `DpadDown` | D-pad down | `xbox360_dpad_down` |
| `DpadLeft` | D-pad left | `xbox360_dpad_left` |
| `DpadRight` | D-pad right | `xbox360_dpad_right` |
| `Misc1` | Share | `xbox360_share` |
| `RightPaddle1` | P1 | `xbox360_p1` |
| `LeftPaddle1` | P3 | `xbox360_p3` |
| `RightPaddle2` | P2 | `xbox360_p2` |
| `LeftPaddle2` | P4 | `xbox360_p4` |
| `Touchpad` | Touchpad | `xbox360_touchpad` |
| `Misc2` | Extra 2 | `xbox360_extra_2` |
| `Misc3` | Extra 3 | `xbox360_extra_3` |
| `Misc4` | Extra 4 | `xbox360_extra_4` |
| `Misc5` | Extra 5 | `xbox360_extra_5` |
| `Misc6` | Extra 6 | `xbox360_extra_6` |
| `LeftTrigger` | LT | `xbox360_lt` |
| `RightTrigger` | RT | `xbox360_rt` |

## Xbox

| Button | Label | Glyph |
|---|---|---|
| `South` | A | `xbox_a` |
| `East` | B | `xbox_b` |
| `West` | X | `xbox_x` |
| `North` | Y | `xbox_y` |
| `Back` | View | `xbox_view` |
| `Guide` | Xbox | `xbox_xbox` |
| `Start` | Menu | `xbox_menu` |
| `LeftStick` | LS | `xbox_ls` |
| `RightStick` | RS | `xbox_rs` |
| `LeftShoulder` | LB | `xbox_lb` |
| `RightShoulder` | RB | `xbox_rb` |
| `DpadUp` | D-pad up | `xbox_dpad_up` |
| `DpadDown` | D-pad down | `xbox_dpad_down` |
| `DpadLeft` | D-pad left | `xbox_dpad_left` |
| `DpadRight` | D-pad right | `xbox_dpad_right` |
| `Misc1` | Share | `xbox_share` |
| `RightPaddle1` | P1 | `xbox_p1` |
| `LeftPaddle1` | P3 | `xbox_p3` |
| `RightPaddle2` | P2 | `xbox_p2` |
| `LeftPaddle2` | P4 | `xbox_p4` |
| `Touchpad` | Touchpad | `xbox_touchpad` |
| `Misc2` | Extra 2 | `xbox_extra_2` |
| `Misc3` | Extra 3 | `xbox_extra_3` |
| `Misc4` | Extra 4 | `xbox_extra_4` |
| `Misc5` | Extra 5 | `xbox_extra_5` |
| `Misc6` | Extra 6 | `xbox_extra_6` |
| `LeftTrigger` | LT | `xbox_lt` |
| `RightTrigger` | RT | `xbox_rt` |

## PlayStation 3

| Button | Label | Glyph |
|---|---|---|
| `South` | Cross | `ps3_cross` |
| `East` | Circle | `ps3_circle` |
| `West` | Square | `ps3_square` |
| `North` | Triangle | `ps3_triangle` |
| `Back` | Select | `ps3_select` |
| `Guide` | PS | `ps3_ps` |
| `Start` | Start | `ps3_start` |
| `LeftStick` | L3 | `ps3_l3` |
| `RightStick` | R3 | `ps3_r3` |
| `LeftShoulder` | L1 | `ps3_l1` |
| `RightShoulder` | R1 | `ps3_r1` |
| `DpadUp` | D-pad up | `ps3_dpad_up` |
| `DpadDown` | D-pad down | `ps3_dpad_down` |
| `DpadLeft` | D-pad left | `ps3_dpad_left` |
| `DpadRight` | D-pad right | `ps3_dpad_right` |
| `Misc1` | Share | `ps3_share` |
| `RightPaddle1` | P1 | `ps3_p1` |
| `LeftPaddle1` | P3 | `ps3_p3` |
| `RightPaddle2` | P2 | `ps3_p2` |
| `LeftPaddle2` | P4 | `ps3_p4` |
| `Touchpad` | Touchpad | `ps3_touchpad` |
| `Misc2` | Extra 2 | `ps3_extra_2` |
| `Misc3` | Extra 3 | `ps3_extra_3` |
| `Misc4` | Extra 4 | `ps3_extra_4` |
| `Misc5` | Extra 5 | `ps3_extra_5` |
| `Misc6` | Extra 6 | `ps3_extra_6` |
| `LeftTrigger` | L2 | `ps3_l2` |
| `RightTrigger` | R2 | `ps3_r2` |

## PlayStation 4

| Button | Label | Glyph |
|---|---|---|
| `South` | Cross | `ps4_cross` |
| `East` | Circle | `ps4_circle` |
| `West` | Square | `ps4_square` |
| `North` | Triangle | `ps4_triangle` |
| `Back` | Share | `ps4_share` |
| `Guide` | PS | `ps4_ps` |
| `Start` | Options | `ps4_options` |
| `LeftStick` | L3 | `ps4_l3` |
| `RightStick` | R3 | `ps4_r3` |
| `LeftShoulder` | L1 | `ps4_l1` |
| `RightShoulder` | R1 | `ps4_r1` |
| `DpadUp` | D-pad up | `ps4_dpad_up` |
| `DpadDown` | D-pad down | `ps4_dpad_down` |
| `DpadLeft` | D-pad left | `ps4_dpad_left` |
| `DpadRight` | D-pad right | `ps4_dpad_right` |
| `Misc1` | Share | `ps4_share` |
| `RightPaddle1` | P1 | `ps4_p1` |
| `LeftPaddle1` | P3 | `ps4_p3` |
| `RightPaddle2` | P2 | `ps4_p2` |
| `LeftPaddle2` | P4 | `ps4_p4` |
| `Touchpad` | Touchpad | `ps4_touchpad` |
| `Misc2` | Extra 2 | `ps4_extra_2` |
| `Misc3` | Extra 3 | `ps4_extra_3` |
| `Misc4` | Extra 4 | `ps4_extra_4` |
| `Misc5` | Extra 5 | `ps4_extra_5` |
| `Misc6` | Extra 6 | `ps4_extra_6` |
| `LeftTrigger` | L2 | `ps4_l2` |
| `RightTrigger` | R2 | `ps4_r2` |

## PlayStation 5

| Button | Label | Glyph |
|---|---|---|
| `South` | Cross | `ps5_cross` |
| `East` | Circle | `ps5_circle` |
| `West` | Square | `ps5_square` |
| `North` | Triangle | `ps5_triangle` |
| `Back` | Create | `ps5_create` |
| `Guide` | PS | `ps5_ps` |
| `Start` | Options | `ps5_options` |
| `LeftStick` | L3 | `ps5_l3` |
| `RightStick` | R3 | `ps5_r3` |
| `LeftShoulder` | L1 | `ps5_l1` |
| `RightShoulder` | R1 | `ps5_r1` |
| `DpadUp` | D-pad up | `ps5_dpad_up` |
| `DpadDown` | D-pad down | `ps5_dpad_down` |
| `DpadLeft` | D-pad left | `ps5_dpad_left` |
| `DpadRight` | D-pad right | `ps5_dpad_right` |
| `Misc1` | Microphone | `ps5_microphone` |
| `RightPaddle1` | Right paddle | `ps5_right_paddle` |
| `LeftPaddle1` | Left paddle | `ps5_left_paddle` |
| `RightPaddle2` | Right Fn | `ps5_right_fn` |
| `LeftPaddle2` | Left Fn | `ps5_left_fn` |
| `Touchpad` | Touchpad | `ps5_touchpad` |
| `Misc2` | Extra 2 | `ps5_extra_2` |
| `Misc3` | Extra 3 | `ps5_extra_3` |
| `Misc4` | Extra 4 | `ps5_extra_4` |
| `Misc5` | Extra 5 | `ps5_extra_5` |
| `Misc6` | Extra 6 | `ps5_extra_6` |
| `LeftTrigger` | L2 | `ps5_l2` |
| `RightTrigger` | R2 | `ps5_r2` |

## Switch Pro

| Button | Label | Glyph |
|---|---|---|
| `South` | B | `switch_b` |
| `East` | A | `switch_a` |
| `West` | Y | `switch_y` |
| `North` | X | `switch_x` |
| `Back` | Minus | `switch_minus` |
| `Guide` | Home | `switch_home` |
| `Start` | Plus | `switch_plus` |
| `LeftStick` | Left stick click | `switch_left_stick_click` |
| `RightStick` | Right stick click | `switch_right_stick_click` |
| `LeftShoulder` | L | `switch_l` |
| `RightShoulder` | R | `switch_r` |
| `DpadUp` | D-pad up | `switch_dpad_up` |
| `DpadDown` | D-pad down | `switch_dpad_down` |
| `DpadLeft` | D-pad left | `switch_dpad_left` |
| `DpadRight` | D-pad right | `switch_dpad_right` |
| `Misc1` | Capture | `switch_capture` |
| `RightPaddle1` | Right SR | `switch_right_sr` |
| `LeftPaddle1` | Left SL | `switch_left_sl` |
| `RightPaddle2` | Right SL | `switch_right_sl` |
| `LeftPaddle2` | Left SR | `switch_left_sr` |
| `Touchpad` | Touchpad | `switch_touchpad` |
| `Misc2` | Extra 2 | `switch_extra_2` |
| `Misc3` | Extra 3 | `switch_extra_3` |
| `Misc4` | Extra 4 | `switch_extra_4` |
| `Misc5` | Extra 5 | `switch_extra_5` |
| `Misc6` | Extra 6 | `switch_extra_6` |
| `LeftTrigger` | ZL | `switch_zl` |
| `RightTrigger` | ZR | `switch_zr` |

## Joy-Con (left)

| Button | Label | Glyph |
|---|---|---|
| `South` | Left | `joycon_left_left` |
| `East` | Down | `joycon_left_down` |
| `West` | Up | `joycon_left_up` |
| `North` | Right | `joycon_left_right` |
| `Guide` | Capture | `joycon_left_capture` |
| `Start` | Minus | `joycon_left_minus` |
| `LeftStick` | Stick click | `joycon_left_stick_click` |
| `LeftShoulder` | SL | `joycon_left_sl` |
| `RightShoulder` | SR | `joycon_left_sr` |
| `LeftPaddle1` | L | `joycon_left_l` |
| `LeftPaddle2` | ZL | `joycon_left_zl` |

## Joy-Con (right)

| Button | Label | Glyph |
|---|---|---|
| `South` | A | `joycon_right_a` |
| `East` | X | `joycon_right_x` |
| `West` | B | `joycon_right_b` |
| `North` | Y | `joycon_right_y` |
| `Guide` | Home | `joycon_right_home` |
| `Start` | Plus | `joycon_right_plus` |
| `LeftStick` | Stick click | `joycon_right_stick_click` |
| `LeftShoulder` | SL | `joycon_right_sl` |
| `RightShoulder` | SR | `joycon_right_sr` |
| `RightPaddle1` | R | `joycon_right_r` |
| `RightPaddle2` | ZR | `joycon_right_zr` |

## Joy-Con pair

| Button | Label | Glyph |
|---|---|---|
| `South` | B | `switch_b` |
| `East` | A | `switch_a` |
| `West` | Y | `switch_y` |
| `North` | X | `switch_x` |
| `Back` | Minus | `switch_minus` |
| `Guide` | Home | `switch_home` |
| `Start` | Plus | `switch_plus` |
| `LeftStick` | Left stick click | `switch_left_stick_click` |
| `RightStick` | Right stick click | `switch_right_stick_click` |
| `LeftShoulder` | L | `switch_l` |
| `RightShoulder` | R | `switch_r` |
| `DpadUp` | D-pad up | `switch_dpad_up` |
| `DpadDown` | D-pad down | `switch_dpad_down` |
| `DpadLeft` | D-pad left | `switch_dpad_left` |
| `DpadRight` | D-pad right | `switch_dpad_right` |
| `Misc1` | Capture | `switch_capture` |
| `RightPaddle1` | Right SR | `switch_right_sr` |
| `LeftPaddle1` | Left SL | `switch_left_sl` |
| `RightPaddle2` | Right SL | `switch_right_sl` |
| `LeftPaddle2` | Left SR | `switch_left_sr` |
| `Touchpad` | Touchpad | `switch_touchpad` |
| `Misc2` | Extra 2 | `switch_extra_2` |
| `Misc3` | Extra 3 | `switch_extra_3` |
| `Misc4` | Extra 4 | `switch_extra_4` |
| `Misc5` | Extra 5 | `switch_extra_5` |
| `Misc6` | Extra 6 | `switch_extra_6` |
| `LeftTrigger` | ZL | `switch_zl` |
| `RightTrigger` | ZR | `switch_zr` |

## GameCube

| Button | Label | Glyph |
|---|---|---|
| `South` | A | `gamecube_a` |
| `East` | X | `gamecube_x` |
| `West` | B | `gamecube_b` |
| `North` | Y | `gamecube_y` |
| `Back` | Back | `gamecube_back` |
| `Guide` | Guide | `gamecube_guide` |
| `Start` | Start | `gamecube_start` |
| `LeftStick` | LS | `gamecube_ls` |
| `RightStick` | RS | `gamecube_rs` |
| `RightShoulder` | Z | `gamecube_z` |
| `DpadUp` | D-pad up | `gamecube_dpad_up` |
| `DpadDown` | D-pad down | `gamecube_dpad_down` |
| `DpadLeft` | D-pad left | `gamecube_dpad_left` |
| `DpadRight` | D-pad right | `gamecube_dpad_right` |
| `Misc1` | Share | `gamecube_share` |
| `RightPaddle1` | P1 | `gamecube_p1` |
| `LeftPaddle1` | P3 | `gamecube_p3` |
| `RightPaddle2` | P2 | `gamecube_p2` |
| `LeftPaddle2` | P4 | `gamecube_p4` |
| `Touchpad` | Touchpad | `gamecube_touchpad` |
| `Misc2` | Extra 2 | `gamecube_extra_2` |
| `Misc3` | L click | `gamecube_l_click` |
| `Misc4` | R click | `gamecube_r_click` |
| `Misc5` | Extra 5 | `gamecube_extra_5` |
| `Misc6` | Extra 6 | `gamecube_extra_6` |
| `LeftTrigger` | L | `gamecube_l` |
| `RightTrigger` | R | `gamecube_r` |

## Steam

| Button | Label | Glyph |
|---|---|---|
| `South` | A | `steam_a` |
| `East` | B | `steam_b` |
| `West` | X | `steam_x` |
| `North` | Y | `steam_y` |
| `Back` | View | `steam_view` |
| `Guide` | Steam | `steam_steam` |
| `Start` | Menu | `steam_menu` |
| `LeftStick` | L3 | `steam_l3` |
| `RightStick` | R3 | `steam_r3` |
| `LeftShoulder` | L1 | `steam_l1` |
| `RightShoulder` | R1 | `steam_r1` |
| `DpadUp` | D-pad up | `steam_dpad_up` |
| `DpadDown` | D-pad down | `steam_dpad_down` |
| `DpadLeft` | D-pad left | `steam_dpad_left` |
| `DpadRight` | D-pad right | `steam_dpad_right` |
| `Misc1` | Quick access | `steam_quick_access` |
| `RightPaddle1` | R4 | `steam_r4` |
| `LeftPaddle1` | L4 | `steam_l4` |
| `RightPaddle2` | R5 | `steam_r5` |
| `LeftPaddle2` | L5 | `steam_l5` |
| `Touchpad` | Touchpad | `steam_touchpad` |
| `Misc2` | Extra 2 | `steam_extra_2` |
| `Misc3` | Extra 3 | `steam_extra_3` |
| `Misc4` | Extra 4 | `steam_extra_4` |
| `Misc5` | Extra 5 | `steam_extra_5` |
| `Misc6` | Extra 6 | `steam_extra_6` |
| `LeftTrigger` | L2 | `steam_l2` |
| `RightTrigger` | R2 | `steam_r2` |
