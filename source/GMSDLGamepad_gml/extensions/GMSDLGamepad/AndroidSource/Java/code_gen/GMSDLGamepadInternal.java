package ${YYAndroidPackageName};
import static com.gamemaker.ExtensionCore.ExtBridge.GMSDLGamepadBridge.*;
import java.lang.String;
import java.nio.ByteBuffer;

public class GMSDLGamepadInternal extends RunnerSocial {
    public double __EXT_NATIVE__GMSDLGamepad_invocation_handler(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__GMSDLGamepad_invocation_handler(__ret_buffer, __ret_buffer_length);
    }
    public String __EXT_NATIVE__sdl_gamepad_get_version()
    {
        return __EXT_JNI__sdl_gamepad_get_version();
    }
    public String __EXT_NATIVE__sdl_gamepad_get_sdl_version()
    {
        return __EXT_JNI__sdl_gamepad_get_sdl_version();
    }
    public double __EXT_NATIVE__sdl_gamepad_init(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__sdl_gamepad_init(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__sdl_gamepad_is_ready()
    {
        return __EXT_JNI__sdl_gamepad_is_ready();
    }
    public double __EXT_NATIVE__sdl_gamepad_shutdown()
    {
        return __EXT_JNI__sdl_gamepad_shutdown();
    }
    public double __EXT_NATIVE__sdl_gamepad_update()
    {
        return __EXT_JNI__sdl_gamepad_update();
    }
    public String __EXT_NATIVE__sdl_gamepad_last_error()
    {
        return __EXT_JNI__sdl_gamepad_last_error();
    }
    public double __EXT_NATIVE__sdl_gamepad_set_hint(String name, String value)
    {
        return __EXT_JNI__sdl_gamepad_set_hint(name, value);
    }
    public double __EXT_NATIVE__sdl_gamepad_set_exclusive(double exclusive)
    {
        return __EXT_JNI__sdl_gamepad_set_exclusive(exclusive);
    }
    public double __EXT_NATIVE__sdl_gamepad_count()
    {
        return __EXT_JNI__sdl_gamepad_count();
    }
    public double __EXT_NATIVE__sdl_gamepad_at(double index)
    {
        return __EXT_JNI__sdl_gamepad_at(index);
    }
    public double __EXT_NATIVE__sdl_gamepad_get_info(double pad, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__sdl_gamepad_get_info(pad, __ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__sdl_gamepad_is_connected(double pad)
    {
        return __EXT_JNI__sdl_gamepad_is_connected(pad);
    }
    public String __EXT_NATIVE__sdl_gamepad_get_name(double pad)
    {
        return __EXT_JNI__sdl_gamepad_get_name(pad);
    }
    public double __EXT_NATIVE__sdl_gamepad_get_type(double pad)
    {
        return __EXT_JNI__sdl_gamepad_get_type(pad);
    }
    public double __EXT_NATIVE__sdl_gamepad_can(double pad, double capability)
    {
        return __EXT_JNI__sdl_gamepad_can(pad, capability);
    }
    public double __EXT_NATIVE__sdl_gamepad_get_battery(double pad)
    {
        return __EXT_JNI__sdl_gamepad_get_battery(pad);
    }
    public double __EXT_NATIVE__sdl_gamepad_get_power(double pad)
    {
        return __EXT_JNI__sdl_gamepad_get_power(pad);
    }
    public double __EXT_NATIVE__sdl_gamepad_in_slot(double slot)
    {
        return __EXT_JNI__sdl_gamepad_in_slot(slot);
    }
    public double __EXT_NATIVE__sdl_gamepad_get_slot(double pad)
    {
        return __EXT_JNI__sdl_gamepad_get_slot(pad);
    }
    public double __EXT_NATIVE__sdl_gamepad_set_slot(double pad, double slot)
    {
        return __EXT_JNI__sdl_gamepad_set_slot(pad, slot);
    }
    public double __EXT_NATIVE__sdl_gamepad_find_pressed(double button, double without_slot)
    {
        return __EXT_JNI__sdl_gamepad_find_pressed(button, without_slot);
    }
    public double __EXT_NATIVE__sdl_gamepad_get_state(double pad, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__sdl_gamepad_get_state(pad, __ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__sdl_gamepad_button(double pad, double button)
    {
        return __EXT_JNI__sdl_gamepad_button(pad, button);
    }
    public double __EXT_NATIVE__sdl_gamepad_button_pressed(double pad, double button)
    {
        return __EXT_JNI__sdl_gamepad_button_pressed(pad, button);
    }
    public double __EXT_NATIVE__sdl_gamepad_button_released(double pad, double button)
    {
        return __EXT_JNI__sdl_gamepad_button_released(pad, button);
    }
    public double __EXT_NATIVE__sdl_gamepad_button_time(double pad, double button)
    {
        return __EXT_JNI__sdl_gamepad_button_time(pad, button);
    }
    public double __EXT_NATIVE__sdl_gamepad_axis(double pad, double axis)
    {
        return __EXT_JNI__sdl_gamepad_axis(pad, axis);
    }
    public double __EXT_NATIVE__sdl_gamepad_axis_raw(double pad, double axis)
    {
        return __EXT_JNI__sdl_gamepad_axis_raw(pad, axis);
    }
    public double __EXT_NATIVE__sdl_gamepad_set_deadzone(double pad, double stick, double outer, double trigger)
    {
        return __EXT_JNI__sdl_gamepad_set_deadzone(pad, stick, outer, trigger);
    }
    public double __EXT_NATIVE__sdl_gamepad_set_trigger_point(double pad, double point)
    {
        return __EXT_JNI__sdl_gamepad_set_trigger_point(pad, point);
    }
    public double __EXT_NATIVE__sdl_gamepad_get_touch(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__sdl_gamepad_get_touch(__arg_buffer, __arg_buffer_length, __ret_buffer, __ret_buffer_length);
    }
    public String __EXT_NATIVE__sdl_gamepad_button_label(double pad, double button)
    {
        return __EXT_JNI__sdl_gamepad_button_label(pad, button);
    }
    public String __EXT_NATIVE__sdl_gamepad_button_glyph(double pad, double button)
    {
        return __EXT_JNI__sdl_gamepad_button_glyph(pad, button);
    }
    public String __EXT_NATIVE__sdl_gamepad_axis_label(double pad, double axis)
    {
        return __EXT_JNI__sdl_gamepad_axis_label(pad, axis);
    }
    public String __EXT_NATIVE__sdl_gamepad_axis_glyph(double pad, double axis)
    {
        return __EXT_JNI__sdl_gamepad_axis_glyph(pad, axis);
    }
    public String __EXT_NATIVE__sdl_gamepad_type_label(double type, double button)
    {
        return __EXT_JNI__sdl_gamepad_type_label(type, button);
    }
    public String __EXT_NATIVE__sdl_gamepad_type_glyph(double type, double button)
    {
        return __EXT_JNI__sdl_gamepad_type_glyph(type, button);
    }
    public String __EXT_NATIVE__sdl_gamepad_type_name(double type)
    {
        return __EXT_JNI__sdl_gamepad_type_name(type);
    }
    public double __EXT_NATIVE__sdl_gamepad_get_confirm_button(double pad)
    {
        return __EXT_JNI__sdl_gamepad_get_confirm_button(pad);
    }
    public double __EXT_NATIVE__sdl_gamepad_rumble(double pad, double low, double high, double seconds)
    {
        return __EXT_JNI__sdl_gamepad_rumble(pad, low, high, seconds);
    }
    public double __EXT_NATIVE__sdl_gamepad_rumble_triggers(double pad, double left, double right, double seconds)
    {
        return __EXT_JNI__sdl_gamepad_rumble_triggers(pad, left, right, seconds);
    }
    public double __EXT_NATIVE__sdl_gamepad_rumble_stop(double pad)
    {
        return __EXT_JNI__sdl_gamepad_rumble_stop(pad);
    }
    public double __EXT_NATIVE__sdl_gamepad_set_light(double pad, double color)
    {
        return __EXT_JNI__sdl_gamepad_set_light(pad, color);
    }
    public double __EXT_NATIVE__sdl_gamepad_set_player_lights(double pad, double lights)
    {
        return __EXT_JNI__sdl_gamepad_set_player_lights(pad, lights);
    }
    public double __EXT_NATIVE__sdl_gamepad_set_microphone_light(double pad, double mode)
    {
        return __EXT_JNI__sdl_gamepad_set_microphone_light(pad, mode);
    }
    public double __EXT_NATIVE__sdl_gamepad_trigger_off(double pad, double side)
    {
        return __EXT_JNI__sdl_gamepad_trigger_off(pad, side);
    }
    public double __EXT_NATIVE__sdl_gamepad_trigger_feedback(double pad, double side, double start, double strength)
    {
        return __EXT_JNI__sdl_gamepad_trigger_feedback(pad, side, start, strength);
    }
    public double __EXT_NATIVE__sdl_gamepad_trigger_slope(double pad, double side, double start, double finish, double start_strength, double finish_strength)
    {
        return __EXT_JNI__sdl_gamepad_trigger_slope(pad, side, start, finish, start_strength, finish_strength);
    }
    public double __EXT_NATIVE__sdl_gamepad_trigger_weapon(double pad, double side, double start, double finish, double strength)
    {
        return __EXT_JNI__sdl_gamepad_trigger_weapon(pad, side, start, finish, strength);
    }
    public double __EXT_NATIVE__sdl_gamepad_trigger_vibration(double pad, double side, double start, double strength, double frequency)
    {
        return __EXT_JNI__sdl_gamepad_trigger_vibration(pad, side, start, strength, frequency);
    }
    public double __EXT_NATIVE__sdl_gamepad_trigger_positions(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__sdl_gamepad_trigger_positions(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__sdl_gamepad_trigger_positions_vibration(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__sdl_gamepad_trigger_positions_vibration(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__sdl_gamepad_trigger_raw(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__sdl_gamepad_trigger_raw(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__sdl_gamepad_set_sensors(double pad, double on)
    {
        return __EXT_JNI__sdl_gamepad_set_sensors(pad, on);
    }
    public double __EXT_NATIVE__sdl_gamepad_get_motion(double pad, double source, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__sdl_gamepad_get_motion(pad, source, __ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__sdl_gamepad_motion_reset(double pad)
    {
        return __EXT_JNI__sdl_gamepad_motion_reset(pad);
    }
    public double __EXT_NATIVE__sdl_gamepad_calibrate(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__sdl_gamepad_calibrate(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__sdl_gamepad_calibrate_cancel(double pad)
    {
        return __EXT_JNI__sdl_gamepad_calibrate_cancel(pad);
    }
    public double __EXT_NATIVE__sdl_gamepad_set_auto_calibrate(double pad, double on)
    {
        return __EXT_JNI__sdl_gamepad_set_auto_calibrate(pad, on);
    }
    public double __EXT_NATIVE__sdl_gamepad_set_gyro_offset(double pad, double x, double y, double z)
    {
        return __EXT_JNI__sdl_gamepad_set_gyro_offset(pad, x, y, z);
    }
    public double __EXT_NATIVE__sdl_gamepad_aim_set(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__sdl_gamepad_aim_set(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__sdl_gamepad_aim(double pad, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__sdl_gamepad_aim(pad, __ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__sdl_gamepad_flick_stick(double pad, double side, double seconds)
    {
        return __EXT_JNI__sdl_gamepad_flick_stick(pad, side, seconds);
    }
    public double __EXT_NATIVE__sdl_gamepad_add_mappings(String text)
    {
        return __EXT_JNI__sdl_gamepad_add_mappings(text);
    }
    public String __EXT_NATIVE__sdl_gamepad_get_mapping(double pad)
    {
        return __EXT_JNI__sdl_gamepad_get_mapping(pad);
    }
    public double __EXT_NATIVE__sdl_gamepad_set_mapping(double pad, String mapping)
    {
        return __EXT_JNI__sdl_gamepad_set_mapping(pad, mapping);
    }
    public String __EXT_NATIVE__sdl_gamepad_export_mappings()
    {
        return __EXT_JNI__sdl_gamepad_export_mappings();
    }
    public double __EXT_NATIVE__sdl_gamepad_capture(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__sdl_gamepad_capture(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__sdl_gamepad_capture_cancel(double pad)
    {
        return __EXT_JNI__sdl_gamepad_capture_cancel(pad);
    }
    public double __EXT_NATIVE__sdl_gamepad_bind(double pad, String target, String source)
    {
        return __EXT_JNI__sdl_gamepad_bind(pad, target, source);
    }
    public String __EXT_NATIVE__sdl_gamepad_get_binding(double pad, String target)
    {
        return __EXT_JNI__sdl_gamepad_get_binding(pad, target);
    }
    public String __EXT_NATIVE__sdl_gamepad_button_target(double button)
    {
        return __EXT_JNI__sdl_gamepad_button_target(button);
    }
    public String __EXT_NATIVE__sdl_gamepad_axis_target(double axis)
    {
        return __EXT_JNI__sdl_gamepad_axis_target(axis);
    }
    public double __EXT_NATIVE__sdl_gamepad_raw_axis_count(double pad)
    {
        return __EXT_JNI__sdl_gamepad_raw_axis_count(pad);
    }
    public double __EXT_NATIVE__sdl_gamepad_raw_button_count(double pad)
    {
        return __EXT_JNI__sdl_gamepad_raw_button_count(pad);
    }
    public double __EXT_NATIVE__sdl_gamepad_raw_hat_count(double pad)
    {
        return __EXT_JNI__sdl_gamepad_raw_hat_count(pad);
    }
    public double __EXT_NATIVE__sdl_gamepad_raw_axis(double pad, double axis)
    {
        return __EXT_JNI__sdl_gamepad_raw_axis(pad, axis);
    }
    public double __EXT_NATIVE__sdl_gamepad_raw_button(double pad, double button)
    {
        return __EXT_JNI__sdl_gamepad_raw_button(pad, button);
    }
    public double __EXT_NATIVE__sdl_gamepad_raw_hat(double pad, double hat)
    {
        return __EXT_JNI__sdl_gamepad_raw_hat(pad, hat);
    }
    public double __EXT_NATIVE__sdl_gamepad_force_can(double pad, double force)
    {
        return __EXT_JNI__sdl_gamepad_force_can(pad, force);
    }
    public double __EXT_NATIVE__sdl_gamepad_force_create(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__sdl_gamepad_force_create(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__sdl_gamepad_force_update(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__sdl_gamepad_force_update(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__sdl_gamepad_force_run(double pad, double effect, double times)
    {
        return __EXT_JNI__sdl_gamepad_force_run(pad, effect, times);
    }
    public double __EXT_NATIVE__sdl_gamepad_force_stop(double pad, double effect)
    {
        return __EXT_JNI__sdl_gamepad_force_stop(pad, effect);
    }
    public double __EXT_NATIVE__sdl_gamepad_force_destroy(double pad, double effect)
    {
        return __EXT_JNI__sdl_gamepad_force_destroy(pad, effect);
    }
    public double __EXT_NATIVE__sdl_gamepad_force_set_gain(double pad, double gain)
    {
        return __EXT_JNI__sdl_gamepad_force_set_gain(pad, gain);
    }
    public double __EXT_NATIVE__sdl_gamepad_force_set_center(double pad, double strength)
    {
        return __EXT_JNI__sdl_gamepad_force_set_center(pad, strength);
    }
    public double __EXT_NATIVE__sdl_gamepad_virtual_create(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__sdl_gamepad_virtual_create(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__sdl_gamepad_virtual_destroy(double pad)
    {
        return __EXT_JNI__sdl_gamepad_virtual_destroy(pad);
    }
    public double __EXT_NATIVE__sdl_gamepad_virtual_button(double pad, double button, double down)
    {
        return __EXT_JNI__sdl_gamepad_virtual_button(pad, button, down);
    }
    public double __EXT_NATIVE__sdl_gamepad_virtual_axis(double pad, double axis, double value)
    {
        return __EXT_JNI__sdl_gamepad_virtual_axis(pad, axis, value);
    }
    public double __EXT_NATIVE__sdl_gamepad_virtual_touch(double pad, double finger, double down, double x, double y)
    {
        return __EXT_JNI__sdl_gamepad_virtual_touch(pad, finger, down, x, y);
    }
    public double __EXT_NATIVE__sdl_gamepad_virtual_motion(double pad, double seconds, double gyro_x, double gyro_y, double gyro_z, double accel_x, double accel_y, double accel_z)
    {
        return __EXT_JNI__sdl_gamepad_virtual_motion(pad, seconds, gyro_x, gyro_y, gyro_z, accel_x, accel_y, accel_z);
    }
    public double __EXT_NATIVE__sdl_gamepad_virtual_raw(double pad, double kind, double index, double value)
    {
        return __EXT_JNI__sdl_gamepad_virtual_raw(pad, kind, index, value);
    }
    public double __EXT_NATIVE__sdl_gamepad_virtual_get_output(double pad, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__sdl_gamepad_virtual_get_output(pad, __ret_buffer, __ret_buffer_length);
    }
}