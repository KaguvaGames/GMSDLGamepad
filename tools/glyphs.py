"""docs/GLYPHS.md from the list the demo writes:  python tools/glyphs.py <gmsdlgamepad_glyphs.txt>
Get the list with an autotest run that has GMSDLGAMEPAD_GLYPHS=1 in its environment; it is in the game's save folder."""
import pathlib, re, sys
NAMES = """South East West North Back Guide Start LeftStick RightStick LeftShoulder RightShoulder DpadUp DpadDown DpadLeft DpadRight
Misc1 RightPaddle1 LeftPaddle1 RightPaddle2 LeftPaddle2 Touchpad Misc2 Misc3 Misc4 Misc5 Misc6 LeftTrigger RightTrigger""".split()
text = pathlib.Path(sys.argv[1]).read_text(encoding='utf-8')
text = re.sub(r'^\| (\d+) \|', lambda m: f'| `{NAMES[int(m[1])]}` |', text, flags=re.M)
head = """# Labels and glyph names

What `sdl_gamepad_type_label` and `sdl_gamepad_type_glyph` give for every kind of controller and `SdlGamepadButton`
(`sdl_gamepad_button_label` and `sdl_gamepad_button_glyph` give the same for a connected one, unless its own mapping says that its
letters are printed elsewhere). Name your pictures like the glyphs and draw them with `asset_get_index`. No pictures are included.

`tools/glyphs.py` wrote this file.

Sticks: `sdl_gamepad_axis_glyph` gives `<family>_left_stick` and `<family>_right_stick` (GameCube: `gamecube_c_stick`, a sideways
Joy-Con: `joycon_left_stick` / `joycon_right_stick`), the triggers as in the tables.
"""
(pathlib.Path(__file__).resolve().parents[1] / 'docs/GLYPHS.md').write_text(head + text.rstrip() + '\n', encoding='utf-8', newline='\n')
