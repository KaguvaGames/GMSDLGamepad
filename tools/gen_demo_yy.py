"""Writes the demo's .yy files and GMSDLGamepad.yyp by hand (never gm-cli resourcetool): python tools/gen_demo_yy.py"""
import os, sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
G = os.path.join(ROOT, 'source', 'GMSDLGamepad_gml')
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from demo_templates import *

# event file -> (number, type)
EV = {"Create_0": (0, 0), "Step_0": (0, 3), "Draw_0": (0, 8), "Draw_64": (64, 8), "Draw_75": (75, 8), "CleanUp_0": (0, 12)}
d = os.path.join(G, 'objects', 'obj_sgp_app')
write(os.path.join(d, 'obj_sgp_app.yy'), object_yy('obj_sgp_app', [EV[f[:-4]] for f in sorted(os.listdir(d)) if f.endswith('.gml')], None))
SCRIPTS = ["scr_sgp_demo", "scr_sgp_tests"]
for s in SCRIPTS:
    write(os.path.join(G, 'scripts', s, s + '.yy'), script_yy(s))
write(os.path.join(G, 'rooms', 'rm_sgp_demo', 'rm_sgp_demo.yy'), room_yy('rm_sgp_demo', ['obj_sgp_app']))

res = [("ExtensionCore", "extensions/ExtensionCore/ExtensionCore.yy"), ("GMSDLGamepad", "extensions/GMSDLGamepad/GMSDLGamepad.yy")]
res += [(s, f"scripts/{s}/{s}.yy") for s in ["ExtensionCore_api", "ExtensionCore_exports", "GMSDLGamepad_API", "GMSDLGamepad_Tools"] + SCRIPTS]
res += [("obj_sgp_app", "objects/obj_sgp_app/obj_sgp_app.yy"), ("rm_sgp_demo", "rooms/rm_sgp_demo/rm_sgp_demo.yy")]
write(os.path.join(G, 'GMSDLGamepad.yyp'), project_yy('GMSDLGamepad', res, ['rm_sgp_demo']))
print('ok', len(res), 'resources')
