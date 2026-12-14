"""Copies the part of SDL 3 this extension compiles into third_party/SDL: the sources below and every header they include.

    python -I tools/vendor_sdl.py <unpacked SDL3-3.4.22.tar.gz>

Nothing of SDL is changed. A newer SDL: unpack it, run this, build on every platform; new symbols it misses go into
third_party/gmsdl_stubs.c. Update VERSION, SHA256 and the notices."""
import pathlib, re, shutil, sys

VERSION = '3.4.22'
SHA256 = '60311d7eb782ba4db8dcf29c01c25e04071973a464a31dd96016dcdbe3ec9427'
SOURCES = '''
SDL.c SDL_assert.c SDL_error.c SDL_guid.c SDL_hashtable.c SDL_hints.c SDL_list.c SDL_log.c SDL_properties.c SDL_utils.c
atomic/SDL_atomic.c atomic/SDL_spinlock.c cpuinfo/SDL_cpuinfo.c
events/SDL_events.c events/SDL_eventwatch.c events/SDL_categories.c events/SDL_quit.c
haptic/SDL_haptic.c hidapi/SDL_hidapi.c io/SDL_iostream.c
joystick/SDL_gamepad.c joystick/SDL_joystick.c joystick/SDL_steam_virtual_gamepad.c joystick/controller_type.c
joystick/virtual/*.c joystick/hidapi/*.c haptic/hidapi/*.c haptic/dummy/*.c
sensor/SDL_sensor.c sensor/dummy/*.c thread/SDL_thread.c timer/SDL_timer.c stdlib/*.c
thread/pthread/*.c timer/unix/*.c loadso/dlopen/*.c loadso/dummy/*.c
core/unix/SDL_poll.c core/linux/SDL_udev.c core/linux/SDL_evdev_capabilities.c core/linux/SDL_threadprio.c
joystick/linux/*.c haptic/linux/*.c
joystick/darwin/*.c joystick/apple/*.m haptic/darwin/*.c sensor/coremotion/*.m
joystick/android/*.c haptic/android/*.c sensor/android/*.c hidapi/android/hid.cpp
core/windows/SDL_windows.c core/windows/SDL_hid.c core/windows/SDL_xinput.c core/windows/SDL_gameinput.cpp
joystick/windows/*.c haptic/windows/*.c sensor/windows/*.c timer/windows/*.c loadso/windows/*.c
thread/windows/*.c thread/generic/SDL_syscond.c thread/generic/SDL_sysrwlock.c
thread/generic/SDL_systhread.c thread/generic/SDL_sysmutex.c thread/generic/SDL_syssem.c thread/generic/SDL_systls.c
'''
EXTRA = '''LICENSE.txt include/build_config/SDL_build_config.h include/build_config/SDL_build_config_windows.h
include/build_config/SDL_build_config_macos.h include/build_config/SDL_build_config_ios.h include/build_config/SDL_build_config_android.h
include/build_config/SDL_build_config_minimal.h include/SDL3/SDL_revision.h
src/hidapi/LICENSE.txt src/hidapi/LICENSE-bsd.txt src/hidapi/LICENSE-orig.txt src/hidapi/AUTHORS.txt'''

src = pathlib.Path(sys.argv[1]).resolve()
dst = pathlib.Path(__file__).resolve().parents[1] / 'source/GMSDLGamepad_gml/extensions/GMSDLGamepad/source/third_party/SDL'
todo = [f for line in SOURCES.split() for f in sorted((src / 'src').glob(line))] + [src / f for f in EXTRA.split()]
seen = set()
while todo:
    f = todo.pop().resolve()
    if f in seen or not f.is_file():
        continue
    seen.add(f)
    if f.suffix in ('.c', '.cpp', '.m', '.h'):
        for q, name in re.findall(r'^\s*#\s*(?:include|import)\s*([<"])([^>"]+)[>"]', f.read_text(encoding='utf-8', errors='replace'), re.M):
            for base in ([f.parent] if q == '"' else []) + [src / 'src', src / 'include', src / 'include/build_config']:
                if (base / name).is_file():
                    todo.append(base / name)
                    break
if dst.exists():
    shutil.rmtree(dst)
for f in sorted(seen):
    to = dst / f.relative_to(src)
    to.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(f, to)
(dst / 'VERSION.txt').write_text(f'SDL {VERSION}, the part that tools/vendor_sdl.py lists, unchanged.\n'
    f'https://github.com/libsdl-org/SDL/releases/download/release-{VERSION}/SDL3-{VERSION}.tar.gz\nsha256 {SHA256}\n', encoding='utf-8', newline='\n')
print(len(seen), 'files', sum(f.stat().st_size for f in seen) // 1024, 'KB')
