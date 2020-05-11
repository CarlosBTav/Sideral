//Update alfa
image_alpha = lerp(image_alpha,image_alpha_to,0.1);

//if (global.control_mode != control_modes.botones){
	var temp_joystick;
		
	//Según el modo, elegir el centro(x,y) del joystick
	#region Modo 1:(movil)
	if (global.joystick_mode = 1){
		for(temp_joystick=0; temp_joystick<4; temp_joystick++){
			//Si se sale del circulo seguir al dedo.
			if(activado=temp_joystick){
				var xx=device_mouse_x_to_gui(temp_joystick)
				var yy=device_mouse_y_to_gui(temp_joystick)
				if(xx-x>joystick_ratio)x+=xx-x-joystick_ratio;
				else if(xx-x<-joystick_ratio)x+=xx-x+joystick_ratio;
				if(yy-y>joystick_ratio)y+=yy-y-joystick_ratio;
				else if(yy-y<-joystick_ratio)y+=yy-y+joystick_ratio;
			}
			//Establecer x e y iniciales
			else if(device_mouse_check_button(temp_joystick,mb_left) && device_mouse_x_to_gui(temp_joystick)> display_get_gui_width()/3 && activado=-1){
				x = device_mouse_x_to_gui(temp_joystick);
				y = device_mouse_y_to_gui(temp_joystick);
				activado = temp_joystick; //indicamos que device_mouse es el que tiene el control
			}
	    }
		if(activado = -1){ //Si ya es seguro que no se está pulsando (En la zona de movimiento) poner el joystick en su lugar por defecto
			x = display_get_gui_width()*.8;
			y = display_get_gui_height()/1.3;
		}
	}
	#endregion	
	#region Modo 2:(Fijo)
	else {
	    x = display_get_gui_width()*.8;
		y = display_get_gui_height()/1.3;	
		
		for(temp_joystick=0; temp_joystick<4; temp_joystick++){
			if(device_mouse_check_button_pressed(temp_joystick,mb_left)){
				if (point_distance(device_mouse_x_to_gui(temp_joystick),device_mouse_y_to_gui(temp_joystick),x,y) < 150) activado = temp_joystick;
			}
		}
	}
	#endregion
	
	//Funcionar y mover
	for(temp_joystick=0; temp_joystick<4; temp_joystick++){
		if (activado = temp_joystick){
			var temp_dir = point_direction(x,y,device_mouse_x_to_gui(temp_joystick),device_mouse_y_to_gui(temp_joystick));

		    //Dir
		    if (point_distance(x,y,device_mouse_x_to_gui(temp_joystick),device_mouse_y_to_gui(temp_joystick)) < joystick_ratio*var_screan_size and point_distance(x,y,device_mouse_x_to_gui(temp_joystick),device_mouse_y_to_gui(temp_joystick)) > 5*var_screan_size)//la segunda comprobación es para que no se mueva la nave si el joystick no está un poco movido.
		    {
		    var_joystick_active = true;
    
		    var_direction = temp_dir;
    
		    var_x_dir = device_mouse_x_to_gui(temp_joystick)-x;
		    var_y_dir = device_mouse_y_to_gui(temp_joystick)-y;
		    }
    
		    if (var_joystick_active = true && point_distance(x,y,device_mouse_x_to_gui(temp_joystick),device_mouse_y_to_gui(temp_joystick)) > joystick_ratio*var_screan_size){
			    var_direction = temp_dir;
    
			    var_x_dir = lengthdir_x(joystick_ratio*var_screan_size,temp_dir);
			    var_y_dir = lengthdir_y(joystick_ratio*var_screan_size,temp_dir);
		    }
		
			//Speed
		    if (var_joystick_active = true && point_distance(x,y,device_mouse_x_to_gui(temp_joystick),device_mouse_y_to_gui(temp_joystick)) > (joystick_ratio/2)*var_screan_size){
		        //Para un movimiento pequeño
		    }
    
		
		    var_fuerza_giro = min(point_distance(x,y,device_mouse_x_to_gui(temp_joystick),device_mouse_y_to_gui(temp_joystick)),joystick_ratio)/joystick_ratio; //La variable se encuentra entre 0 y 1
		}
	}
	
	if(activado != -1 && !device_mouse_check_button(activado,mb_left))activado = -1;
	if(activado = -1){
		var_joystick_active = false;

		var_x_dir = 0;
		var_y_dir = 0;
	}