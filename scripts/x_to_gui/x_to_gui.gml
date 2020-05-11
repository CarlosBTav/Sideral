/// @descripccion
/// @arg coordenada

var xx = argument[0];

///grab the width and height of view
var cw = camera_get_view_width(view_camera[0]);

///set some variables to hold the value and div that by width and height
display_scalex = display_get_gui_width()/cw;

///get camera coords
var cx = camera_get_view_x(view_camera[0]);

///make the adjustment to gui
return (xx-cx)*display_scalex;
