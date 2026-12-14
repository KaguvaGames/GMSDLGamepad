// ##### extgen :: Auto-generated file do not edit!! #####

#include "GMSDLGamepadInternal_native.h"
#include "GMSDLGamepadInternal_exports.h"

using namespace gm_structs;
using namespace gm::wire::codec;

static gm::runtime::DispatchQueue __dispatch_queue;

// Internal function used for fetching dispatched function calls to GML
GMEXPORT double __EXT_NATIVE__GMSDLGamepad_invocation_handler(char* __ret_buffer, double __ret_buffer_length)
{
    gm::byteio::BufferWriter __bw{ __ret_buffer, static_cast<size_t>(__ret_buffer_length) };
    return __dispatch_queue.fetch(__bw);
}

GMEXPORT char* __EXT_NATIVE__sdl_gamepad_get_version()
{
    static std::string __result;
    __result = sdl_gamepad_get_version();
    return (char*)__result.c_str();
}

GMEXPORT char* __EXT_NATIVE__sdl_gamepad_get_sdl_version()
{
    static std::string __result;
    __result = sdl_gamepad_get_sdl_version();
    return (char*)__result.c_str();
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_init(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: options, type: optional<struct SdlGamepadOptions>
    std::optional<gm_structs::SdlGamepadOptions> options = gm::wire::codec::readOptional<gm_structs::SdlGamepadOptions>(__br);

    // field: callback, type: optional<Function>
    std::optional<gm::wire::GMFunction> callback = std::nullopt;
    if (gm::wire::codec::readValue<bool>(__br))
    {
        callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);
    }

    auto&& __result = sdl_gamepad_init(options, callback);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_is_ready()
{
    auto&& __result = sdl_gamepad_is_ready();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_shutdown()
{
    sdl_gamepad_shutdown();
    return 0;
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_update()
{
    auto&& __result = sdl_gamepad_update();
    return static_cast<double>(__result);
}

GMEXPORT char* __EXT_NATIVE__sdl_gamepad_last_error()
{
    static std::string __result;
    __result = sdl_gamepad_last_error();
    return (char*)__result.c_str();
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_set_hint(char* name, char* value)
{
    auto&& __result = sdl_gamepad_set_hint(name, value);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_set_exclusive(double exclusive)
{
    auto&& __result = sdl_gamepad_set_exclusive(static_cast<bool>(exclusive));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_count()
{
    auto&& __result = sdl_gamepad_count();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_at(double index)
{
    auto&& __result = sdl_gamepad_at(static_cast<std::int32_t>(index));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_get_info(double pad, char* __ret_buffer, double __ret_buffer_length)
{
    auto&& __result = sdl_gamepad_get_info(static_cast<double>(pad));
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: optional<struct SdlGamepadInfo>
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_is_connected(double pad)
{
    auto&& __result = sdl_gamepad_is_connected(static_cast<double>(pad));
    return static_cast<double>(__result);
}

GMEXPORT char* __EXT_NATIVE__sdl_gamepad_get_name(double pad)
{
    static std::string __result;
    __result = sdl_gamepad_get_name(static_cast<double>(pad));
    return (char*)__result.c_str();
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_get_type(double pad)
{
    auto&& __result = sdl_gamepad_get_type(static_cast<double>(pad));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_can(double pad, double capability)
{
    auto&& __result = sdl_gamepad_can(static_cast<double>(pad), static_cast<std::int32_t>(capability));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_get_battery(double pad)
{
    auto&& __result = sdl_gamepad_get_battery(static_cast<double>(pad));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_get_power(double pad)
{
    auto&& __result = sdl_gamepad_get_power(static_cast<double>(pad));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_in_slot(double slot)
{
    auto&& __result = sdl_gamepad_in_slot(static_cast<std::int32_t>(slot));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_get_slot(double pad)
{
    auto&& __result = sdl_gamepad_get_slot(static_cast<double>(pad));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_set_slot(double pad, double slot)
{
    auto&& __result = sdl_gamepad_set_slot(static_cast<double>(pad), static_cast<std::int32_t>(slot));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_find_pressed(double button, double without_slot)
{
    auto&& __result = sdl_gamepad_find_pressed(static_cast<std::int32_t>(button), static_cast<bool>(without_slot));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_get_state(double pad, char* __ret_buffer, double __ret_buffer_length)
{
    auto&& __result = sdl_gamepad_get_state(static_cast<double>(pad));
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: optional<struct SdlGamepadState>
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_button(double pad, double button)
{
    auto&& __result = sdl_gamepad_button(static_cast<double>(pad), static_cast<std::int32_t>(button));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_button_pressed(double pad, double button)
{
    auto&& __result = sdl_gamepad_button_pressed(static_cast<double>(pad), static_cast<std::int32_t>(button));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_button_released(double pad, double button)
{
    auto&& __result = sdl_gamepad_button_released(static_cast<double>(pad), static_cast<std::int32_t>(button));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_button_time(double pad, double button)
{
    auto&& __result = sdl_gamepad_button_time(static_cast<double>(pad), static_cast<std::int32_t>(button));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_axis(double pad, double axis)
{
    auto&& __result = sdl_gamepad_axis(static_cast<double>(pad), static_cast<std::int32_t>(axis));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_axis_raw(double pad, double axis)
{
    auto&& __result = sdl_gamepad_axis_raw(static_cast<double>(pad), static_cast<std::int32_t>(axis));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_set_deadzone(double pad, double stick, double outer, double trigger)
{
    auto&& __result = sdl_gamepad_set_deadzone(static_cast<double>(pad), static_cast<double>(stick), static_cast<double>(outer), static_cast<double>(trigger));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_set_trigger_point(double pad, double point)
{
    auto&& __result = sdl_gamepad_set_trigger_point(static_cast<double>(pad), static_cast<double>(point));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_get_touch(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: pad, type: Float64
    double pad = gm::wire::codec::readValue<double>(__br);

    // field: touchpad, type: Int32
    std::int32_t touchpad = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: finger, type: Int32
    std::int32_t finger = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = sdl_gamepad_get_touch(pad, touchpad, finger);
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: optional<struct SdlGamepadTouch>
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT char* __EXT_NATIVE__sdl_gamepad_button_label(double pad, double button)
{
    static std::string __result;
    __result = sdl_gamepad_button_label(static_cast<double>(pad), static_cast<std::int32_t>(button));
    return (char*)__result.c_str();
}

GMEXPORT char* __EXT_NATIVE__sdl_gamepad_button_glyph(double pad, double button)
{
    static std::string __result;
    __result = sdl_gamepad_button_glyph(static_cast<double>(pad), static_cast<std::int32_t>(button));
    return (char*)__result.c_str();
}

GMEXPORT char* __EXT_NATIVE__sdl_gamepad_axis_label(double pad, double axis)
{
    static std::string __result;
    __result = sdl_gamepad_axis_label(static_cast<double>(pad), static_cast<std::int32_t>(axis));
    return (char*)__result.c_str();
}

GMEXPORT char* __EXT_NATIVE__sdl_gamepad_axis_glyph(double pad, double axis)
{
    static std::string __result;
    __result = sdl_gamepad_axis_glyph(static_cast<double>(pad), static_cast<std::int32_t>(axis));
    return (char*)__result.c_str();
}

GMEXPORT char* __EXT_NATIVE__sdl_gamepad_type_label(double type, double button)
{
    static std::string __result;
    __result = sdl_gamepad_type_label(static_cast<std::int32_t>(type), static_cast<std::int32_t>(button));
    return (char*)__result.c_str();
}

GMEXPORT char* __EXT_NATIVE__sdl_gamepad_type_glyph(double type, double button)
{
    static std::string __result;
    __result = sdl_gamepad_type_glyph(static_cast<std::int32_t>(type), static_cast<std::int32_t>(button));
    return (char*)__result.c_str();
}

GMEXPORT char* __EXT_NATIVE__sdl_gamepad_type_name(double type)
{
    static std::string __result;
    __result = sdl_gamepad_type_name(static_cast<std::int32_t>(type));
    return (char*)__result.c_str();
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_get_confirm_button(double pad)
{
    auto&& __result = sdl_gamepad_get_confirm_button(static_cast<double>(pad));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_rumble(double pad, double low, double high, double seconds)
{
    auto&& __result = sdl_gamepad_rumble(static_cast<double>(pad), static_cast<double>(low), static_cast<double>(high), static_cast<double>(seconds));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_rumble_triggers(double pad, double left, double right, double seconds)
{
    auto&& __result = sdl_gamepad_rumble_triggers(static_cast<double>(pad), static_cast<double>(left), static_cast<double>(right), static_cast<double>(seconds));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_rumble_stop(double pad)
{
    auto&& __result = sdl_gamepad_rumble_stop(static_cast<double>(pad));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_set_light(double pad, double color)
{
    auto&& __result = sdl_gamepad_set_light(static_cast<double>(pad), static_cast<double>(color));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_set_player_lights(double pad, double lights)
{
    auto&& __result = sdl_gamepad_set_player_lights(static_cast<double>(pad), static_cast<std::int32_t>(lights));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_set_microphone_light(double pad, double mode)
{
    auto&& __result = sdl_gamepad_set_microphone_light(static_cast<double>(pad), static_cast<std::int32_t>(mode));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_trigger_off(double pad, double side)
{
    auto&& __result = sdl_gamepad_trigger_off(static_cast<double>(pad), static_cast<std::int32_t>(side));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_trigger_feedback(double pad, double side, double start, double strength)
{
    auto&& __result = sdl_gamepad_trigger_feedback(static_cast<double>(pad), static_cast<std::int32_t>(side), static_cast<std::int32_t>(start), static_cast<std::int32_t>(strength));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_trigger_slope(double pad, double side, double start, double finish, double start_strength, double finish_strength)
{
    auto&& __result = sdl_gamepad_trigger_slope(static_cast<double>(pad), static_cast<std::int32_t>(side), static_cast<std::int32_t>(start), static_cast<std::int32_t>(finish), static_cast<std::int32_t>(start_strength), static_cast<std::int32_t>(finish_strength));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_trigger_weapon(double pad, double side, double start, double finish, double strength)
{
    auto&& __result = sdl_gamepad_trigger_weapon(static_cast<double>(pad), static_cast<std::int32_t>(side), static_cast<std::int32_t>(start), static_cast<std::int32_t>(finish), static_cast<std::int32_t>(strength));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_trigger_vibration(double pad, double side, double start, double strength, double frequency)
{
    auto&& __result = sdl_gamepad_trigger_vibration(static_cast<double>(pad), static_cast<std::int32_t>(side), static_cast<std::int32_t>(start), static_cast<std::int32_t>(strength), static_cast<std::int32_t>(frequency));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_trigger_positions(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: pad, type: Float64
    double pad = gm::wire::codec::readValue<double>(__br);

    // field: side, type: Int32
    std::int32_t side = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: strengths, type: Float64[]
    std::vector<double> strengths = gm::wire::codec::readVector<double>(__br);

    auto&& __result = sdl_gamepad_trigger_positions(pad, side, strengths);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_trigger_positions_vibration(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: pad, type: Float64
    double pad = gm::wire::codec::readValue<double>(__br);

    // field: side, type: Int32
    std::int32_t side = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: strengths, type: Float64[]
    std::vector<double> strengths = gm::wire::codec::readVector<double>(__br);

    // field: frequency, type: Int32
    std::int32_t frequency = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = sdl_gamepad_trigger_positions_vibration(pad, side, strengths, frequency);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_trigger_raw(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: pad, type: Float64
    double pad = gm::wire::codec::readValue<double>(__br);

    // field: side, type: Int32
    std::int32_t side = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: bytes, type: Float64[]
    std::vector<double> bytes = gm::wire::codec::readVector<double>(__br);

    auto&& __result = sdl_gamepad_trigger_raw(pad, side, bytes);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_set_sensors(double pad, double on)
{
    auto&& __result = sdl_gamepad_set_sensors(static_cast<double>(pad), static_cast<bool>(on));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_get_motion(double pad, double source, char* __ret_buffer, double __ret_buffer_length)
{
    auto&& __result = sdl_gamepad_get_motion(static_cast<double>(pad), static_cast<std::int32_t>(source));
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: optional<struct SdlGamepadMotionState>
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_motion_reset(double pad)
{
    auto&& __result = sdl_gamepad_motion_reset(static_cast<double>(pad));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_calibrate(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: pad, type: Float64
    double pad = gm::wire::codec::readValue<double>(__br);

    // field: seconds, type: Float64
    double seconds = gm::wire::codec::readValue<double>(__br);

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    auto&& __result = sdl_gamepad_calibrate(pad, seconds, callback);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_calibrate_cancel(double pad)
{
    auto&& __result = sdl_gamepad_calibrate_cancel(static_cast<double>(pad));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_set_auto_calibrate(double pad, double on)
{
    auto&& __result = sdl_gamepad_set_auto_calibrate(static_cast<double>(pad), static_cast<bool>(on));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_set_gyro_offset(double pad, double x, double y, double z)
{
    auto&& __result = sdl_gamepad_set_gyro_offset(static_cast<double>(pad), static_cast<double>(x), static_cast<double>(y), static_cast<double>(z));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_aim_set(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: pad, type: Float64
    double pad = gm::wire::codec::readValue<double>(__br);

    // field: settings, type: optional<struct SdlGamepadAimSettings>
    std::optional<gm_structs::SdlGamepadAimSettings> settings = gm::wire::codec::readOptional<gm_structs::SdlGamepadAimSettings>(__br);

    auto&& __result = sdl_gamepad_aim_set(pad, settings);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_aim(double pad, char* __ret_buffer, double __ret_buffer_length)
{
    auto&& __result = sdl_gamepad_aim(static_cast<double>(pad));
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: optional<struct SdlGamepadAim>
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_flick_stick(double pad, double side, double seconds)
{
    auto&& __result = sdl_gamepad_flick_stick(static_cast<double>(pad), static_cast<std::int32_t>(side), static_cast<double>(seconds));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_add_mappings(char* text)
{
    auto&& __result = sdl_gamepad_add_mappings(text);
    return static_cast<double>(__result);
}

GMEXPORT char* __EXT_NATIVE__sdl_gamepad_get_mapping(double pad)
{
    static std::string __result;
    __result = sdl_gamepad_get_mapping(static_cast<double>(pad));
    return (char*)__result.c_str();
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_set_mapping(double pad, char* mapping)
{
    auto&& __result = sdl_gamepad_set_mapping(static_cast<double>(pad), mapping);
    return static_cast<double>(__result);
}

GMEXPORT char* __EXT_NATIVE__sdl_gamepad_export_mappings()
{
    static std::string __result;
    __result = sdl_gamepad_export_mappings();
    return (char*)__result.c_str();
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_capture(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: pad, type: Float64
    double pad = gm::wire::codec::readValue<double>(__br);

    // field: seconds, type: Float64
    double seconds = gm::wire::codec::readValue<double>(__br);

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    auto&& __result = sdl_gamepad_capture(pad, seconds, callback);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_capture_cancel(double pad)
{
    auto&& __result = sdl_gamepad_capture_cancel(static_cast<double>(pad));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_bind(double pad, char* target, char* source)
{
    auto&& __result = sdl_gamepad_bind(static_cast<double>(pad), target, source);
    return static_cast<double>(__result);
}

GMEXPORT char* __EXT_NATIVE__sdl_gamepad_get_binding(double pad, char* target)
{
    static std::string __result;
    __result = sdl_gamepad_get_binding(static_cast<double>(pad), target);
    return (char*)__result.c_str();
}

GMEXPORT char* __EXT_NATIVE__sdl_gamepad_button_target(double button)
{
    static std::string __result;
    __result = sdl_gamepad_button_target(static_cast<std::int32_t>(button));
    return (char*)__result.c_str();
}

GMEXPORT char* __EXT_NATIVE__sdl_gamepad_axis_target(double axis)
{
    static std::string __result;
    __result = sdl_gamepad_axis_target(static_cast<std::int32_t>(axis));
    return (char*)__result.c_str();
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_raw_axis_count(double pad)
{
    auto&& __result = sdl_gamepad_raw_axis_count(static_cast<double>(pad));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_raw_button_count(double pad)
{
    auto&& __result = sdl_gamepad_raw_button_count(static_cast<double>(pad));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_raw_hat_count(double pad)
{
    auto&& __result = sdl_gamepad_raw_hat_count(static_cast<double>(pad));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_raw_axis(double pad, double axis)
{
    auto&& __result = sdl_gamepad_raw_axis(static_cast<double>(pad), static_cast<std::int32_t>(axis));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_raw_button(double pad, double button)
{
    auto&& __result = sdl_gamepad_raw_button(static_cast<double>(pad), static_cast<std::int32_t>(button));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_raw_hat(double pad, double hat)
{
    auto&& __result = sdl_gamepad_raw_hat(static_cast<double>(pad), static_cast<std::int32_t>(hat));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_force_can(double pad, double force)
{
    auto&& __result = sdl_gamepad_force_can(static_cast<double>(pad), static_cast<std::int32_t>(force));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_force_create(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: pad, type: Float64
    double pad = gm::wire::codec::readValue<double>(__br);

    // field: force, type: Int32
    std::int32_t force = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: settings, type: optional<struct SdlGamepadForceSettings>
    std::optional<gm_structs::SdlGamepadForceSettings> settings = gm::wire::codec::readOptional<gm_structs::SdlGamepadForceSettings>(__br);

    auto&& __result = sdl_gamepad_force_create(pad, force, settings);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_force_update(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: pad, type: Float64
    double pad = gm::wire::codec::readValue<double>(__br);

    // field: effect, type: Int32
    std::int32_t effect = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: settings, type: optional<struct SdlGamepadForceSettings>
    std::optional<gm_structs::SdlGamepadForceSettings> settings = gm::wire::codec::readOptional<gm_structs::SdlGamepadForceSettings>(__br);

    auto&& __result = sdl_gamepad_force_update(pad, effect, settings);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_force_run(double pad, double effect, double times)
{
    auto&& __result = sdl_gamepad_force_run(static_cast<double>(pad), static_cast<std::int32_t>(effect), static_cast<std::int32_t>(times));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_force_stop(double pad, double effect)
{
    auto&& __result = sdl_gamepad_force_stop(static_cast<double>(pad), static_cast<std::int32_t>(effect));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_force_destroy(double pad, double effect)
{
    auto&& __result = sdl_gamepad_force_destroy(static_cast<double>(pad), static_cast<std::int32_t>(effect));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_force_set_gain(double pad, double gain)
{
    auto&& __result = sdl_gamepad_force_set_gain(static_cast<double>(pad), static_cast<double>(gain));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_force_set_center(double pad, double strength)
{
    auto&& __result = sdl_gamepad_force_set_center(static_cast<double>(pad), static_cast<double>(strength));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_virtual_create(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: options, type: optional<struct SdlGamepadVirtualOptions>
    std::optional<gm_structs::SdlGamepadVirtualOptions> options = gm::wire::codec::readOptional<gm_structs::SdlGamepadVirtualOptions>(__br);

    auto&& __result = sdl_gamepad_virtual_create(options);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_virtual_destroy(double pad)
{
    auto&& __result = sdl_gamepad_virtual_destroy(static_cast<double>(pad));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_virtual_button(double pad, double button, double down)
{
    auto&& __result = sdl_gamepad_virtual_button(static_cast<double>(pad), static_cast<std::int32_t>(button), static_cast<bool>(down));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_virtual_axis(double pad, double axis, double value)
{
    auto&& __result = sdl_gamepad_virtual_axis(static_cast<double>(pad), static_cast<std::int32_t>(axis), static_cast<double>(value));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_virtual_touch(double pad, double finger, double down, double x, double y)
{
    auto&& __result = sdl_gamepad_virtual_touch(static_cast<double>(pad), static_cast<std::int32_t>(finger), static_cast<bool>(down), static_cast<double>(x), static_cast<double>(y));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_virtual_motion(double pad, double seconds, double gyro_x, double gyro_y, double gyro_z, double accel_x, double accel_y, double accel_z)
{
    auto&& __result = sdl_gamepad_virtual_motion(static_cast<double>(pad), static_cast<double>(seconds), static_cast<double>(gyro_x), static_cast<double>(gyro_y), static_cast<double>(gyro_z), static_cast<double>(accel_x), static_cast<double>(accel_y), static_cast<double>(accel_z));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_virtual_raw(double pad, double kind, double index, double value)
{
    auto&& __result = sdl_gamepad_virtual_raw(static_cast<double>(pad), static_cast<std::int32_t>(kind), static_cast<std::int32_t>(index), static_cast<double>(value));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__sdl_gamepad_virtual_get_output(double pad, char* __ret_buffer, double __ret_buffer_length)
{
    auto&& __result = sdl_gamepad_virtual_get_output(static_cast<double>(pad));
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: optional<struct SdlGamepadVirtualOutput>
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

