/**
 * @function_partial sdl_gamepad_get_version
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_get_sdl_version
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_init
 * @param {Struct.SdlGamepadOptions} [options]
 * @param {Function} [callback]
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_is_ready
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_shutdown
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_update
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_last_error
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_set_hint
 * @param {String} name
 * @param {String} value
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_set_exclusive
 * @param {Bool} exclusive
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_count
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_at
 * @param {Real} index
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_get_info
 * @param {Real} pad
 * @returns {Struct.SdlGamepadInfo}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_is_connected
 * @param {Real} pad
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_get_name
 * @param {Real} pad
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_get_type
 * @param {Real} pad
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_can
 * @param {Real} pad
 * @param {Real} capability
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_get_battery
 * @param {Real} pad
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_get_power
 * @param {Real} pad
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_in_slot
 * @param {Real} slot
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_get_slot
 * @param {Real} pad
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_set_slot
 * @param {Real} pad
 * @param {Real} slot
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_find_pressed
 * @param {Real} button
 * @param {Bool} without_slot
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_get_state
 * @param {Real} pad
 * @returns {Struct.SdlGamepadState}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_button
 * @param {Real} pad
 * @param {Real} button
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_button_pressed
 * @param {Real} pad
 * @param {Real} button
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_button_released
 * @param {Real} pad
 * @param {Real} button
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_button_time
 * @param {Real} pad
 * @param {Real} button
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_axis
 * @param {Real} pad
 * @param {Real} axis
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_axis_raw
 * @param {Real} pad
 * @param {Real} axis
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_set_deadzone
 * @param {Real} pad
 * @param {Real} stick
 * @param {Real} outer
 * @param {Real} trigger
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_set_trigger_point
 * @param {Real} pad
 * @param {Real} point
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_get_touch
 * @param {Real} pad
 * @param {Real} touchpad
 * @param {Real} finger
 * @returns {Struct.SdlGamepadTouch}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_button_label
 * @param {Real} pad
 * @param {Real} button
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_button_glyph
 * @param {Real} pad
 * @param {Real} button
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_axis_label
 * @param {Real} pad
 * @param {Real} axis
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_axis_glyph
 * @param {Real} pad
 * @param {Real} axis
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_type_label
 * @param {Real} type
 * @param {Real} button
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_type_glyph
 * @param {Real} type
 * @param {Real} button
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_type_name
 * @param {Real} type
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_get_confirm_button
 * @param {Real} pad
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_rumble
 * @param {Real} pad
 * @param {Real} low
 * @param {Real} high
 * @param {Real} seconds
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_rumble_triggers
 * @param {Real} pad
 * @param {Real} left
 * @param {Real} right
 * @param {Real} seconds
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_rumble_stop
 * @param {Real} pad
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_set_light
 * @param {Real} pad
 * @param {Real} color
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_set_player_lights
 * @param {Real} pad
 * @param {Real} lights
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_set_microphone_light
 * @param {Real} pad
 * @param {Real} mode
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_trigger_off
 * @param {Real} pad
 * @param {Real} side
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_trigger_feedback
 * @param {Real} pad
 * @param {Real} side
 * @param {Real} start
 * @param {Real} strength
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_trigger_slope
 * @param {Real} pad
 * @param {Real} side
 * @param {Real} start
 * @param {Real} finish
 * @param {Real} start_strength
 * @param {Real} finish_strength
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_trigger_weapon
 * @param {Real} pad
 * @param {Real} side
 * @param {Real} start
 * @param {Real} finish
 * @param {Real} strength
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_trigger_vibration
 * @param {Real} pad
 * @param {Real} side
 * @param {Real} start
 * @param {Real} strength
 * @param {Real} frequency
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_trigger_positions
 * @param {Real} pad
 * @param {Real} side
 * @param {Array[Real]} strengths
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_trigger_positions_vibration
 * @param {Real} pad
 * @param {Real} side
 * @param {Array[Real]} strengths
 * @param {Real} frequency
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_trigger_raw
 * @param {Real} pad
 * @param {Real} side
 * @param {Array[Real]} bytes
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_set_sensors
 * @param {Real} pad
 * @param {Bool} on
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_get_motion
 * @param {Real} pad
 * @param {Real} source
 * @returns {Struct.SdlGamepadMotionState}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_motion_reset
 * @param {Real} pad
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_calibrate
 * @param {Real} pad
 * @param {Real} seconds
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_calibrate_cancel
 * @param {Real} pad
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_set_auto_calibrate
 * @param {Real} pad
 * @param {Bool} on
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_set_gyro_offset
 * @param {Real} pad
 * @param {Real} x
 * @param {Real} y
 * @param {Real} z
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_aim_set
 * @param {Real} pad
 * @param {Struct.SdlGamepadAimSettings} [settings]
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_aim
 * @param {Real} pad
 * @returns {Struct.SdlGamepadAim}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_flick_stick
 * @param {Real} pad
 * @param {Real} side
 * @param {Real} seconds
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_add_mappings
 * @param {String} text
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_get_mapping
 * @param {Real} pad
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_set_mapping
 * @param {Real} pad
 * @param {String} mapping
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_export_mappings
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_capture
 * @param {Real} pad
 * @param {Real} seconds
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_capture_cancel
 * @param {Real} pad
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_bind
 * @param {Real} pad
 * @param {String} target
 * @param {String} source
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_get_binding
 * @param {Real} pad
 * @param {String} target
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_button_target
 * @param {Real} button
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_axis_target
 * @param {Real} axis
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_raw_axis_count
 * @param {Real} pad
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_raw_button_count
 * @param {Real} pad
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_raw_hat_count
 * @param {Real} pad
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_raw_axis
 * @param {Real} pad
 * @param {Real} axis
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_raw_button
 * @param {Real} pad
 * @param {Real} button
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_raw_hat
 * @param {Real} pad
 * @param {Real} hat
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_force_can
 * @param {Real} pad
 * @param {Real} force
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_force_create
 * @param {Real} pad
 * @param {Real} force
 * @param {Struct.SdlGamepadForceSettings} [settings]
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_force_update
 * @param {Real} pad
 * @param {Real} effect
 * @param {Struct.SdlGamepadForceSettings} [settings]
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_force_run
 * @param {Real} pad
 * @param {Real} effect
 * @param {Real} times
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_force_stop
 * @param {Real} pad
 * @param {Real} effect
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_force_destroy
 * @param {Real} pad
 * @param {Real} effect
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_force_set_gain
 * @param {Real} pad
 * @param {Real} gain
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_force_set_center
 * @param {Real} pad
 * @param {Real} strength
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_virtual_create
 * @param {Struct.SdlGamepadVirtualOptions} [options]
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_virtual_destroy
 * @param {Real} pad
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_virtual_button
 * @param {Real} pad
 * @param {Real} button
 * @param {Bool} down
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_virtual_axis
 * @param {Real} pad
 * @param {Real} axis
 * @param {Real} value
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_virtual_touch
 * @param {Real} pad
 * @param {Real} finger
 * @param {Bool} down
 * @param {Real} x
 * @param {Real} y
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_virtual_motion
 * @param {Real} pad
 * @param {Real} seconds
 * @param {Real} gyro_x
 * @param {Real} gyro_y
 * @param {Real} gyro_z
 * @param {Real} accel_x
 * @param {Real} accel_y
 * @param {Real} accel_z
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_virtual_raw
 * @param {Real} pad
 * @param {Real} kind
 * @param {Real} index
 * @param {Real} value
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial sdl_gamepad_virtual_get_output
 * @param {Real} pad
 * @returns {Struct.SdlGamepadVirtualOutput}
 * @function_end
 */

