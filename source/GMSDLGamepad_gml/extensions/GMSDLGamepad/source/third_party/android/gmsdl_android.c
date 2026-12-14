// Android: between SDL's controller code in C, SDL's controller classes in Java (AndroidSource/Java/org/libsdl/app) and
// src/core/sgp_platform.cpp. In SDL itself src/core/android/SDL_android.c does this, for an app whose activity is SDL's.
#include "SDL_internal.h"
#include "core/android/SDL_android.h"
#include "haptic/android/SDL_syshaptic_c.h"
#include "joystick/android/SDL_sysjoystick_c.h"
#include <SDL3/SDL_system.h>
#include <android/api-level.h>
#include <jni.h>
#include <pthread.h>
#include <stdlib.h>

static JavaVM *vm;
static pthread_key_t detach_key;
static jclass app, manager; // org.libsdl.app.GMSDL and SDLControllerManager
static jmethodID m_start, m_running, m_exclusive, m_usb, m_rotation;
static jmethodID m_poll_input, m_led, m_sensors, m_poll_haptic, m_run, m_rumble, m_stop;
static bool running;
static const char *message = "";

static void detach(void *env)
{
    if (env) {
        (*vm)->DetachCurrentThread(vm);
    }
}

JNIEnv *Android_JNI_GetEnv(void)
{
    JNIEnv *env = NULL;
    if (!vm) {
        return NULL;
    }
    if ((*vm)->GetEnv(vm, (void **)&env, JNI_VERSION_1_6) == JNI_EDETACHED) {
        // one of SDL's own threads
        if ((*vm)->AttachCurrentThread(vm, &env, NULL) != JNI_OK) {
            return NULL;
        }
        pthread_setspecific(detach_key, env);
    }
    return env;
}
bool Android_JNI_SetupThread(void) { return Android_JNI_GetEnv() != NULL; }
void *SDL_GetAndroidJNIEnv(void) { return Android_JNI_GetEnv(); }

// An exception that stays would end the game at the next call to Java
static bool clean(JNIEnv *env)
{
    if ((*env)->ExceptionCheck(env)) {
        (*env)->ExceptionDescribe(env);
        (*env)->ExceptionClear(env);
        return false;
    }
    return true;
}

