#!/bin/bash
# Compiles the extension to WebAssembly on the Mac (emsdk 4.0.15) and makes GMSDLGamepad.js here. From the laptop, Git Bash.
set -e
cd "$(dirname "$0")/../.."
bash tools/mac/sync_to_mac.sh
ssh macmini "~/tools/heavy.sh bash -s" <<'R'
set -e -o pipefail
source ~/tools/emsdk/emsdk_env.sh >/dev/null 2>&1
S=~/Github/GMSDLGamepad/source/GMSDLGamepad_gml/extensions/GMSDLGamepad/source; O=/tmp/gmsdlgamepad_wasm; rm -rf $O; mkdir -p $O; cd $O
T=$S/third_party; D=$T/SDL/src
INC="-I$T/config -I$T/SDL/include -I$T/SDL/include/build_config"
# SDL sees an unknown small system (config/gmsdl_config_web.h): its own browser part wants emscripten's JavaScript, which the
# game doesn't have. Both -U because emscripten's and the plain name are tested.
DEF="-DGMSDL_WEB -DSDL_STATIC_LIB -DSDL_DECLSPEC= -U__EMSCRIPTEN__"
F="-O2 -DNDEBUG -fno-exceptions -fvisibility=hidden -ffunction-sections -fdata-sections"
export INC F DEF D
ls $D/*.c $D/atomic/*.c $D/cpuinfo/*.c $D/events/SDL_{events,eventwatch,categories,quit}.c $D/io/SDL_iostream.c \
  $D/joystick/*.c $D/joystick/virtual/*.c $D/sensor/SDL_sensor.c $D/sensor/dummy/*.c $D/thread/SDL_thread.c \
  $D/thread/generic/SDL_{syscond,sysmutex,sysrwlock,syssem,systhread,systls}.c $D/timer/SDL_timer.c $D/timer/unix/*.c $D/stdlib/*.c $D/loadso/dummy/*.c $T/gmsdl_stubs.c \
  | xargs -P 4 -I{} sh -c 'emcc -std=gnu99 $F -w $DEF -D__RESHARPER__ $INC -I$D -c $1 -o c_$(basename $1).o' _ {}
export INC="$INC -I$S -I$S/src -I$S/src/native -I$S/src/core -I$S/code_gen"
ls $S/src/core/*.cpp $S/src/native/*.cpp $S/code_gen/native/*.cpp $S/code_gen/core/*.cpp \
  | xargs -P 4 -I{} sh -c 'em++ -std=c++17 $F -fno-rtti -Wall -Wextra $DEF $INC -c $1 -o $(basename $1).o' _ {}
EXPORTS=$(grep -o '__EXT_NATIVE__[A-Za-z0-9_]*' $S/code_gen/native/GMSDLGamepadInternal_exports.h | sort -u | sed 's/^/,_/' | tr -d '\n')
em++ $F *.o -o GMSDLGamepad.wasm -sSTANDALONE_WASM --no-entry -sALLOW_MEMORY_GROWTH=1 -sINITIAL_MEMORY=2MB -sSTACK_SIZE=256KB \
  -sEXPORTED_FUNCTIONS=_malloc,_free,_gsg_web_pads$EXPORTS -sERROR_ON_UNDEFINED_SYMBOLS=1 -sFILESYSTEM=0 -Wl,--gc-sections
ls -la GMSDLGamepad.wasm
R
mkdir -p _work/web
scp -q macmini:/tmp/gmsdlgamepad_wasm/GMSDLGamepad.wasm _work/web/
python tools/web/make_web.py _work/web/GMSDLGamepad.wasm
python tools/web/make_web.py --yy