/**
 * @struct_partial SdlGamepadOptions
 * @member {Real} [slots]
 * @member {Bool} [auto_slots]
 * @member {Bool} [joycon_pairs]
 * @member {Bool} [joycon_upright]
 * @member {Bool} [sensors]
 * @member {Bool} [player_lights]
 * @member {Bool} [direct]
 * @member {Bool} [device_gyro]
 * @member {Bool} [exclusive]
 * @member {Bool} [android_usb]
 * @struct_end
 */

/**
 * @struct_partial SdlGamepadEvent
 * @member {Enum.SdlGamepadEventType} type
 * @member {Real} pad
 * @member {Real} slot
 * @member {Real} value
 * @member {Real} power
 * @member {String} name
 * @struct_end
 */

/**
 * @struct_partial SdlGamepadInfo
 * @member {Real} pad
 * @member {Real} slot
 * @member {String} name
 * @member {Real} type
 * @member {Bool} mapped
 * @member {Real} vendor
 * @member {Real} product
 * @member {Real} version
 * @member {Real} firmware
 * @member {String} guid
 * @member {String} serial
 * @member {String} path
 * @member {Real} connection
 * @member {Bool} steam
 * @member {Bool} virtual_pad
 * @member {Real} capabilities
 * @member {Real} buttons
 * @member {Real} axes
 * @member {Real} touchpads
 * @member {Real} touch_fingers
 * @member {Real} gyro_rate
 * @member {Real} battery
 * @member {Real} power
 * @struct_end
 */

