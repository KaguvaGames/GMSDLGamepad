// ##### extgen :: Auto-generated file do not edit!! #####

#import "GMSDLGamepadInternal_ios.h"
#import "native/GMSDLGamepadInternal_exports.h"
#import <objc/runtime.h>


extern "C" const char* extOptGetString(char* _ext, char* _opt);

// Adapter: matches const signature expected by the C++ API
static const char* ExtOptGetString(const char* ext, const char* opt)
{
    return extOptGetString(const_cast<char*>(ext), const_cast<char*>(opt));
}

static BOOL GMIsSubclassOf(Class cls, Class base)
{
    for (Class c = cls; c != Nil; c = class_getSuperclass(c)) {
        if (c == base) return YES;
    }
    return NO;
}

static void GMInjectSelectorsIntoSubclass(Class subclass, Class base)
{
    // Build set of methods already defined on subclass
    unsigned subCount = 0;
    Method *subList = class_copyMethodList(subclass, &subCount);

    CFMutableSetRef owned = CFSetCreateMutable(kCFAllocatorDefault, 0, NULL);
    for (unsigned i = 0; i < subCount; ++i) {
        CFSetAddValue(owned, method_getName(subList[i]));
    }

    // Walk base class methods
    unsigned baseCount = 0;
    Method *baseList = class_copyMethodList(base, &baseCount);

    for (unsigned i = 0; i < baseCount; ++i) {
        SEL sel = method_getName(baseList[i]);
        const char *name = sel_getName(sel);

        // Only inject extension selectors (methods prefixed with __EXT_NATIVE__)
        if (!name || strncmp(name, "__EXT_NATIVE__", 13) != 0) continue;

        // Add only if subclass doesn't already have it
        if (!CFSetContainsValue(owned, sel)) {
            IMP imp = method_getImplementation(baseList[i]);
            const char *types = method_getTypeEncoding(baseList[i]);
            if (class_addMethod(subclass, sel, imp, types)) {
                CFSetAddValue(owned, sel);
            }
        }
    }

    if (subList) free(subList);
    if (baseList) free(baseList);
    if (owned) CFRelease(owned);
}

@implementation GMSDLGamepadInternal

+ (void)load
{
    // Find all loaded classes
    int num = objc_getClassList(NULL, 0);
    if (num <= 0) return;

    Class *classes = (Class *)malloc(sizeof(Class) * (unsigned)num);
    num = objc_getClassList(classes, num);

    Class base = [GMSDLGamepadInternal class];

    for (int i = 0; i < num; ++i) {
        Class cls = classes[i];
        if (cls == base) continue;

        // We only care about direct or indirect subclasses
        if (GMIsSubclassOf(cls, base)) {
            GMInjectSelectorsIntoSubclass(cls, base);
        }
    }

    free(classes);

    gm::details::GMRTRunnerInterface ri{};
    ri.ExtOptGetString = &ExtOptGetString;
    GMExtensionInitialise(&ri, sizeof(ri));
}

