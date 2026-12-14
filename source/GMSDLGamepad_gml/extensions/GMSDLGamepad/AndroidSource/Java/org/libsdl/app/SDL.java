package org.libsdl.app;

import android.app.Activity;

/** GMSDLGamepad: stands in for SDL's own class of this name, with what SDL's controller classes use of it. */
public final class SDL {
    private static Activity sActivity;

    private SDL() {}

    static void setContext(Activity activity) { sActivity = activity; }
    public static Activity getContext() { return sActivity; }
}
