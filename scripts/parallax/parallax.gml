/// @description Parallax
/// @arg depth 0-1

//Las pocisiones iniciales se declaran en crear

var depth_ = argument[0];

x = startposx + ((obj_camera.x-startposx) * depth_);
y = startposy + ((obj_camera.y-startposy) * depth_);