/**
 * @struct_partial SdlGamepadState
 * @member {Real} buttons
 * @member {Real} pressed
 * @member {Real} released
 * @member {Real} left_x
 * @member {Real} left_y
 * @member {Real} right_x
 * @member {Real} right_y
 * @member {Real} left_trigger
 * @member {Real} right_trigger
 * @struct_end
 */

/**
 * @struct_partial SdlGamepadTouch
 * @member {Bool} down
 * @member {Real} x
 * @member {Real} y
 * @member {Real} pressure
 * @member {Real} dx
 * @member {Real} dy
 * @struct_end
 */

/**
 * @struct_partial SdlGamepadMotionState
 * @member {Real} gyro_x
 * @member {Real} gyro_y
 * @member {Real} gyro_z
 * @member {Real} accel_x
 * @member {Real} accel_y
 * @member {Real} accel_z
 * @member {Real} gravity_x
 * @member {Real} gravity_y
 * @member {Real} gravity_z
 * @member {Real} pitch
 * @member {Real} yaw
 * @member {Real} roll
 * @member {Real} qw
 * @member {Real} qx
 * @member {Real} qy
 * @member {Real} qz
 * @member {Real} turned_x
 * @member {Real} turned_y
 * @member {Real} turned_z
 * @member {Real} samples
 * @member {Bool} still
 * @member {Bool} calibrated
 * @struct_end
 */

/**
 * @struct_partial SdlGamepadAimSettings
 * @member {Enum.SdlGamepadAimSpace} [space]
 * @member {Enum.SdlGamepadMotion} [source]
 * @member {Real} [sensitivity]
 * @member {Real} [vertical]
 * @member {Real} [fast_sensitivity]
 * @member {Real} [slow_speed]
 * @member {Real} [fast_speed]
 * @member {Real} [tighten]
 * @member {Real} [smooth]
 * @member {Real} [smooth_time]
 * @member {Bool} [invert_x]
 * @member {Bool} [invert_y]
 * @struct_end
 */

/**
 * @struct_partial SdlGamepadAim
 * @member {Real} x
 * @member {Real} y
 * @struct_end
 */

/**
 * @struct_partial SdlGamepadCalibration
 * @member {Bool} success
 * @member {Real} error
 * @member {String} message
 * @member {Real} pad
 * @member {Real} offset_x
 * @member {Real} offset_y
 * @member {Real} offset_z
 * @member {Real} noise
 * @member {Real} samples
 * @struct_end
 */

/**
 * @struct_partial SdlGamepadCapture
 * @member {Bool} success
 * @member {Real} error
 * @member {String} message
 * @member {Real} pad
 * @member {String} source
 * @member {String} axis
 * @struct_end
 */

/**
 * @struct_partial SdlGamepadForceSettings
 * @member {Real} [strength]
 * @member {Real} [end_strength]
 * @member {Real} [direction]
 * @member {Real} [length]
 * @member {Real} [period]
 * @member {Real} [fade_in]
 * @member {Real} [fade_out]
 * @member {Real} [center]
 * @member {Real} [dead]
 * @struct_end
 */

