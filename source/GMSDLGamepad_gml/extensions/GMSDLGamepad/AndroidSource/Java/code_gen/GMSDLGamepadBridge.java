package com.gamemaker.ExtensionCore.ExtBridge;
import java.lang.String;
import java.nio.ByteBuffer;
import ${YYAndroidPackageName}.GMExtUtils;

public final class GMSDLGamepadBridge {
    static {
        // this is the extension lib name
        System.loadLibrary("GMSDLGamepad");
        nativeRegister();
    }
    // this registers the native functions on the C++ layer
    private static native void nativeRegister();

    public static String __EXT_JAVA__GetExtensionOption(String extName, String optName)
    {
        return GMExtUtils.GetExtensionOption(extName, optName);
    }

    public static native double __EXT_JNI__GMSDLGamepad_invocation_handler(ByteBuffer __ret_buffer, double __ret_buffer_length);
    public static native String __EXT_JNI__sdl_gamepad_get_version();
    public static native String __EXT_JNI__sdl_gamepad_get_sdl_version();
    public static native double __EXT_JNI__sdl_gamepad_init(ByteBuffer __arg_buffer, double __arg_buffer_length);
    public static native double __EXT_JNI__sdl_gamepad_is_ready();
    public static native double __EXT_JNI__sdl_gamepad_shutdown();
    public static native double __EXT_JNI__sdl_gamepad_update();
    public static native String __EXT_JNI__sdl_gamepad_last_error();
    public static native double __EXT_JNI__sdl_gamepad_set_hint(String name, String value);
    public static native double __EXT_JNI__sdl_gamepad_set_exclusive(double exclusive);
    public static native double __EXT_JNI__sdl_gamepad_count();
    public static native double __EXT_JNI__sdl_gamepad_at(double index);
    public static native double __EXT_JNI__sdl_gamepad_get_info(double pad, ByteBuffer __ret_buffer, double __ret_buffer_length);
    public static native double __EXT_JNI__sdl_gamepad_is_connected(double pad);
    public static native String __EXT_JNI__sdl_gamepad_get_name(double pad);
    public static native double __EXT_JNI__sdl_gamepad_get_type(double pad);
    public static native double __EXT_JNI__sdl_gamepad_can(double pad, double capability);
    public static native double __EXT_JNI__sdl_gamepad_get_battery(double pad);
    public static native double __EXT_JNI__sdl_gamepad_get_power(double pad);
    public static native double __EXT_JNI__sdl_gamepad_in_slot(double slot);
    public static native double __EXT_JNI__sdl_gamepad_get_slot(double pad);
    public static native double __EXT_JNI__sdl_gamepad_set_slot(double pad, double slot);
    public static native double __EXT_JNI__sdl_gamepad_find_pressed(double button, double without_slot);
    public static native double __EXT_JNI__sdl_gamepad_get_state(double pad, ByteBuffer __ret_buffer, double __ret_buffer_length);
    public static native double __EXT_JNI__sdl_gamepad_button(double pad, double button);
    public static native double __EXT_JNI__sdl_gamepad_button_pressed(double pad, double button);
    public static native double __EXT_JNI__sdl_gamepad_button_released(double pad, double button);
    public static native double __EXT_JNI__sdl_gamepad_button_time(double pad, double button);
    public static native double __EXT_JNI__sdl_gamepad_axis(double pad, double axis);
    public static native double __EXT_JNI__sdl_gamepad_axis_raw(double pad, double axis);
    public static native double __EXT_JNI__sdl_gamepad_set_deadzone(double pad, double stick, double outer, double trigger);
    public static native double __EXT_JNI__sdl_gamepad_set_trigger_point(double pad, double point);
    public static native double __EXT_JNI__sdl_gamepad_get_touch(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length);
    public static native String __EXT_JNI__sdl_gamepad_button_label(double pad, double button);
    public static native String __EXT_JNI__sdl_gamepad_button_glyph(double pad, double button);
    public static native String __EXT_JNI__sdl_gamepad_axis_label(double pad, double axis);
    public static native String __EXT_JNI__sdl_gamepad_axis_glyph(double pad, double axis);
    public static native String __EXT_JNI__sdl_gamepad_type_label(double type, double button);
    public static native String __EXT_JNI__sdl_gamepad_type_glyph(double type, double button);
    public static native String __EXT_JNI__sdl_gamepad_type_name(double type);
    public static native double __EXT_JNI__sdl_gamepad_get_confirm_button(double pad);
    public static native double __EXT_JNI__sdl_gamepad_rumble(double pad, double low, double high, double seconds);
    public static native double __EXT_JNI__sdl_gamepad_rumble_triggers(double pad, double left, double right, double seconds);
    public static native double __EXT_JNI__sdl_gamepad_rumble_stop(double pad);
    public static native double __EXT_JNI__sdl_gamepad_set_light(double pad, double color);
    public static native double __EXT_JNI__sdl_gamepad_set_player_lights(double pad, double lights);
    public static native double __EXT_JNI__sdl_gamepad_set_microphone_light(double pad, double mode);
    public static native double __EXT_JNI__sdl_gamepad_trigger_off(double pad, double side);
    public static native double __EXT_JNI__sdl_gamepad_trigger_feedback(double pad, double side, double start, double strength);
    public static native double __EXT_JNI__sdl_gamepad_trigger_slope(double pad, double side, double start, double finish, double start_strength, double finish_strength);
    public static native double __EXT_JNI__sdl_gamepad_trigger_weapon(double pad, double side, double start, double finish, double strength);
    public static native double __EXT_JNI__sdl_gamepad_trigger_vibration(double pad, double side, double start, double strength, double frequency);
    public static native double __EXT_JNI__sdl_gamepad_trigger_positions(ByteBuffer __arg_buffer, double __arg_buffer_length);
    public static native double __EXT_JNI__sdl_gamepad_trigger_positions_vibration(ByteBuffer __arg_buffer, double __arg_buffer_length);
    public static native double __EXT_JNI__sdl_gamepad_trigger_raw(ByteBuffer __arg_buffer, double __arg_buffer_length);
    public static native double __EXT_JNI__sdl_gamepad_set_sensors(double pad, double on);
    public static native double __EXT_JNI__sdl_gamepad_get_motion(double pad, double source, ByteBuffer __ret_buffer, double __ret_buffer_length);
    public static native double __EXT_JNI__sdl_gamepad_motion_reset(double pad);
    public static native double __EXT_JNI__sdl_gamepad_calibrate(ByteBuffer __arg_buffer, double __arg_buffer_length);
    public static native double __EXT_JNI__sdl_gamepad_calibrate_cancel(double pad);
    public static native double __EXT_JNI__sdl_gamepad_set_auto_calibrate(double pad, double on);
    public static native double __EXT_JNI__sdl_gamepad_set_gyro_offset(double pad, double x, double y, double z);
    public static native double __EXT_JNI__sdl_gamepad_aim_set(ByteBuffer __arg_buffer, double __arg_buffer_length);
    public static native double __EXT_JNI__sdl_gamepad_aim(double pad, ByteBuffer __ret_buffer, double __ret_buffer_length);
    public static native double __EXT_JNI__sdl_gamepad_flick_stick(double pad, double side, double seconds);
    public static native double __EXT_JNI__sdl_gamepad_add_mappings(String text);
    public static native String __EXT_JNI__sdl_gamepad_get_mapping(double pad);
    public static native double __EXT_JNI__sdl_gamepad_set_mapping(double pad, String mapping);
    public static native String __EXT_JNI__sdl_gamepad_export_mappings();
    public static native double __EXT_JNI__sdl_gamepad_capture(ByteBuffer __arg_buffer, double __arg_buffer_length);
    public static native double __EXT_JNI__sdl_gamepad_capture_cancel(double pad);
    public static native double __EXT_JNI__sdl_gamepad_bind(double pad, String target, String source);
    public static native String __EXT_JNI__sdl_gamepad_get_binding(double pad, String target);
    public static native String __EXT_JNI__sdl_gamepad_button_target(double button);
    public static native String __EXT_JNI__sdl_gamepad_axis_target(double axis);
    public static native double __EXT_JNI__sdl_gamepad_raw_axis_count(double pad);
    public static native double __EXT_JNI__sdl_gamepad_raw_button_count(double pad);
    public static native double __EXT_JNI__sdl_gamepad_raw_hat_count(double pad);
    public static native double __EXT_JNI__sdl_gamepad_raw_axis(double pad, double axis);
    public static native double __EXT_JNI__sdl_gamepad_raw_button(double pad, double button);
    public static native double __EXT_JNI__sdl_gamepad_raw_hat(double pad, double hat);
    public static native double __EXT_JNI__sdl_gamepad_force_can(double pad, double force);
    public static native double __EXT_JNI__sdl_gamepad_force_create(ByteBuffer __arg_buffer, double __arg_buffer_length);
    public static native double __EXT_JNI__sdl_gamepad_force_update(ByteBuffer __arg_buffer, double __arg_buffer_length);
    public static native double __EXT_JNI__sdl_gamepad_force_run(double pad, double effect, double times);
    public static native double __EXT_JNI__sdl_gamepad_force_stop(double pad, double effect);
    public static native double __EXT_JNI__sdl_gamepad_force_destroy(double pad, double effect);
    public static native double __EXT_JNI__sdl_gamepad_force_set_gain(double pad, double gain);
    public static native double __EXT_JNI__sdl_gamepad_force_set_center(double pad, double strength);
    public static native double __EXT_JNI__sdl_gamepad_virtual_create(ByteBuffer __arg_buffer, double __arg_buffer_length);
    public static native double __EXT_JNI__sdl_gamepad_virtual_destroy(double pad);
    public static native double __EXT_JNI__sdl_gamepad_virtual_button(double pad, double button, double down);
    public static native double __EXT_JNI__sdl_gamepad_virtual_axis(double pad, double axis, double value);
    public static native double __EXT_JNI__sdl_gamepad_virtual_touch(double pad, double finger, double down, double x, double y);
    public static native double __EXT_JNI__sdl_gamepad_virtual_motion(double pad, double seconds, double gyro_x, double gyro_y, double gyro_z, double accel_x, double accel_y, double accel_z);
    public static native double __EXT_JNI__sdl_gamepad_virtual_raw(double pad, double kind, double index, double value);
    public static native double __EXT_JNI__sdl_gamepad_virtual_get_output(double pad, ByteBuffer __ret_buffer, double __ret_buffer_length);
}