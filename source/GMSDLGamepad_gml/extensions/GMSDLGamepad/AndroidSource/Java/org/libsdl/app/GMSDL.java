package org.libsdl.app;

import android.app.Activity;
import android.view.InputDevice;
import android.view.KeyEvent;
import android.view.MotionEvent;

/**
 * Between GameMaker's activity, SDL's controller classes and the library (source/third_party/android/gmsdl_android.c).
 * The events come on the main thread, start, stop and the rest from the game's thread.
 */
public final class GMSDL {
    public interface ActivitySource { Activity get(); }

    private static ActivitySource sSource;
    private static volatile boolean sRunning, sExclusive = true;
    private static HIDDeviceManager sUsb;

    private GMSDL() {}

    private static native void nativeAttach();

    /** Once, after the library is loaded */
    public static void attach(ActivitySource source) {
        sSource = source;
        nativeAttach();
    }

    // ---- called by the library

    static boolean start() {
        Activity activity = sSource == null ? null : sSource.get();
        if (activity == null) return false;
        SDL.setContext(activity);
        SDLControllerManager.initialize();
        return true;
    }

    /** SDL has its controllers now */
    static void running(boolean on) { sRunning = on; }

    static void setExclusive(boolean on) { sExclusive = on; }

    /** Controllers on a USB cable, without the system's driver. late: SDL runs already, so it won't ask for the list by itself */
    static synchronized void setUsb(boolean on, boolean late) {
        if (on == (sUsb != null)) return;
        if (!on) {
            HIDDeviceManager.release(sUsb);
            sUsb = null;
            return;
        }
        sUsb = HIDDeviceManager.acquire(SDL.getContext());
        if (late) sUsb.initialize(true, false);
    }

    static int rotation() {
        Activity activity = SDL.getContext();
        return activity == null ? 0 : activity.getWindowManager().getDefaultDisplay().getRotation();
    }

    // ---- called by the extension's class

    /** @return true = GameMaker shall not get it */
    public static boolean key(KeyEvent event) {
        if (!sRunning || !SDLControllerManager.isDeviceSDLJoystick(event.getDeviceId())) return false;
        boolean used = false;
        if (event.getAction() == KeyEvent.ACTION_DOWN) used = SDLControllerManager.onNativePadDown(event.getDeviceId(), event.getKeyCode(), event.getScanCode());
        else if (event.getAction() == KeyEvent.ACTION_UP) used = SDLControllerManager.onNativePadUp(event.getDeviceId(), event.getKeyCode(), event.getScanCode());
        return used && sExclusive;
    }

    public static boolean motion(MotionEvent event) {
        if (!sRunning || (event.getSource() & InputDevice.SOURCE_JOYSTICK) != InputDevice.SOURCE_JOYSTICK) return false;
        return SDLControllerManager.handleJoystickMotionEvent(event) && sExclusive;
    }

    /** USB controllers are let go while the game is in the background */
    public static synchronized void paused(boolean on) {
        if (sUsb != null) sUsb.setFrozen(on);
    }
}
