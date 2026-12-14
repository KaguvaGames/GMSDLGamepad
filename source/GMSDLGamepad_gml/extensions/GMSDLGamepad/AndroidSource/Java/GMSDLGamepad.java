package ${YYAndroidPackageName};

import android.view.KeyEvent;
import android.view.MotionEvent;

import org.libsdl.app.GMSDL;

public final class GMSDLGamepad extends GMSDLGamepadInternal {
    public GMSDLGamepad() {
        __EXT_NATIVE__sdl_gamepad_get_version(); // loads the library
        GMSDL.attach(() -> RunnerActivity.CurrentActivity);
    }

    // GameMaker asks the extensions before its own gamepad code: true means that it gets nothing (SdlGamepadOptions.exclusive)
    @Override
    public boolean dispatchKeyEvent(KeyEvent event) { return GMSDL.key(event); }

    @Override
    public boolean dispatchGenericMotionEvent(MotionEvent event) { return GMSDL.motion(event); }

    @Override
    public void onPause() { GMSDL.paused(true); }

    @Override
    public void onResume() { GMSDL.paused(false); }
}
