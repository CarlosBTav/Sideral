/// @description Update Camera

//vista
if (room != rm_menu and room != rm_pause){  
    //Update destination
    if (instance_exists(foco)){
        xTo = foco.x;
        yTo = foco.y;
    }
    
    //Update object camera position(Not camera view!)
    if (cam_suavidad > 1) cam_suavidad -= 0.2; //Trancision de cámara: mientras dura la suavidad sea mayor pero baje rapidamente hasta volver a la normalidad
    if(cam_suavidad != 0){
        x += (xTo - x)/cam_suavidad;
        y += (yTo - y)/cam_suavidad;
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
	
	//Update position
	if(instance_exists(foco)){
		x = foco.x;
		y = foco.y;
	}
	
	//Clamp camera inside room
	x = clamp(x,view_w_half,room_width-view_w_half);
    y = clamp(y,view_h_half,room_height-view_h_half);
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
if (__view_get( e__VW.XView, 0 ) > 0 and __view_get( e__VW.XView, 0 ) < room_width-__view_get( e__VW.WView, 0 )){
__background_set( e__BG.X, 0, x*.9 );
__background_set( e__BG.X, 1, x*.9 );
__background_set( e__BG.X, 2, x*.99 );
}
if (__view_get( e__VW.YView, 0 ) > 0 and __view_get( e__VW.YView, 0 ) < room_height-__view_get( e__VW.HView, 0 )){
__background_set( e__BG.Y, 0, y*.9 );
__background_set( e__BG.Y, 1, y*.9 )
__background_set( e__BG.Y, 2, y*.99 );
}
#endregion 

//Control DEBUG view
#region Debug View
if (view_visible[1]){
	if(mouse_check_button(mb_any)) {
		x += (x-mouse_x)/10;
		y += (y-mouse_y)/10;
		camera_set_view_pos(view_camera[1],x-view_w_half,y-view_h_half);
	}
}
#endregion