/**
 * @struct_partial SdlGamepadVirtualOptions
 * @member {String} [name]
 * @member {Enum.SdlGamepadType} [type]
 * @member {Bool} [sensors]
 * @member {Bool} [touchpad]
 * @member {Bool} [unmapped]
 * @struct_end
 */

/**
 * @struct_partial SdlGamepadVirtualOutput
 * @member {Real} rumble_low
 * @member {Real} rumble_high
 * @member {Real} rumble_left
 * @member {Real} rumble_right
 * @member {Real} color
 * @member {Real} player
 * @member {Bool} sensors
 * @member {Real} effects
 * @member {String} effect
 * @struct_end
 */

/**
 * @enum_partial SdlGamepadError
 * @member Ok
 * @member NotInitialized
 * @member InvalidPad
 * @member InvalidArgument
 * @member Unsupported
 * @member Busy
 * @member Failed
 * @member Cancelled
 * @member TimedOut
 * @member Disconnected
 * @member Moving
 * @enum_end
 */

/**
 * @enum_partial SdlGamepadEventType
 * @member Connected
 * @member Disconnected
 * @member Remapped
 * @member Battery
 * @member SlotChanged
 * @enum_end
 */

/**
 * @enum_partial SdlGamepadType
 * @member Unknown
 * @member Standard
 * @member Xbox360
 * @member XboxOne
 * @member PS3
 * @member PS4
 * @member PS5
 * @member SwitchPro
 * @member JoyConLeft
 * @member JoyConRight
 * @member JoyConPair
 * @member GameCube
 * @member Steam
 * @enum_end
 */

/**
 * @enum_partial SdlGamepadButton
 * @member South
 * @member East
 * @member West
 * @member North
 * @member Back
 * @member Guide
 * @member Start
 * @member LeftStick
 * @member RightStick
 * @member LeftShoulder
 * @member RightShoulder
 * @member DpadUp
 * @member DpadDown
 * @member DpadLeft
 * @member DpadRight
 * @member Misc1
 * @member RightPaddle1
 * @member LeftPaddle1
 * @member RightPaddle2
 * @member LeftPaddle2
 * @member Touchpad
 * @member Misc2
 * @member Misc3
 * @member Misc4
 * @member Misc5
 * @member Misc6
 * @member LeftTrigger
 * @member RightTrigger
 * @enum_end
 */

/**
 * @enum_partial SdlGamepadAxis
 * @member LeftX
 * @member LeftY
 * @member RightX
 * @member RightY
 * @member LeftTrigger
 * @member RightTrigger
 * @enum_end
 */

/**
 * @enum_partial SdlGamepadSide
 * @member Left
 * @member Right
 * @member Both
 * @enum_end
 */

/**
 * @enum_partial SdlGamepadConnection
 * @member Unknown
 * @member Wired
 * @member Wireless
 * @enum_end
 */

/**
 * @enum_partial SdlGamepadPower
 * @member Unknown
 * @member OnBattery
 * @member NoBattery
 * @member Charging
 * @member Charged
 * @enum_end
 */

/**
 * @enum_partial SdlGamepadCapability
 * @member Rumble
 * @member TriggerRumble
 * @member ColorLight
 * @member MonoLight
 * @member PlayerLight
 * @member Gyro
 * @member Accelerometer
 * @member Touchpad
 * @member TriggerEffects
 * @member ForceFeedback
 * @enum_end
 */

/**
 * @enum_partial SdlGamepadMotion
 * @member Main
 * @member LeftJoyCon
 * @member RightJoyCon
 * @enum_end
 */

/**
 * @enum_partial SdlGamepadAimSpace
 * @member Player
 * @member Yaw
 * @member Roll
 * @member World
 * @enum_end
 */

/**
 * @enum_partial SdlGamepadForce
 * @member Constant
 * @member Sine
 * @member Triangle
 * @member SawtoothUp
 * @member SawtoothDown
 * @member Spring
 * @member Damper
 * @member Inertia
 * @member Friction
 * @member Ramp
 * @enum_end
 */

