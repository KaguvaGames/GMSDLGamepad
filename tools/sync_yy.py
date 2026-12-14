"""Puts back into GMSDLGamepad.yy what extgen's output lacks (run by tools/mac/extgen.sh; twice does no harm):
the Android permission to vibrate (no question to the player), the iOS frameworks, and the HTML5 file."""
import pathlib, re, subprocess, sys
ROOT = pathlib.Path(__file__).resolve().parents[1]
F = ROOT / 'source/GMSDLGamepad_gml/extensions/GMSDLGamepad/GMSDLGamepad.yy'
t = F.read_text(encoding='utf-8')
t = re.sub(r'"androidPermissions": \[[^\]]*\]', '"androidPermissions": [\n    "android.permission.VIBRATE"\n  ]', t, count=1)
entry = lambda n: ('\n    {\n      "$GMExtensionFrameworkEntry": "",\n      "%%Name": "%s",\n      "embed": 0,\n      "name": "%s",\n'
                   '      "resourceType": "GMExtensionFrameworkEntry",\n      "resourceVersion": "2.0",\n      "weakReference": false\n    }') % (n, n)
names = [n + '.framework' for n in ('GameController', 'CoreHaptics', 'CoreMotion', 'Foundation', 'UIKit')]
new, n = re.subn(r'"iosSystemFrameworkEntries": \[[^\]]*\]', '"iosSystemFrameworkEntries": [' + ','.join(map(entry, names)) + '\n  ]', t, count=1)
assert n == 1 and 'VIBRATE' in new
F.write_text(new, encoding='utf-8', newline='\n')
subprocess.check_call([sys.executable, str(ROOT / 'tools/web/make_web.py'), '--yy'])
print('GMSDLGamepad.yy: permission, frameworks, HTML5 file')
