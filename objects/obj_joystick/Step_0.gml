if (global.control_mode != control_modes.botones){
	var temp_joystick;
	temp_joystick = 0;
	
	//Modo 1:
	if (global.joystick_mode = 1){
	    if(mouse_check_button_pressed(mb_left) and device_mouse_x_to_gui(0) < (display_get_gui_width()/3)){
	        x = device_mouse_x_to_gui(0);
	        y = device_mouse_y_to_gui(0);
			activado = true;
	    }
	}
	//modo 2:
	else {
	    x = display_get_gui_width()/9;
	    y = display_get_gui_height()/1.3;
	
		if(mouse_check_button_pressed(mb_left)){
			if (point_distance(device_mouse_x_to_gui(0),device_mouse_y_to_gui(0),x,y) < 150) activado = true;
			hola = point_distance(device_mouse_x_to_gui(0),device_mouse_y_to_gui(0),x,y);
		}
	}
	
	if (device_mouse_check_button(temp_joystick,mb_left) and activado = true)
	{
		var temp_dir = point_direction(x,y,device_mouse_x_to_gui(temp_joystick),device_mouse_y_to_gui(temp_joystick));

	    //Dir
	    if (point_distance(x,y,device_mouse_x_to_gui(temp_joystick),device_mouse_y_to_gui(temp_joystick)) < joystick_ratio*var_screan_size and point_distance(x,y,device_mouse_x_to_gui(temp_joystick),device_mouse_y_to_gui(temp_joystick)) > 5*var_screan_size)//la segunda comprobación es para que no se mueva la nave si el joystick no está un poco movido.
	    {
	    var_joystick_active = true;
    
	    var_direction = temp_dir;
    
	    var_x_dir = device_mouse_x_to_gui(temp_joystick)-x;
	    var_y_dir = device_mouse_y_to_gui(temp_joystick)-y;
	    }
    
	    if (var_joystick_active = true && point_distance(x,y,device_mouse_x_to_gui(temp_joystick),device_mouse_y_to_gui(temp_joystick)) > joystick_ratio*var_screan_size)
	    {
	    var_direction = temp_dir;
    
	    var_x_dir = lengthdir_x(joystick_ratio*var_screan_size,temp_dir);
	    var_y_dir = lengthdir_y(joystick_ratio*var_screan_size,temp_dir);
	    }
		
		//Speed
	    if (var_joystick_active = true && point_distance(x,y,device_mouse_x_to_gui(temp_joystick),device_mouse_y_to_gui(temp_joystick)) > (joystick_ratio/2)*var_screan_size)
	    {
	        //Para un movimiento pequeño
	    }
    
		
	    var_fuerza_giro = min(point_distance(x,y,device_mouse_x_to_gui(temp_joystick),device_mouse_y_to_gui(temp_joystick)),joystick_ratio)/joystick_ratio; //La variable se encuentra entre 0 y 1
	}
	else
	{
	var_joystick_active = false;

	var_x_dir = 0;
	var_y_dir = 0;
	}
	
	if(mouse_check_button_released(mb_left))activado = false;
}