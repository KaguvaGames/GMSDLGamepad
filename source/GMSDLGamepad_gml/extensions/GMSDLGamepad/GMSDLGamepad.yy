{
  "$GMExtension": "",
  "%Name": "GMSDLGamepad",
  "androidactivityinject": null,
  "androidclassname": "GMSDLGamepad",
  "androidcodeinjection": "",
  "androidinject": null,
  "androidmanifestinject": null,
  "androidPermissions": [
    "android.permission.VIBRATE"
  ],
  "androidProps": true,
  "androidsourcedir": "",
  "author": "",
  "classname": "GMSDLGamepad",
  "copyToTargets": -1,
  "description": "SDL 3\u0027s gamepad support",
  "exportToGame": true,
  "extensionVersion": "1.0.0",
  "files": [
    {
      "$GMExtensionFile": "v1",
      "%Name": "",
      "constants": [],
      "copyToTargets": -1,
      "filename": "GMSDLGamepad.ext",
      "final": "sdl_gamepad_shutdown",
      "functions": [
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_get_version",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_get_version",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_get_version",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_get_sdl_version",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_get_sdl_version",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_get_sdl_version",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__sdl_gamepad_init",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_init",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__sdl_gamepad_init",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_is_ready",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_is_ready",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_is_ready",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_shutdown",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_shutdown",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_shutdown",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_update",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_update",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_update",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_last_error",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_last_error",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_last_error",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_set_hint",
          "argCount": 2,
          "args": [
            1,
            1
          ],
          "documentation": "@param {String} name\n@param {String} value\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_set_hint",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_set_hint",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_set_exclusive",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} exclusive\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_set_exclusive",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_set_exclusive",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_count",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_count",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_count",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_at",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} index\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_at",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_at",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__sdl_gamepad_get_info",
          "argCount": 3,
          "args": [
            2,
            1,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_get_info",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__sdl_gamepad_get_info",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_is_connected",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} pad\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_is_connected",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_is_connected",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_get_name",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} pad\n@returns {String}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_get_name",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_get_name",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_get_type",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} pad\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_get_type",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_get_type",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_can",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} capability\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_can",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_can",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_get_battery",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} pad\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_get_battery",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_get_battery",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_get_power",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} pad\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_get_power",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_get_power",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_in_slot",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} slot\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_in_slot",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_in_slot",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_get_slot",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} pad\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_get_slot",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_get_slot",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_set_slot",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} slot\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_set_slot",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_set_slot",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_find_pressed",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} button\n@param {Real} without_slot\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_find_pressed",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_find_pressed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__sdl_gamepad_get_state",
          "argCount": 3,
          "args": [
            2,
            1,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_get_state",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__sdl_gamepad_get_state",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_button",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} button\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_button",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_button",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_button_pressed",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} button\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_button_pressed",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_button_pressed",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_button_released",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} button\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_button_released",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_button_released",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_button_time",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} button\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_button_time",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_button_time",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_axis",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} axis\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_axis",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_axis",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_axis_raw",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} axis\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_axis_raw",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_axis_raw",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_set_deadzone",
          "argCount": 4,
          "args": [
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} stick\n@param {Real} outer\n@param {Real} trigger\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_set_deadzone",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_set_deadzone",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_set_trigger_point",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} point\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_set_trigger_point",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_set_trigger_point",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__sdl_gamepad_get_touch",
          "argCount": 4,
          "args": [
            1,
            2,
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_get_touch",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__sdl_gamepad_get_touch",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_button_label",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} button\n@returns {String}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_button_label",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_button_label",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_button_glyph",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} button\n@returns {String}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_button_glyph",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_button_glyph",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_axis_label",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} axis\n@returns {String}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_axis_label",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_axis_label",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_axis_glyph",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} axis\n@returns {String}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_axis_glyph",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_axis_glyph",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_type_label",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} type\n@param {Real} button\n@returns {String}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_type_label",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_type_label",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_type_glyph",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} type\n@param {Real} button\n@returns {String}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_type_glyph",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_type_glyph",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_type_name",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} type\n@returns {String}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_type_name",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_type_name",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_get_confirm_button",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} pad\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_get_confirm_button",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_get_confirm_button",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_rumble",
          "argCount": 4,
          "args": [
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} low\n@param {Real} high\n@param {Real} seconds\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_rumble",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_rumble",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_rumble_triggers",
          "argCount": 4,
          "args": [
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} left\n@param {Real} right\n@param {Real} seconds\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_rumble_triggers",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_rumble_triggers",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_rumble_stop",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} pad\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_rumble_stop",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_rumble_stop",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_set_light",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} color\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_set_light",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_set_light",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_set_player_lights",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} lights\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_set_player_lights",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_set_player_lights",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_set_microphone_light",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} mode\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_set_microphone_light",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_set_microphone_light",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_trigger_off",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} side\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_trigger_off",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_trigger_off",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_trigger_feedback",
          "argCount": 4,
          "args": [
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} side\n@param {Real} start\n@param {Real} strength\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_trigger_feedback",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_trigger_feedback",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_trigger_slope",
          "argCount": 6,
          "args": [
            2,
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} side\n@param {Real} start\n@param {Real} finish\n@param {Real} start_strength\n@param {Real} finish_strength\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_trigger_slope",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_trigger_slope",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_trigger_weapon",
          "argCount": 5,
          "args": [
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} side\n@param {Real} start\n@param {Real} finish\n@param {Real} strength\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_trigger_weapon",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_trigger_weapon",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_trigger_vibration",
          "argCount": 5,
          "args": [
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} side\n@param {Real} start\n@param {Real} strength\n@param {Real} frequency\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_trigger_vibration",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_trigger_vibration",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__sdl_gamepad_trigger_positions",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_trigger_positions",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__sdl_gamepad_trigger_positions",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__sdl_gamepad_trigger_positions_vibration",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_trigger_positions_vibration",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__sdl_gamepad_trigger_positions_vibration",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__sdl_gamepad_trigger_raw",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_trigger_raw",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__sdl_gamepad_trigger_raw",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_set_sensors",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} on\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_set_sensors",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_set_sensors",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__sdl_gamepad_get_motion",
          "argCount": 4,
          "args": [
            2,
            2,
            1,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} source\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_get_motion",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__sdl_gamepad_get_motion",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_motion_reset",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} pad\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_motion_reset",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_motion_reset",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__sdl_gamepad_calibrate",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_calibrate",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__sdl_gamepad_calibrate",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_calibrate_cancel",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} pad\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_calibrate_cancel",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_calibrate_cancel",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_set_auto_calibrate",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} on\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_set_auto_calibrate",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_set_auto_calibrate",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_set_gyro_offset",
          "argCount": 4,
          "args": [
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} x\n@param {Real} y\n@param {Real} z\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_set_gyro_offset",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_set_gyro_offset",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__sdl_gamepad_aim_set",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_aim_set",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__sdl_gamepad_aim_set",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__sdl_gamepad_aim",
          "argCount": 3,
          "args": [
            2,
            1,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_aim",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__sdl_gamepad_aim",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_flick_stick",
          "argCount": 3,
          "args": [
            2,
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} side\n@param {Real} seconds\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_flick_stick",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_flick_stick",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_add_mappings",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} text\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_add_mappings",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_add_mappings",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_get_mapping",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} pad\n@returns {String}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_get_mapping",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_get_mapping",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_set_mapping",
          "argCount": 2,
          "args": [
            2,
            1
          ],
          "documentation": "@param {Real} pad\n@param {String} mapping\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_set_mapping",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_set_mapping",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_export_mappings",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_export_mappings",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_export_mappings",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__sdl_gamepad_capture",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_capture",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__sdl_gamepad_capture",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_capture_cancel",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} pad\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_capture_cancel",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_capture_cancel",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_bind",
          "argCount": 3,
          "args": [
            2,
            1,
            1
          ],
          "documentation": "@param {Real} pad\n@param {String} target\n@param {String} source\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_bind",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_bind",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_get_binding",
          "argCount": 2,
          "args": [
            2,
            1
          ],
          "documentation": "@param {Real} pad\n@param {String} target\n@returns {String}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_get_binding",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_get_binding",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_button_target",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} button\n@returns {String}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_button_target",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_button_target",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_axis_target",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} axis\n@returns {String}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_axis_target",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_axis_target",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_raw_axis_count",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} pad\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_raw_axis_count",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_raw_axis_count",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_raw_button_count",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} pad\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_raw_button_count",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_raw_button_count",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_raw_hat_count",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} pad\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_raw_hat_count",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_raw_hat_count",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_raw_axis",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} axis\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_raw_axis",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_raw_axis",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_raw_button",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} button\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_raw_button",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_raw_button",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_raw_hat",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} hat\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_raw_hat",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_raw_hat",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_force_can",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} force\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_force_can",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_force_can",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__sdl_gamepad_force_create",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_force_create",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__sdl_gamepad_force_create",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__sdl_gamepad_force_update",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_force_update",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__sdl_gamepad_force_update",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_force_run",
          "argCount": 3,
          "args": [
            2,
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} effect\n@param {Real} times\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_force_run",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_force_run",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_force_stop",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} effect\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_force_stop",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_force_stop",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_force_destroy",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} effect\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_force_destroy",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_force_destroy",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_force_set_gain",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} gain\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_force_set_gain",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_force_set_gain",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_force_set_center",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} strength\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_force_set_center",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_force_set_center",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__sdl_gamepad_virtual_create",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_virtual_create",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__sdl_gamepad_virtual_create",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_virtual_destroy",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} pad\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_virtual_destroy",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_virtual_destroy",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_virtual_button",
          "argCount": 3,
          "args": [
            2,
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} button\n@param {Real} down\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_virtual_button",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_virtual_button",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_virtual_axis",
          "argCount": 3,
          "args": [
            2,
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} axis\n@param {Real} value\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_virtual_axis",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_virtual_axis",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_virtual_touch",
          "argCount": 5,
          "args": [
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} finger\n@param {Real} down\n@param {Real} x\n@param {Real} y\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_virtual_touch",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_virtual_touch",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_virtual_motion",
          "argCount": 8,
          "args": [
            2,
            2,
            2,
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} seconds\n@param {Real} gyro_x\n@param {Real} gyro_y\n@param {Real} gyro_z\n@param {Real} accel_x\n@param {Real} accel_y\n@param {Real} accel_z\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_virtual_motion",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_virtual_motion",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "sdl_gamepad_virtual_raw",
          "argCount": 4,
          "args": [
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Real} kind\n@param {Real} index\n@param {Real} value\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_virtual_raw",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "sdl_gamepad_virtual_raw",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__sdl_gamepad_virtual_get_output",
          "argCount": 3,
          "args": [
            2,
            1,
            2
          ],
          "documentation": "@param {Real} pad\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__sdl_gamepad_virtual_get_output",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__sdl_gamepad_virtual_get_output",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__GMSDLGamepad_invocation_handler",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _buffer_ptr\n@param {Real} _buffer_size",
          "externalName": "__EXT_NATIVE__GMSDLGamepad_invocation_handler",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__GMSDLGamepad_invocation_handler",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        }
      ],
      "init": "",
      "kind": 4,
      "name": "",
      "origname": "",
      "ProxyFiles": [
        {
          "$GMProxyFile": "",
          "%Name": "GMSDLGamepad.js",
          "name": "GMSDLGamepad.js",
          "resourceType": "GMProxyFile",
          "resourceVersion": "2.0",
          "TargetMask": 5
        },
        {
          "$GMProxyFile": "",
          "%Name": "GMSDLGamepad.dll",
          "name": "GMSDLGamepad.dll",
          "resourceType": "GMProxyFile",
          "resourceVersion": "2.0",
          "TargetMask": 6
        },
        {
          "$GMProxyFile": "",
          "%Name": "libGMSDLGamepad.dylib",
          "name": "libGMSDLGamepad.dylib",
          "resourceType": "GMProxyFile",
          "resourceVersion": "2.0",
          "TargetMask": 1
        },
        {
          "$GMProxyFile": "",
          "%Name": "libGMSDLGamepad.so",
          "name": "libGMSDLGamepad.so",
          "resourceType": "GMProxyFile",
          "resourceVersion": "2.0",
          "TargetMask": 7
        }
      ],
      "resourceType": "GMExtensionFile",
      "resourceVersion": "2.0",
      "uncompress": false,
      "usesRunnerInterface": false
    }
  ],
  "gradleinject": null,
  "hasConvertedCodeInjection": true,
  "helpfile": "",
  "HTML5CodeInjection": "",
  "html5Props": false,
  "IncludedResources": [],
  "installdir": "",
  "iosCocoaPodDependencies": "",
  "iosCocoaPods": "",
  "ioscodeinjection": "",
  "iosdelegatename": "",
  "iosplistinject": "",
  "iosProps": true,
  "iosSystemFrameworkEntries": [
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "GameController.framework",
      "embed": 0,
      "name": "GameController.framework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": false
    },
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "CoreHaptics.framework",
      "embed": 0,
      "name": "CoreHaptics.framework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": false
    },
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "CoreMotion.framework",
      "embed": 0,
      "name": "CoreMotion.framework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": false
    },
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "Foundation.framework",
      "embed": 0,
      "name": "Foundation.framework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": false
    },
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "UIKit.framework",
      "embed": 0,
      "name": "UIKit.framework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": false
    }
  ],
  "iosThirdPartyFrameworkEntries": [
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "GMSDLGamepad.xcframework",
      "embed": 0,
      "name": "GMSDLGamepad.xcframework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": false
    }
  ],
  "license": "Zlib",
  "maccompilerflags": "",
  "maclinkerflags": "-ObjC",
  "macsourcedir": "",
  "name": "GMSDLGamepad",
  "options": [],
  "optionsFile": "options.json",
  "packageId": "",
  "parent": {
    "name": "GMSDLGamepad",
    "path": "folders/GMSDLGamepad.yy"
  },
  "productId": "",
  "resourceType": "GMExtension",
  "resourceVersion": "2.0",
  "sourcedir": "",
  "supportedTargets": -1,
  "tvosclassname": null,
  "tvosCocoaPodDependencies": "",
  "tvosCocoaPods": "",
  "tvoscodeinjection": "",
  "tvosdelegatename": null,
  "tvosmaccompilerflags": "",
  "tvosmaclinkerflags": "",
  "tvosplistinject": null,
  "tvosProps": false,
  "tvosSystemFrameworkEntries": [],
  "tvosThirdPartyFrameworkEntries": []
}