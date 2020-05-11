/// @description ...Debug camera

if(debug_cam and debug_cam_advance_mode){
	draw_set_color(c_fuchsia);
	draw_set_alpha(1);
	draw_rectangle(global.cam_x,global.cam_y,global.cam_x+global.view_w,global.cam_y+global.view_h,true); //Dibujar bordes cámara principal
	//Restamos uno para las coords de abajo derecha porque cam_x_set sirve para saber lo cerca que está de arriba a la izquierda.(MEJORABLE,se podria hacer una variable de eso
}