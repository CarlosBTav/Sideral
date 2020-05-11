/// @description Tinte sol, vista debug y barras cinematicas

#region Cámara Debug
if(debug_cam_advance_mode and debug_cam){
	draw_set_color(c_white);
	draw_set_halign(fa_left);
	
	draw_text_transformed(20,50,"*Modo Cámara*",.8,.8,0);
	draw_text_transformed(20,80,"speed(Q/E): "+string(cam_debug_spd),.8,.8,0);
	draw_text_transformed(20,130,"Zoom(Wheel): "+string(cam_debug_zoom),.8,.8,0);
}
#endregion

#region Tinte sol
if (room != rm_menu){ //*1
	if (instance_exists(obj_sol)){
		var distancia_sol,alpha;
		near_sun = instance_nearest(x,y,obj_sol);
		distancia_sol = point_distance(x,y,near_sun.x,near_sun.y)
		if (distancia_sol < 5000){
		    alpha =min((1-(distancia_sol/ 5000)),0.5);
		    draw_set_color (c_red);
		    draw_set_alpha (alpha);
		    draw_rectangle(0,0,display_get_gui_width(),display_get_gui_height(),false);
		    draw_set_alpha(1);
		}
	}
}
#endregion

#region barras cinematicas
if(global.pause or barra_cinem_h > 0){ //No entramos si no estamos en modo pausa o si todavia se están desapareciendo las barras negras
	draw_set_alpha(1);
	draw_set_color(c_black);
	if(global.pause)barra_cinem_h = approach(barra_cinem_h,gui_h/15,3);
	else barra_cinem_h = approach(barra_cinem_h,0,3);
	
	draw_rectangle(0,0,gui_w,barra_cinem_h,false);
	draw_rectangle(0,gui_h,gui_w,gui_h-barra_cinem_h,false);
}
#endregion

/*
Notas:
-1: No dibujamos el tinte en el menú