#define CALL(cls, method, ...)                                              \
    do {                                                                    \
        JNIEnv *env = Android_JNI_GetEnv();                                 \
        if (env && cls) {                                                   \
            (*env)->CallStaticVoidMethod(env, cls, method, ##__VA_ARGS__);  \
            clean(env);                                                     \
        }                                                                   \
    } while (0)

JNIEXPORT void JNICALL Java_org_libsdl_app_GMSDL_nativeAttach(JNIEnv *env, jclass cls)
{
    jclass c;
    if (app) {
        return;
    }
    (*env)->GetJavaVM(env, &vm);
    pthread_key_create(&detach_key, detach);
    c = (*env)->FindClass(env, "org/libsdl/app/SDLControllerManager");
    if (!c) {
        clean(env);
        return;
    }
    m_start = (*env)->GetStaticMethodID(env, cls, "start", "()Z");
    m_running = (*env)->GetStaticMethodID(env, cls, "running", "(Z)V");
    m_exclusive = (*env)->GetStaticMethodID(env, cls, "setExclusive", "(Z)V");
    m_usb = (*env)->GetStaticMethodID(env, cls, "setUsb", "(ZZ)V");
    m_rotation = (*env)->GetStaticMethodID(env, cls, "rotation", "()I");
    m_poll_input = (*env)->GetStaticMethodID(env, c, "pollInputDevices", "()V");
    m_led = (*env)->GetStaticMethodID(env, c, "joystickSetLED", "(IIII)V");
    m_sensors = (*env)->GetStaticMethodID(env, c, "joystickSetSensorsEnabled", "(IZ)V");
    m_poll_haptic = (*env)->GetStaticMethodID(env, c, "pollHapticDevices", "()V");
    m_run = (*env)->GetStaticMethodID(env, c, "hapticRun", "(IFI)V");
    m_rumble = (*env)->GetStaticMethodID(env, c, "hapticRumble", "(IFFI)V");
    m_stop = (*env)->GetStaticMethodID(env, c, "hapticStop", "(I)V");
    if (!clean(env)) {
        return; // the names were changed by a tool that shrinks Java code
    }
    manager = (*env)->NewGlobalRef(env, c);
    app = (*env)->NewGlobalRef(env, cls);
}

// ---- for src/core/sgp_platform.cpp

bool gmsdl_android_start(void);
void gmsdl_android_running(void);
void gmsdl_android_stop(void);
void gmsdl_android_exclusive(bool on);
void gmsdl_android_usb(bool on);
int gmsdl_android_turn(void);
const char *gmsdl_android_error(void);

const char *gmsdl_android_error(void) { return message; }

bool gmsdl_android_start(void)
{
    JNIEnv *env = Android_JNI_GetEnv();
    jboolean good;
    if (!env || !app) {
        message = "SDL's Java classes are missing in this build";
        return false;
    }
    good = (*env)->CallStaticBooleanMethod(env, app, m_start);
    if (!clean(env) || !good) {
        message = "there is no activity yet";
        return false;
    }
    return true;
}
void gmsdl_android_running(void)
{
    running = true;
    CALL(app, m_running, JNI_TRUE);
}
void gmsdl_android_stop(void)
{
    running = false;
    CALL(app, m_running, JNI_FALSE);
    CALL(app, m_usb, JNI_FALSE, JNI_FALSE);
}
void gmsdl_android_exclusive(bool on) { CALL(app, m_exclusive, (jboolean)on); }
void gmsdl_android_usb(bool on) { CALL(app, m_usb, (jboolean)on, (jboolean)running); }
int gmsdl_android_turn(void)
{
    JNIEnv *env = Android_JNI_GetEnv();
    jint turn = env && app ? (*env)->CallStaticIntMethod(env, app, m_rotation) : 0;
    return env && clean(env) ? turn : 0;
}

// ---- what SDL calls

void Android_JNI_PollInputDevices(void) { CALL(manager, m_poll_input); }
void Android_JNI_JoystickSetLED(int device_id, int red, int green, int blue) { CALL(manager, m_led, device_id, red, green, blue); }
void Android_JNI_JoystickSetSensorsEnabled(int device_id, bool enabled) { CALL(manager, m_sensors, device_id, (jboolean)enabled); }
void Android_JNI_PollHapticDevices(void) { CALL(manager, m_poll_haptic); }
void Android_JNI_HapticRun(int device_id, float intensity, int length) { CALL(manager, m_run, device_id, (jdouble)intensity, length); }
void Android_JNI_HapticRumble(int device_id, float low, float high, int length) { CALL(manager, m_rumble, device_id, (jdouble)low, (jdouble)high, length); }
void Android_JNI_HapticStop(int device_id) { CALL(manager, m_stop, device_id); }

int SDL_GetAndroidSDKVersion(void)
{
    static int version;
    if (!version) {
        version = android_get_device_api_level();
    }
    return version;
}
// SDL's activity going to the background and back: the game's is GameMaker's
extern void Android_InitEvents(void);
extern void Android_QuitEvents(void);
void Android_InitEvents(void) {}
void Android_QuitEvents(void) {}
void Android_SendLifecycleEvent(SDL_AndroidLifecycleEvent event) { (void)event; }
void Android_SetAllowRecreateActivity(bool enabled) { (void)enabled; }
bool SDL_IsAndroidTablet(void) { return false; }
bool SDL_IsAndroidTV(void) { return false; }
const char *SDL_GetAndroidInternalStoragePath(void) { return NULL; }
void Android_JNI_GetManifestEnvironmentVariables(void) {}
// Asked for by the Bluetooth part of the Steam Controller, which is never turned on here
bool SDL_RequestAndroidPermission(const char *permission, SDL_RequestAndroidPermissionCallback cb, void *userdata)
{
    (void)permission; (void)cb; (void)userdata;
    return SDL_Unsupported();
}
// SDL reads no files here: mappings come as text
int Android_JNI_OpenFileDescriptor(const char *uri, const char *mode) { (void)uri; (void)mode; return -1; }
bool Android_JNI_FileOpen(void **puserdata, const char *fileName, const char *mode) { (void)puserdata; (void)fileName; (void)mode; return SDL_Unsupported(); }
Sint64 Android_JNI_FileSize(void *userdata) { (void)userdata; return -1; }
Sint64 Android_JNI_FileSeek(void *userdata, Sint64 offset, SDL_IOWhence whence) { (void)userdata; (void)offset; (void)whence; return -1; }
size_t Android_JNI_FileRead(void *userdata, void *buffer, size_t size, SDL_IOStatus *status) { (void)userdata; (void)buffer; (void)size; (void)status; return 0; }
size_t Android_JNI_FileWrite(void *userdata, const void *buffer, size_t size, SDL_IOStatus *status) { (void)userdata; (void)buffer; (void)size; (void)status; return 0; }
bool Android_JNI_FileClose(void *userdata) { (void)userdata; return true; }

// ---- what SDL's Java classes call

#define CONTROLLER(name) JNICALL Java_org_libsdl_app_SDLControllerManager_##name

JNIEXPORT void CONTROLLER(nativeSetupJNI)(JNIEnv *env, jclass cls) { (void)env; (void)cls; }
JNIEXPORT jboolean CONTROLLER(onNativePadDown)(JNIEnv *env, jclass cls, jint device_id, jint keycode, jint scancode)
{
    (void)env; (void)cls;
    return Android_OnPadDown(device_id, keycode, scancode);
}
JNIEXPORT jboolean CONTROLLER(onNativePadUp)(JNIEnv *env, jclass cls, jint device_id, jint keycode, jint scancode)
{
    (void)env; (void)cls;
    return Android_OnPadUp(device_id, keycode, scancode);
}
JNIEXPORT void CONTROLLER(onNativeJoy)(JNIEnv *env, jclass cls, jint device_id, jint axis, jfloat value)
{
    (void)env; (void)cls;
    Android_OnJoy(device_id, axis, value);
}
JNIEXPORT void CONTROLLER(onNativeHat)(JNIEnv *env, jclass cls, jint device_id, jint hat_id, jint x, jint y)
{
    (void)env; (void)cls;
    Android_OnHat(device_id, hat_id, x, y);
}
JNIEXPORT void CONTROLLER(onNativeJoySensor)(JNIEnv *env, jclass cls, jint device_id, jint sensor_type, jlong timestamp, jfloat x, jfloat y, jfloat z)
{
    (void)env; (void)cls;
    Android_OnJoySensor(device_id, sensor_type, (Uint64)timestamp, x, y, z);
}
JNIEXPORT void CONTROLLER(nativeAddJoystick)(JNIEnv *env, jclass cls, jint device_id, jstring device_name, jstring device_desc, jint vendor_id, jint product_id,
                                             jint button_mask, jint naxes, jint axis_mask, jint nhats, jboolean can_rumble, jboolean has_rgb_led,
                                             jboolean has_accelerometer, jboolean has_gyroscope)
{
    const char *name = device_name ? (*env)->GetStringUTFChars(env, device_name, NULL) : NULL;
    const char *desc = device_desc ? (*env)->GetStringUTFChars(env, device_desc, NULL) : NULL;
    (void)cls;
    Android_AddJoystick(device_id, name ? name : "Controller", desc ? desc : "", vendor_id, product_id, button_mask, naxes, axis_mask, nhats, can_rumble, has_rgb_led, has_accelerometer, has_gyroscope);
    if (name) {
        (*env)->ReleaseStringUTFChars(env, device_name, name);
    }
    if (desc) {
        (*env)->ReleaseStringUTFChars(env, device_desc, desc);
    }
}
JNIEXPORT void CONTROLLER(nativeRemoveJoystick)(JNIEnv *env, jclass cls, jint device_id)
{
    (void)env; (void)cls;
    Android_RemoveJoystick(device_id);
}
JNIEXPORT void CONTROLLER(nativeAddHaptic)(JNIEnv *env, jclass cls, jint device_id, jstring device_name)
{
    const char *name = device_name ? (*env)->GetStringUTFChars(env, device_name, NULL) : NULL;
    (void)cls;
    Android_AddHaptic(device_id, name ? name : "Vibrator");
    if (name) {
        (*env)->ReleaseStringUTFChars(env, device_name, name);
    }
}
JNIEXPORT void CONTROLLER(nativeRemoveHaptic)(JNIEnv *env, jclass cls, jint device_id)
{
    (void)env; (void)cls;
    Android_RemoveHaptic(device_id);
}
