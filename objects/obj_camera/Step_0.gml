/// @description Update Camera

//Control DEBUG view
if (view_visible[1]){
	#region Debug View
	//movimiento
	var h_mov = keyboard_check(vk_right)-keyboard_check(vk_left);
	var v_mov = keyboard_check(vk_down)-keyboard_check(vk_up);
	cam_debug_x += h_mov * cam_debug_spd;
	cam_debug_y += v_mov * cam_debug_spd;
	
	//velocidad
	var wheel = mouse_wheel_down() - mouse_wheel_up();
	cam_debug_spd += sign(wheel);
	
	//Set camera
	camera_set_view_size(view_camera[1],orig_xview_size/zoom,orig_yview_size/zoom);
	camera_set_view_pos(view_camera[1],cam_debug_x-view_w_half,cam_debug_y-view_h_half);
	#endregion
}

//vista
if (room != rm_menu and room != rm_pause){   
   #region Vista normal
   //Update suavidad
    if (foco == obj_nave) cam_suavidad = max(1,cam_suavidad-0.2); //Trancision de cámara: mientras dura la suavidad sea mayor pero baje rapidamente hasta volver a la normalidad
	else cam_suavidad = 10;
	
	 //Update object camera position(Not camera view!)
	if(cam_suavidad != 0 and instance_exists(foco)){ //Comprobación preventiva pues div por 0 daria error.
		x += (foco.x - x)/cam_suavidad;
	    y += (foco.y - y)/cam_suavidad;
    }
	
	if (foco = obj_player) {
        zoom_max = 2.5;
		zoom_min = 0.75;
    }
    else if (foco = obj_nave) {
        zoom_max = 2.2;
		zoom_min = 0.7;
    }
	
	//acercar cerca de planetas o sol
	nearest_planet = instance_nearest(x,y,obj_planeta);
	nearest_sun = instance_nearest(x,y,obj_sol);
    if (instance_exists(obj_sol) and distance_to_object(nearest_sun)<2000) {
	        target_zoom = 0.7;
	}
	else if (instance_exists(obj_planeta)){
	    if (distance_to_object(nearest_planet) < (nearest_planet.radioDist + (100*nearest_planet.image_xscale))){
			target_zoom =2.2;
	    }
		else if (distance_to_object(nearest_planet) < (nearest_planet.radioDist + (500*nearest_planet.image_xscale))){
			target_zoom =1.7;
	    }
		else target_zoom = 1;
	}
	else target_zoom = 1;
	
	 //control del target_zoom en el pc con la rueda
    wheel = mouse_wheel_down() - mouse_wheel_up();
    zoom -= wheel*.05;
    
	//Clamp zoom
	target_zoom = clamp(target_zoom,zoom_min,zoom_max);
	
	//update zoom
	zoom += (target_zoom - zoom) * zoom_spd;
	zoom = clamp(zoom,0.1,5); //Volvemos a delimitar el zoom por si acaso
	
	//Update view size
	camera_set_view_size(cam,orig_xview_size/zoom,orig_yview_size/zoom);

		//Update size variables affected by the change of zoom
		view_w = camera_get_view_width(cam);
		view_h = camera_get_view_height(cam);
		view_w_half = camera_get_view_width(cam)/2;
		view_h_half = camera_get_view_height(cam)/2;
    
	/*
    //view angle
    if (cam_angle_suavidad > 1) cam_angle_suavidad -= 0.2; //Trancision de cámara: mientras dura la suavidad sea mayor pero baje rapidamente hasta volver a la normalidad
    if (foco = obj_nave) v_angle = 0;
    __view_set( e__VW.Angle, 0, __view_get( e__VW.Angle, 0 ) + ((angle_difference(v_angle,__view_get( e__VW.Angle, 0 )))/cam_angle_suavidad) );  //Intento de rotación suave
    
    global.hv = view_h/view_zoom; //?? Creo que era para la GUI y su tamaño
	*/
	
	//Clamp camera inside room
	x = clamp(x,view_w_half,room_width-view_w_half);
    y = clamp(y,view_h_half,room_height-view_h_half);
	#endregion
}

else {		//Si la habitación es la del menú no aplicamos la reglas anteriores
	if(instance_exists(foco)){
		x = foco.x;
		y = foco.y;
	}
}


//Screenshake
x += random_range(-shake_remain,shake_remain);
y += random_range(-shake_remain,shake_remain);
shake_remain = max(0,shake_remain-((1/shake_length)*shake_magnitude));

//Update camera view
camera_set_view_pos(cam,x-view_w_half,y-view_h_half);


///background parallax basado en pocision de cámara
#region parallax bg
layer_x(bg_layer1,x * 0.8);
layer_y(bg_layer1,y * 0.8);

layer_x(bg_layer2,x * 0.9);
layer_y(bg_layer2,y * 0.9);
#endregion