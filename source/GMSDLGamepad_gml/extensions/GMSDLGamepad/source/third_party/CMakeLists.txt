# The controller part of SDL 3 (SDL/VERSION.txt), compiled into the extension's library with none of its names visible outside:
# the game, or another extension, may carry its own SDL or hidapi.
set(SDL "${CMAKE_CURRENT_LIST_DIR}/SDL/src")
enable_language(C)
set(G "")
foreach(f
    SDL SDL_assert SDL_error SDL_guid SDL_hashtable SDL_hints SDL_list SDL_log SDL_properties SDL_utils
    atomic/SDL_atomic atomic/SDL_spinlock cpuinfo/SDL_cpuinfo
    events/SDL_events events/SDL_eventwatch events/SDL_categories events/SDL_quit
    haptic/SDL_haptic hidapi/SDL_hidapi io/SDL_iostream
    joystick/SDL_gamepad joystick/SDL_joystick joystick/SDL_steam_virtual_gamepad joystick/controller_type
    sensor/SDL_sensor thread/SDL_thread timer/SDL_timer)
  list(APPEND G "${SDL}/${f}.c")
endforeach()
set(DIRS stdlib joystick/virtual)
if(WIN32)
  list(APPEND G "${SDL}/core/windows/SDL_windows.c" "${SDL}/core/windows/SDL_hid.c" "${SDL}/core/windows/SDL_xinput.c"
    "${SDL}/thread/generic/SDL_syscond.c" "${SDL}/thread/generic/SDL_sysrwlock.c")
  list(APPEND DIRS joystick/hidapi joystick/windows haptic/windows haptic/hidapi sensor/windows thread/windows timer/windows loadso/windows)
else()
  list(APPEND DIRS thread/pthread timer/unix loadso/dlopen)
endif()
if(ANDROID)
  list(APPEND DIRS joystick/hidapi joystick/android haptic/android haptic/hidapi sensor/android)
  list(APPEND G "${SDL}/hidapi/android/hid.cpp" "${CMAKE_CURRENT_LIST_DIR}/android/gmsdl_android.c")
elseif(APPLE AND EXTGEN_IS_IOS)
  enable_language(OBJC)
  list(APPEND DIRS haptic/dummy)
  list(APPEND G "${SDL}/joystick/apple/SDL_mfijoystick.m" "${SDL}/sensor/coremotion/SDL_coremotionsensor.m")
elseif(APPLE)
  enable_language(OBJC)
  list(APPEND DIRS joystick/hidapi joystick/darwin haptic/darwin haptic/hidapi sensor/dummy)
  list(APPEND G "${SDL}/joystick/apple/SDL_mfijoystick.m")
elseif(UNIX)
  list(APPEND DIRS joystick/hidapi joystick/linux haptic/linux haptic/hidapi sensor/dummy)
  list(APPEND G "${SDL}/core/unix/SDL_poll.c" "${SDL}/core/linux/SDL_udev.c" "${SDL}/core/linux/SDL_evdev_capabilities.c"
    "${SDL}/core/linux/SDL_threadprio.c")
endif()
foreach(d ${DIRS})
  file(GLOB F "${SDL}/${d}/*.c")
  list(APPEND G ${F})
endforeach()

add_library(gmsdl OBJECT ${G} "${CMAKE_CURRENT_LIST_DIR}/gmsdl_stubs.c")
set_target_properties(gmsdl PROPERTIES POSITION_INDEPENDENT_CODE ON C_VISIBILITY_PRESET hidden CXX_VISIBILITY_PRESET hidden OBJC_VISIBILITY_PRESET hidden)
set(GMSDL_INC "${CMAKE_CURRENT_LIST_DIR}/config" "${CMAKE_CURRENT_LIST_DIR}/SDL/include" "${CMAKE_CURRENT_LIST_DIR}/SDL/include/build_config")
target_include_directories(gmsdl PRIVATE ${GMSDL_INC} "${SDL}")
# __RESHARPER__: SDL's own switch for "no table of replaceable functions" (src/dynapi/SDL_dynapi.h)
target_compile_definitions(gmsdl PRIVATE SDL_STATIC_LIB "SDL_DECLSPEC=" __RESHARPER__ $<$<CONFIG:Release>:NDEBUG>)
if(APPLE) # classes of Objective-C are always visible
  target_compile_definitions(gmsdl PRIVATE SDL3_RumbleMotor=GMSDL_RumbleMotor SDL3_RumbleContext=GMSDL_RumbleContext)
endif()
if(MSVC)
  target_compile_options(gmsdl PRIVATE /w)
  target_compile_definitions(gmsdl PRIVATE _CRT_SECURE_NO_WARNINGS UNICODE _UNICODE)
  target_link_libraries(${EXT_MAIN_TARGET} PRIVATE user32 gdi32 winmm ole32 oleaut32 advapi32 setupapi cfgmgr32 version uuid shell32 hid dinput8 dxguid)
else()
  target_compile_options(gmsdl PRIVATE -w -ffunction-sections -fdata-sections $<$<COMPILE_LANGUAGE:OBJC>:-fobjc-arc>)
endif()
target_sources(${EXT_MAIN_TARGET} PRIVATE $<TARGET_OBJECTS:gmsdl>)
target_include_directories(${EXT_MAIN_TARGET} SYSTEM PRIVATE "${CMAKE_CURRENT_LIST_DIR}/config" "${CMAKE_CURRENT_LIST_DIR}/SDL/include")
target_compile_definitions(${EXT_MAIN_TARGET} PRIVATE SDL_STATIC_LIB "SDL_DECLSPEC=")
if(APPLE AND EXTGEN_IS_IOS)
  set_target_properties(gmsdl PROPERTIES XCODE_ATTRIBUTE_CLANG_ENABLE_OBJC_ARC YES)
  # The names of SDL are hidden later, by hide_ios_names.sh
elseif(APPLE)
  target_link_libraries(${EXT_MAIN_TARGET} PRIVATE "-framework CoreFoundation" "-framework IOKit" "-framework ForceFeedback"
    "-framework GameController" "-framework CoreHaptics" "-framework Foundation" "-framework AppKit")
  target_link_options(${EXT_MAIN_TARGET} PRIVATE -Wl,-dead_strip)
elseif(ANDROID)
  target_link_libraries(${EXT_MAIN_TARGET} PRIVATE android log dl)
  target_link_options(${EXT_MAIN_TARGET} PRIVATE -Wl,-z,defs -Wl,--gc-sections)
elseif(UNIX AND NOT APPLE)
  target_link_libraries(${EXT_MAIN_TARGET} PRIVATE dl pthread m)
  # -z defs: a part of SDL that is missing is an error here, not a crash in the game
  target_link_options(${EXT_MAIN_TARGET} PRIVATE -Wl,-z,defs -Wl,--gc-sections "-Wl,--version-script=${CMAKE_CURRENT_LIST_DIR}/exports.map")
endif()
