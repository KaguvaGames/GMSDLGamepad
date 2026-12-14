package org.libsdl.app;

import android.view.View;

/** GMSDLGamepad: stands in for SDL's activity. The game has GameMaker's, and SDL's mouse and pen code is never started. */
final class SDLActivity {
    private SDLActivity() {}

    static boolean isChromebook() {
        android.app.Activity a = SDL.getContext();
        return a != null && a.getPackageManager().hasSystemFeature("org.chromium.arc.device_management");
    }
    static boolean isDeXMode() { return false; }
    static View getContentView() { return SDL.getContext().getWindow().getDecorView(); }
    static void onNativeMouse(int button, int action, float x, float y, boolean relative) {}
    static void onNativePen(int id, int type, int button, int action, float x, float y, float pressure) {}
}
