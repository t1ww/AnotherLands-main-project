/// @description > p_decor Step event
// > code here
// Parallax
var _parallax_x = 0.0005 * depth;
var _parallax_y = 0.00009 * depth;

// Apply parallax
// Counters parallax y by camera's buffer
x = start_x + ((cont_camera.x - start_x) * _parallax_x);
y = start_y - ((cont_camera.y - cont_camera.y_buffer - start_y) * _parallax_y);
