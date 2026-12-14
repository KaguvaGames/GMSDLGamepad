// The functions of SDL's window, keyboard, file and tray code that its controller code mentions. There is no window here, so
// they do nothing. SDL's own headers are included so that a changed declaration is a compile error.
#include "SDL_internal.h"
#include "events/SDL_events_c.h"
#include "events/SDL_keymap_c.h"
#include "events/SDL_pen_c.h"
#include "events/SDL_windowevents_c.h"
#include "filesystem/SDL_filesystem_c.h"
#include "io/SDL_asyncio_c.h"
#include "tray/SDL_tray_utils.h"
#include "video/SDL_pixels_c.h"
#include "video/SDL_sysvideo.h"
#include <SDL3/SDL_tray.h>
#if defined(SDL_PLATFORM_UNIX) && !defined(SDL_PLATFORM_ANDROID) && !defined(SDL_PLATFORM_APPLE)
#include "core/unix/SDL_gtk.h"
void SDL_Gtk_Quit(void) {}
#endif

void SDL_AddKeyboard(SDL_KeyboardID keyboardID, const char *name) { (void)keyboardID; (void)name; }
void SDL_RemoveKeyboard(SDL_KeyboardID keyboardID) { (void)keyboardID; }
bool SDL_SendKeyboardKey(Uint64 timestamp, SDL_KeyboardID keyboardID, int rawcode, SDL_Scancode scancode, bool down)
{
    (void)timestamp; (void)keyboardID; (void)rawcode; (void)scancode; (void)down;
    return false;
}
void SDL_SendKeyboardText(const char *text) { (void)text; }
void SDL_ReleaseAutoReleaseKeys(void) {}
SDL_Keycode SDL_GetKeymapKeycode(SDL_Keymap *keymap, SDL_Scancode scancode, SDL_Keymod modstate)
{
    (void)keymap; (void)scancode; (void)modstate;
    return SDLK_UNKNOWN;
}
SDL_Window *SDL_GetKeyboardFocus(void) { return NULL; }
SDL_Window *SDL_GetToplevelForKeyboardFocus(void) { return NULL; }
void SDL_SendPendingPenProximity(void) {}
void SDL_UpdateCursorAnimation(void) {}

SDL_VideoDevice *SDL_GetVideoDevice(void) { return NULL; }
bool SDL_HasWindows(void) { return false; }
void SDL_InitWindowEventWatch(void) {}
void SDL_QuitWindowEventWatch(void) {}
bool SDL_MinimizeWindow(SDL_Window *window) { (void)window; return false; }
bool SDL_RestoreWindow(SDL_Window *window) { (void)window; return false; }
SDL_Window *SDL_GetWindowFromID(SDL_WindowID id) { (void)id; return NULL; }
void SDL_ToggleDragAndDropSupport(void) {}
SDL_DisplayID SDL_GetPrimaryDisplay(void) { return 0; }
SDL_DisplayOrientation SDL_GetNaturalDisplayOrientation(SDL_DisplayID displayID) { (void)displayID; return SDL_ORIENTATION_UNKNOWN; }
void SDL_QuitPixelFormatDetails(void) {}
bool SDL_ShowMessageBox(const SDL_MessageBoxData *messageboxdata, int *buttonid) { (void)messageboxdata; (void)buttonid; return false; }

void SDL_InitFilesystem(void) {}
void SDL_QuitFilesystem(void) {}
void SDL_QuitAsyncIO(void) {}
const char *SDL_GetExeName(void) { return NULL; }
void SDL_CleanupTrays(void) {}
void SDL_UpdateTrays(void) {}

#ifdef SDL_PLATFORM_IOS
extern void UIKit_SetGameControllerInteraction(bool enabled); // on SDL's own view
void UIKit_SetGameControllerInteraction(bool enabled) { (void)enabled; }
char *SDL_GetPrefPath(const char *org, const char *app) { (void)org; (void)app; return NULL; }
#endif
#ifdef SDL_PLATFORM_APPLE
extern void SDL_NSLog(const char *prefix, const char *text); // SDL_log.c: SDL's logging is off here
void SDL_NSLog(const char *prefix, const char *text) { (void)prefix; (void)text; }
#endif

#ifdef SDL_PLATFORM_WINDOWS
#include "core/windows/SDL_windows.h"
void SDL_DestroySurface(SDL_Surface *surface) { (void)surface; }
SDL_Surface *SDL_ConvertSurface(SDL_Surface *surface, SDL_PixelFormat format) { (void)surface; (void)format; return NULL; }
SDL_SystemTheme SDL_GetSystemTheme(void) { return SDL_SYSTEM_THEME_UNKNOWN; }
extern void WIN_CheckKeyboardAndMouseHotplug(bool hid_loaded);
void WIN_CheckKeyboardAndMouseHotplug(bool hid_loaded) { (void)hid_loaded; }
// Used for one thing: is there a folder/<any>/EZFRD64.DLL? That rumble driver crashes every program that loads it
// (WIN_HasBrokenEZFRD64DLL). Says how many there are, and gives no names
char **SDL_GlobDirectory(const char *path, const char *pattern, SDL_GlobFlags flags, int *count)
{
    char text[MAX_PATH];
    WIN32_FIND_DATAA found;
    HANDLE search;
    int n = 0;
    (void)flags;
    SDL_snprintf(text, sizeof(text), "%s/*", path);
    search = FindFirstFileA(text, &found);
    if (search != INVALID_HANDLE_VALUE) {
        do {
            if ((found.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) && found.cFileName[0] != '.') {
                SDL_snprintf(text, sizeof(text), "%s/%s%s", path, found.cFileName, SDL_strrchr(pattern, '/'));
                n += GetFileAttributesA(text) != INVALID_FILE_ATTRIBUTES;
            }
        } while (FindNextFileA(search, &found));
        FindClose(search);
    }
    if (count) {
        *count = n;
    }
    return NULL;
}
#endif

#if defined(__linux__) && !defined(SDL_PLATFORM_ANDROID)
// From SDL_evdev.c, which is otherwise about keyboards and mice: the kernel's time of an event as SDL's
#include <linux/input.h>
#ifndef input_event_sec
#define input_event_sec time.tv_sec
#define input_event_usec time.tv_usec
#endif
Uint64 SDL_EVDEV_GetEventTimestamp(struct input_event *event)
{
    static Uint64 offset;
    const Uint64 now = SDL_GetTicksNS();
    Uint64 at = (Uint64)event->input_event_sec * SDL_NS_PER_SECOND + SDL_US_TO_NS((Uint64)event->input_event_usec);
    if (!offset)
        offset = now - at;
    at += offset;
    if (at > now)
    {
        offset -= at - now;
        at = now;
    }
    return at;
}
#endif
