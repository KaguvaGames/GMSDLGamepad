// Found before SDL's own SDL_build_config.h: SDL's settings for each platform, without windows, sound, cameras and the rest
// that has nothing to do with controllers. ../gmsdl_stubs.c has the few functions that are then missing.
#ifndef GMSDL_BUILD_CONFIG_H
#define GMSDL_BUILD_CONFIG_H

#if defined(GMSDL_WEB)
#include "gmsdl_config_web.h"
#elif defined(__linux__) && !defined(__ANDROID__)
#include "gmsdl_config_linux.h"
#else
#include "build_config/SDL_build_config.h"
#endif

#undef SDL_VIDEO_DISABLED
#undef SDL_AUDIO_DISABLED
#undef SDL_CAMERA_DISABLED
#define SDL_VIDEO_DISABLED 1
#define SDL_AUDIO_DISABLED 1
#define SDL_CAMERA_DISABLED 1

// SDL has its own copy of modf for Windows; the C library's does as well
#if defined(_WIN32) && !defined(HAVE_MODF)
#define HAVE_MODF 1
#endif

// Off by default in SDL too, and whether it is there depends on the Windows SDK that compiles
#undef HAVE_GAMEINPUT_H
#undef SDL_JOYSTICK_GAMEINPUT

#endif
