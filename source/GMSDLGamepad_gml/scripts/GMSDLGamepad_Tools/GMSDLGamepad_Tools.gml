// GMSDLGamepad: what is easier in GML than in C++.

/// @func sdl_gamepad_load_mappings(file)
/// @desc Adds the mappings of a file, such as gamecontrollerdb.txt of the SDL_GameControllerDB project (an included file) or what
///       the game saved from sdl_gamepad_export_mappings. Returns how many were new, or a SdlGamepadError.
/// @param {String} _file
function sdl_gamepad_load_mappings(_file)
{
    if (!file_exists(_file)) return SdlGamepadError.InvalidArgument;
    var _buffer = buffer_load(_file);
    if (_buffer < 0) return SdlGamepadError.Failed;
    var _text = buffer_get_size(_buffer) > 0 ? buffer_read(_buffer, buffer_text) : "";
    buffer_delete(_buffer);
    return _text == "" ? 0 : sdl_gamepad_add_mappings(_text);
}
