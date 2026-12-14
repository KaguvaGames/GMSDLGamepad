#!/bin/bash
# Copies what extgen generated on the Mac (and the Mac/iOS binaries) back into this repo.
# Run it after every extgen run, before the next sync_to_mac.sh / sync_to_windowspc.sh: those send this repo's
# GMSDLGamepad.yy, which must be the one extgen patched.
set -e
cd "$(dirname "$0")/../../.."
E=GMSDLGamepad/source/GMSDLGamepad_gml/extensions/GMSDLGamepad
ssh macmini "cd ~/Github && tar cf - GMSDLGamepad/docs GMSDLGamepad/source/GMSDLGamepad_gml/scripts/GMSDLGamepad_API GMSDLGamepad/source/GMSDLGamepad_gml/scripts/ExtensionCore_api \
  $E/GMSDLGamepad.yy $E/injections $E/AndroidSource/Java $E/source/code_gen $E/source/cmake $E/source/CMakeLists.txt \
  $E/source/CMakePresets.json $E/source/extgen.schema.json \
  \$(ls -d $E/libGMSDLGamepad.dylib $E/iOSSourceFromMac 2>/dev/null)" | tar xf -
