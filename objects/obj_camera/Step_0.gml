/// @description Update Camera
//Control DEBUG view
if (debug_cam){
	#region Debug View
	//Movimiento con flechas
	var h_mov = keyboard_check(vk_right)-keyboard_check(vk_left);
	var v_mov = keyboard_check(vk_down)-keyboard_check(vk_up);
	
	//Movimiento con ratón
	var mouse_xgui = device_mouse_x_to_gui(0);
	var mouse_ygui = device_mouse_y_to_gui(0);
	
	if(mouse_check_button(mb_right) and !point_in_rectangle(mouse_xgui,mouse_ygui, gui_w/5, gui_h/5,gui_w*(4/5),gui_h*(4/5))){
		var mouse_dir = point_direction(gui_w/2,gui_h/2,mouse_xgui,mouse_ygui);
		//var spd_mouse = point_distance(x,y,mouse_x,mouse_y);
		//spd_mouse = clamp(spd_mouse,0,)
		
		h_mov = lengthdir_x(1,mouse_dir);
		v_mov = lengthdir_y(1,mouse_dir);
	}
	
	cam_debug_x += h_mov * cam_debug_spd*zoom;
	cam_debug_y += v_mov * cam_debug_spd*zoom;
	
	//zoom
	var wheel = mouse_wheel_up() - mouse_wheel_down();
	cam_debug_zoom+= sign(wheel)*0.1;
	
	//velocidad
	cam_debug_spd += (keyboard_check(ord("E")) - keyboard_check(ord("Q"))) * 8;
	cam_debug_spd = clamp(cam_debug_spd,15,180);
	
	//Set camera
	camera_set_view_size(view_camera[1],orig_xview_size/cam_debug_zoom,orig_yview_size/cam_debug_zoom);
	camera_set_view_pos(view_camera[1],cam_debug_x-view_w/2,cam_debug_y-view_h/2);
	
	//Cambiar modo(Cinemático o avanzado)
	if(keyboard_check_pressed(vk_add))debug_cam_advance_mode = !debug_cam_advance_mode;
	#endregion
	
}

//vista
if (room != rm_menu and room != rm_pause and room!=rm_tienda){   
	#region Vista normal
   //Update suavidad
    if (foco == obj_nave) cam_suavidad = max(1,cam_suavidad-0.2); //Trancision de cámara: mientras dura la suavidad sea mayor pero baje rapidamente hasta volver a la normalidad
	else cam_suavidad = 10;
	
	//Update object camera position(Not camera view!)
	if(cam_suavidad != 0 and foco!=noone){ //Comprobación preventiva de "div!=0" pues dividir entre 0 daria error.
		if(foco=1){ //Foco es coordenadas
			x += (foco_x - x)/cam_suavidad;
		    y += (foco_y - y)/cam_suavidad;
		}
		else if(instance_exists(foco)){ //Foco es un objeto
			x += (foco.x - x)/cam_suavidad;
			y += (foco.y - y)/cam_suavidad;
		}
		else debug("No se encuentra foco de cámara");
	}
	
	cam_x_set = lerp(cam_x_set,cam_x_set_to,.1);
	cam_y_set = lerp(cam_y_set,cam_y_set_to,.01);
	
	#region zoom
	if (foco = obj_nave) {
        zoom_max = 2.2;
		zoom_min = 0.7;
    }
	else {
		zoom_min = 0;
	}
	
	//acercar cerca de planetas o sol
	nearest_planet = instance_nearest(x,y,obj_planeta);
	nearest_sun = instance_nearest(x,y,obj_sol);
    
	//Set target zoom
	if(!global.pause and foco=obj_nave){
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
	}
	
	//control del target_zoom en el pc con la rueda
    if(!debug_cam){ //No mover zoom principal cuando estemos en la cámara debug
		wheel = mouse_wheel_down() - mouse_wheel_up();
	    zoom -= wheel*.05;
	}
    
	//Clamp zoom
	target_zoom = clamp(target_zoom,zoom_min,zoom_max);
	
	//update zoom
	zoom += (target_zoom - zoom)/zoom_spd;
	zoom = clamp(zoom,orig_xview_size/room_width,5); //Volvemos a delimitar el zoom por si acaso
	
	//if(view_w )
	#endregion
	
	//Update view size
	camera_set_view_size(cam,orig_xview_size/zoom,orig_yview_size/zoom);


	#region view angle (DEACTIVADA)
	/*
    if (cam_angle_suavidad > 1) cam_angle_suavidad -= 0.2; //Trancision de cámara: mientras dura la suavidad sea mayor pero baje rapidamente hasta volver a la normalidad
    if (foco = obj_nave) v_angle = 0;
    __view_set( e__VW.Angle, 0, __view_get( e__VW.Angle, 0 ) + ((angle_difference(v_angle,__view_get( e__VW.Angle, 0 )))/cam_angle_suavidad) );  //Intento de rotación suave
    
    global.hv = view_h/view_zoom; //?? Creo que era para la GUI y su tamaño
	*/
	#endregion
	
	//Clamp camera inside room
	x = clamp(x,global.view_w*cam_x_set,room_width-global.view_w*cam_x_set);
    y = clamp(y,global.view_h*cam_y_set,room_height-global.view_h*cam_y_set);
	#endregion
	
	#region deactivate pausa (Usamos una variable intermedia para que no se des-pause hasta que el foco no haya vuelto a la nave y así dejarte tiempo a reaccionar.
	//if(deactivate_pausa and abs(foco.x - x)<100 and abs(foco.y - y)<100 //DA ERROR porque al volver a veces nos quedamos un poco más lejos de la nave
	if(deactivate_pausa){
		global.pause =false;
		deactivate_pausa = false;
	}
	#endregion
}

else {		//Si la habitación es la del menú no aplicamos la reglas anteriores
	if(instance_exists(foco)){
		x = foco.x;
		y = foco.y;
	}
}


//Screenshake
//x += random_range(-shake_remain,shake_remain); 
//y += random_range(-shake_remain,shake_remain);
//shake_remain = max(0,shake_remain-((1/shake_length)*shake_magnitude));
var shake_x = shake_magnitude * power(shake_level,2) * random_range(-1,1); //Hacemos la vibración potencial porque queda mejor(Es más natural que (des)escale potencialmente el movimiento)
var shake_y = shake_magnitude * power(shake_level,2) * random_range(-1,1);
var shake_angle = 4 * power(shake_level,3) * random_range(-1,1);
if(shake_length >0)shake_level-=1/shake_length;
shake_level=clamp(shake_level,0,1);

//Update size variables affected by the change of zoom
global.view_w = camera_get_view_width(cam);
global.view_h = camera_get_view_height(cam);

//Update camera view (Importante que sea tras todas las operaciones)
global.cam_x = x-global.view_w*cam_x_set; //Las ponemos como variables para poder acceder a ellas desde otros objetos facilmente en lugar de tener que recalcularlas
global.cam_y = y-global.view_h*cam_y_set;
camera_set_view_pos(cam,global.cam_x+shake_x,global.cam_y+shake_y);
camera_set_view_angle(cam,shake_angle)

///background parallax basado en pocision de cámara
#region parallax bg
layer_x(bg_layer1,x * 0.8);
layer_y(bg_layer1,y * 0.8);

layer_x(bg_layer2,x * 0.9);
layer_y(bg_layer2,y * 0.9);
#endregion