- (char*)__EXT_NATIVE__sdl_gamepad_get_version
{
    return __EXT_NATIVE__sdl_gamepad_get_version();
}
- (char*)__EXT_NATIVE__sdl_gamepad_get_sdl_version
{
    return __EXT_NATIVE__sdl_gamepad_get_sdl_version();
}
- (double)__EXT_NATIVE__sdl_gamepad_init:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__sdl_gamepad_init(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__sdl_gamepad_is_ready
{
    return __EXT_NATIVE__sdl_gamepad_is_ready();
}
- (double)__EXT_NATIVE__sdl_gamepad_shutdown
{
    return __EXT_NATIVE__sdl_gamepad_shutdown();
}
- (double)__EXT_NATIVE__sdl_gamepad_update
{
    return __EXT_NATIVE__sdl_gamepad_update();
}
- (char*)__EXT_NATIVE__sdl_gamepad_last_error
{
    return __EXT_NATIVE__sdl_gamepad_last_error();
}
- (double)__EXT_NATIVE__sdl_gamepad_set_hint:(char*)name arg1:(char*)value
{
    return __EXT_NATIVE__sdl_gamepad_set_hint(name, value);
}
- (double)__EXT_NATIVE__sdl_gamepad_set_exclusive:(double)exclusive
{
    return __EXT_NATIVE__sdl_gamepad_set_exclusive(exclusive);
}
- (double)__EXT_NATIVE__sdl_gamepad_count
{
    return __EXT_NATIVE__sdl_gamepad_count();
}
- (double)__EXT_NATIVE__sdl_gamepad_at:(double)index
{
    return __EXT_NATIVE__sdl_gamepad_at(index);
}
- (double)__EXT_NATIVE__sdl_gamepad_get_info:(double)pad arg1:(char*)__ret_buffer arg2:(double)__ret_buffer_length
{
    return __EXT_NATIVE__sdl_gamepad_get_info(pad, __ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__sdl_gamepad_is_connected:(double)pad
{
    return __EXT_NATIVE__sdl_gamepad_is_connected(pad);
}
- (char*)__EXT_NATIVE__sdl_gamepad_get_name:(double)pad
{
    return __EXT_NATIVE__sdl_gamepad_get_name(pad);
}
- (double)__EXT_NATIVE__sdl_gamepad_get_type:(double)pad
{
    return __EXT_NATIVE__sdl_gamepad_get_type(pad);
}
- (double)__EXT_NATIVE__sdl_gamepad_can:(double)pad arg1:(double)capability
{
    return __EXT_NATIVE__sdl_gamepad_can(pad, capability);
}
- (double)__EXT_NATIVE__sdl_gamepad_get_battery:(double)pad
{
    return __EXT_NATIVE__sdl_gamepad_get_battery(pad);
}
- (double)__EXT_NATIVE__sdl_gamepad_get_power:(double)pad
{
    return __EXT_NATIVE__sdl_gamepad_get_power(pad);
}
- (double)__EXT_NATIVE__sdl_gamepad_in_slot:(double)slot
{
    return __EXT_NATIVE__sdl_gamepad_in_slot(slot);
}
- (double)__EXT_NATIVE__sdl_gamepad_get_slot:(double)pad
{
    return __EXT_NATIVE__sdl_gamepad_get_slot(pad);
}
- (double)__EXT_NATIVE__sdl_gamepad_set_slot:(double)pad arg1:(double)slot
{
    return __EXT_NATIVE__sdl_gamepad_set_slot(pad, slot);
}
- (double)__EXT_NATIVE__sdl_gamepad_find_pressed:(double)button arg1:(double)without_slot
{
    return __EXT_NATIVE__sdl_gamepad_find_pressed(button, without_slot);
}
- (double)__EXT_NATIVE__sdl_gamepad_get_state:(double)pad arg1:(char*)__ret_buffer arg2:(double)__ret_buffer_length
{
    return __EXT_NATIVE__sdl_gamepad_get_state(pad, __ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__sdl_gamepad_button:(double)pad arg1:(double)button
{
    return __EXT_NATIVE__sdl_gamepad_button(pad, button);
}
- (double)__EXT_NATIVE__sdl_gamepad_button_pressed:(double)pad arg1:(double)button
{
    return __EXT_NATIVE__sdl_gamepad_button_pressed(pad, button);
}
- (double)__EXT_NATIVE__sdl_gamepad_button_released:(double)pad arg1:(double)button
{
    return __EXT_NATIVE__sdl_gamepad_button_released(pad, button);
}
- (double)__EXT_NATIVE__sdl_gamepad_button_time:(double)pad arg1:(double)button
{
    return __EXT_NATIVE__sdl_gamepad_button_time(pad, button);
}
- (double)__EXT_NATIVE__sdl_gamepad_axis:(double)pad arg1:(double)axis
{
    return __EXT_NATIVE__sdl_gamepad_axis(pad, axis);
}
- (double)__EXT_NATIVE__sdl_gamepad_axis_raw:(double)pad arg1:(double)axis
{
    return __EXT_NATIVE__sdl_gamepad_axis_raw(pad, axis);
}
- (double)__EXT_NATIVE__sdl_gamepad_set_deadzone:(double)pad arg1:(double)stick arg2:(double)outer arg3:(double)trigger
{
    return __EXT_NATIVE__sdl_gamepad_set_deadzone(pad, stick, outer, trigger);
}
- (double)__EXT_NATIVE__sdl_gamepad_set_trigger_point:(double)pad arg1:(double)point
{
    return __EXT_NATIVE__sdl_gamepad_set_trigger_point(pad, point);
}
- (double)__EXT_NATIVE__sdl_gamepad_get_touch:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length
{
    return __EXT_NATIVE__sdl_gamepad_get_touch(__arg_buffer, __arg_buffer_length, __ret_buffer, __ret_buffer_length);
}
- (char*)__EXT_NATIVE__sdl_gamepad_button_label:(double)pad arg1:(double)button
{
    return __EXT_NATIVE__sdl_gamepad_button_label(pad, button);
}
- (char*)__EXT_NATIVE__sdl_gamepad_button_glyph:(double)pad arg1:(double)button
{
    return __EXT_NATIVE__sdl_gamepad_button_glyph(pad, button);
}
- (char*)__EXT_NATIVE__sdl_gamepad_axis_label:(double)pad arg1:(double)axis
{
    return __EXT_NATIVE__sdl_gamepad_axis_label(pad, axis);
}
- (char*)__EXT_NATIVE__sdl_gamepad_axis_glyph:(double)pad arg1:(double)axis
{
    return __EXT_NATIVE__sdl_gamepad_axis_glyph(pad, axis);
}
- (char*)__EXT_NATIVE__sdl_gamepad_type_label:(double)type arg1:(double)button
{
    return __EXT_NATIVE__sdl_gamepad_type_label(type, button);
}
- (char*)__EXT_NATIVE__sdl_gamepad_type_glyph:(double)type arg1:(double)button
{
    return __EXT_NATIVE__sdl_gamepad_type_glyph(type, button);
}
- (char*)__EXT_NATIVE__sdl_gamepad_type_name:(double)type
{
    return __EXT_NATIVE__sdl_gamepad_type_name(type);
}
- (double)__EXT_NATIVE__sdl_gamepad_get_confirm_button:(double)pad
{
    return __EXT_NATIVE__sdl_gamepad_get_confirm_button(pad);
}
- (double)__EXT_NATIVE__sdl_gamepad_rumble:(double)pad arg1:(double)low arg2:(double)high arg3:(double)seconds
{
    return __EXT_NATIVE__sdl_gamepad_rumble(pad, low, high, seconds);
}
- (double)__EXT_NATIVE__sdl_gamepad_rumble_triggers:(double)pad arg1:(double)left arg2:(double)right arg3:(double)seconds
{
    return __EXT_NATIVE__sdl_gamepad_rumble_triggers(pad, left, right, seconds);
}
- (double)__EXT_NATIVE__sdl_gamepad_rumble_stop:(double)pad
{
    return __EXT_NATIVE__sdl_gamepad_rumble_stop(pad);
}
- (double)__EXT_NATIVE__sdl_gamepad_set_light:(double)pad arg1:(double)color
{
    return __EXT_NATIVE__sdl_gamepad_set_light(pad, color);
}
- (double)__EXT_NATIVE__sdl_gamepad_set_player_lights:(double)pad arg1:(double)lights
{
    return __EXT_NATIVE__sdl_gamepad_set_player_lights(pad, lights);
}
- (double)__EXT_NATIVE__sdl_gamepad_set_microphone_light:(double)pad arg1:(double)mode
{
    return __EXT_NATIVE__sdl_gamepad_set_microphone_light(pad, mode);
}
- (double)__EXT_NATIVE__sdl_gamepad_trigger_off:(double)pad arg1:(double)side
{
    return __EXT_NATIVE__sdl_gamepad_trigger_off(pad, side);
}
- (double)__EXT_NATIVE__sdl_gamepad_trigger_feedback:(double)pad arg1:(double)side arg2:(double)start arg3:(double)strength
{
    return __EXT_NATIVE__sdl_gamepad_trigger_feedback(pad, side, start, strength);
}
- (double)__EXT_NATIVE__sdl_gamepad_trigger_slope:(double)pad arg1:(double)side arg2:(double)start arg3:(double)finish arg4:(double)start_strength arg5:(double)finish_strength
{
    return __EXT_NATIVE__sdl_gamepad_trigger_slope(pad, side, start, finish, start_strength, finish_strength);
}
- (double)__EXT_NATIVE__sdl_gamepad_trigger_weapon:(double)pad arg1:(double)side arg2:(double)start arg3:(double)finish arg4:(double)strength
{
    return __EXT_NATIVE__sdl_gamepad_trigger_weapon(pad, side, start, finish, strength);
}
- (double)__EXT_NATIVE__sdl_gamepad_trigger_vibration:(double)pad arg1:(double)side arg2:(double)start arg3:(double)strength arg4:(double)frequency
{
    return __EXT_NATIVE__sdl_gamepad_trigger_vibration(pad, side, start, strength, frequency);
}
- (double)__EXT_NATIVE__sdl_gamepad_trigger_positions:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__sdl_gamepad_trigger_positions(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__sdl_gamepad_trigger_positions_vibration:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__sdl_gamepad_trigger_positions_vibration(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__sdl_gamepad_trigger_raw:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__sdl_gamepad_trigger_raw(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__sdl_gamepad_set_sensors:(double)pad arg1:(double)on
{
    return __EXT_NATIVE__sdl_gamepad_set_sensors(pad, on);
}
- (double)__EXT_NATIVE__sdl_gamepad_get_motion:(double)pad arg1:(double)source arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length
{
    return __EXT_NATIVE__sdl_gamepad_get_motion(pad, source, __ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__sdl_gamepad_motion_reset:(double)pad
{
    return __EXT_NATIVE__sdl_gamepad_motion_reset(pad);
}
- (double)__EXT_NATIVE__sdl_gamepad_calibrate:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__sdl_gamepad_calibrate(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__sdl_gamepad_calibrate_cancel:(double)pad
{
    return __EXT_NATIVE__sdl_gamepad_calibrate_cancel(pad);
}
- (double)__EXT_NATIVE__sdl_gamepad_set_auto_calibrate:(double)pad arg1:(double)on
{
    return __EXT_NATIVE__sdl_gamepad_set_auto_calibrate(pad, on);
}
- (double)__EXT_NATIVE__sdl_gamepad_set_gyro_offset:(double)pad arg1:(double)x arg2:(double)y arg3:(double)z
{
    return __EXT_NATIVE__sdl_gamepad_set_gyro_offset(pad, x, y, z);
}
- (double)__EXT_NATIVE__sdl_gamepad_aim_set:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__sdl_gamepad_aim_set(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__sdl_gamepad_aim:(double)pad arg1:(char*)__ret_buffer arg2:(double)__ret_buffer_length
{
    return __EXT_NATIVE__sdl_gamepad_aim(pad, __ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__sdl_gamepad_flick_stick:(double)pad arg1:(double)side arg2:(double)seconds
{
    return __EXT_NATIVE__sdl_gamepad_flick_stick(pad, side, seconds);
}
- (double)__EXT_NATIVE__sdl_gamepad_add_mappings:(char*)text
{
    return __EXT_NATIVE__sdl_gamepad_add_mappings(text);
}
- (char*)__EXT_NATIVE__sdl_gamepad_get_mapping:(double)pad
{
    return __EXT_NATIVE__sdl_gamepad_get_mapping(pad);
}
- (double)__EXT_NATIVE__sdl_gamepad_set_mapping:(double)pad arg1:(char*)mapping
{
    return __EXT_NATIVE__sdl_gamepad_set_mapping(pad, mapping);
}
- (char*)__EXT_NATIVE__sdl_gamepad_export_mappings
{
    return __EXT_NATIVE__sdl_gamepad_export_mappings();
}
- (double)__EXT_NATIVE__sdl_gamepad_capture:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__sdl_gamepad_capture(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__sdl_gamepad_capture_cancel:(double)pad
{
    return __EXT_NATIVE__sdl_gamepad_capture_cancel(pad);
}
- (double)__EXT_NATIVE__sdl_gamepad_bind:(double)pad arg1:(char*)target arg2:(char*)source
{
    return __EXT_NATIVE__sdl_gamepad_bind(pad, target, source);
}
- (char*)__EXT_NATIVE__sdl_gamepad_get_binding:(double)pad arg1:(char*)target
{
    return __EXT_NATIVE__sdl_gamepad_get_binding(pad, target);
}
- (char*)__EXT_NATIVE__sdl_gamepad_button_target:(double)button
{
    return __EXT_NATIVE__sdl_gamepad_button_target(button);
}
- (char*)__EXT_NATIVE__sdl_gamepad_axis_target:(double)axis
{
    return __EXT_NATIVE__sdl_gamepad_axis_target(axis);
}
- (double)__EXT_NATIVE__sdl_gamepad_raw_axis_count:(double)pad
{
    return __EXT_NATIVE__sdl_gamepad_raw_axis_count(pad);
}
- (double)__EXT_NATIVE__sdl_gamepad_raw_button_count:(double)pad
{
    return __EXT_NATIVE__sdl_gamepad_raw_button_count(pad);
}
- (double)__EXT_NATIVE__sdl_gamepad_raw_hat_count:(double)pad
{
    return __EXT_NATIVE__sdl_gamepad_raw_hat_count(pad);
}
- (double)__EXT_NATIVE__sdl_gamepad_raw_axis:(double)pad arg1:(double)axis
{
    return __EXT_NATIVE__sdl_gamepad_raw_axis(pad, axis);
}
- (double)__EXT_NATIVE__sdl_gamepad_raw_button:(double)pad arg1:(double)button
{
    return __EXT_NATIVE__sdl_gamepad_raw_button(pad, button);
}
- (double)__EXT_NATIVE__sdl_gamepad_raw_hat:(double)pad arg1:(double)hat
{
    return __EXT_NATIVE__sdl_gamepad_raw_hat(pad, hat);
}
- (double)__EXT_NATIVE__sdl_gamepad_force_can:(double)pad arg1:(double)force
{
    return __EXT_NATIVE__sdl_gamepad_force_can(pad, force);
}
- (double)__EXT_NATIVE__sdl_gamepad_force_create:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__sdl_gamepad_force_create(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__sdl_gamepad_force_update:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__sdl_gamepad_force_update(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__sdl_gamepad_force_run:(double)pad arg1:(double)effect arg2:(double)times
{
    return __EXT_NATIVE__sdl_gamepad_force_run(pad, effect, times);
}
- (double)__EXT_NATIVE__sdl_gamepad_force_stop:(double)pad arg1:(double)effect
{
    return __EXT_NATIVE__sdl_gamepad_force_stop(pad, effect);
}
- (double)__EXT_NATIVE__sdl_gamepad_force_destroy:(double)pad arg1:(double)effect
{
    return __EXT_NATIVE__sdl_gamepad_force_destroy(pad, effect);
}
- (double)__EXT_NATIVE__sdl_gamepad_force_set_gain:(double)pad arg1:(double)gain
{
    return __EXT_NATIVE__sdl_gamepad_force_set_gain(pad, gain);
}
- (double)__EXT_NATIVE__sdl_gamepad_force_set_center:(double)pad arg1:(double)strength
{
    return __EXT_NATIVE__sdl_gamepad_force_set_center(pad, strength);
}
- (double)__EXT_NATIVE__sdl_gamepad_virtual_create:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__sdl_gamepad_virtual_create(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__sdl_gamepad_virtual_destroy:(double)pad
{
    return __EXT_NATIVE__sdl_gamepad_virtual_destroy(pad);
}
- (double)__EXT_NATIVE__sdl_gamepad_virtual_button:(double)pad arg1:(double)button arg2:(double)down
{
    return __EXT_NATIVE__sdl_gamepad_virtual_button(pad, button, down);
}
- (double)__EXT_NATIVE__sdl_gamepad_virtual_axis:(double)pad arg1:(double)axis arg2:(double)value
{
    return __EXT_NATIVE__sdl_gamepad_virtual_axis(pad, axis, value);
}
- (double)__EXT_NATIVE__sdl_gamepad_virtual_touch:(double)pad arg1:(double)finger arg2:(double)down arg3:(double)x arg4:(double)y
{
    return __EXT_NATIVE__sdl_gamepad_virtual_touch(pad, finger, down, x, y);
}
- (double)__EXT_NATIVE__sdl_gamepad_virtual_motion:(double)pad arg1:(double)seconds arg2:(double)gyro_x arg3:(double)gyro_y arg4:(double)gyro_z arg5:(double)accel_x arg6:(double)accel_y arg7:(double)accel_z
{
    return __EXT_NATIVE__sdl_gamepad_virtual_motion(pad, seconds, gyro_x, gyro_y, gyro_z, accel_x, accel_y, accel_z);
}
- (double)__EXT_NATIVE__sdl_gamepad_virtual_raw:(double)pad arg1:(double)kind arg2:(double)index arg3:(double)value
{
    return __EXT_NATIVE__sdl_gamepad_virtual_raw(pad, kind, index, value);
}
- (double)__EXT_NATIVE__sdl_gamepad_virtual_get_output:(double)pad arg1:(char*)__ret_buffer arg2:(double)__ret_buffer_length
{
    return __EXT_NATIVE__sdl_gamepad_virtual_get_output(pad, __ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__GMSDLGamepad_invocation_handler:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__GMSDLGamepad_invocation_handler(__arg_buffer, __arg_buffer_length);
}
@end

