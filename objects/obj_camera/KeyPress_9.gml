/// @description Cambiar a cámara 2
if (debug_cam = true){
	debug_cam = false;
	view_visible[1] = false;
	view_visible[0] = true;	
	global.alpha_gui = alpha_before_pause;
}
else {
	alpha_before_pause = global.alpha_gui;
	global.alpha_gui = 0;
	cam_debug_zoom = zoom;
	cam_debug_x = x; 
	cam_debug_y = y;
	
	debug_cam = true;
	view_visible[1] = true;
	view_visible[0] = false;	
}