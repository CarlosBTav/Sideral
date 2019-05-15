/// @description minimapa

if (room = rm_pause){ 
	#region parallax bg
	x++;
	layer_x(bg_layer1,x * 0.9);
	layer_y(bg_layer1,y * 0.9);

	layer_x(bg_layer2,x * 0.8);
	layer_y(bg_layer2,y * 0.8);
	#endregion

	#region Mover minimapa
    if (mouse_check_button_pressed(mb_left)){
    mouse_xinicial = mouse_x;
    mouse_yinicial = mouse_y - y_minimap;
    }
       
    if (mouse_check_button(mb_left)){
       // x_minimap = mouse_x - mouse_xinicial;
        y_minimap = mouse_y - mouse_yinicial;
        tiempo_pulsado += 1;
    }
    else if (len > 0)
    {
     //   x_minimap += lengthdir_x (len,dir)
        y_minimap += lengthdir_y (len,dir) 
    }
        
    //Clamp        
    if (y_minimap < y_minimap_original - space_room_height/escala + (room_height - y_minimap_original)  or y_minimap > y_minimap_original){
        y_minimap = clamp(y_minimap , y_minimap_original - space_room_height/escala + (room_height - y_minimap_original) , y_minimap_original);
        mouse_yinicial = mouse_y -y_minimap;
    }
    
    if (mouse_check_button_released(mb_left)){
        //dir = point_direction(x_previous,y_previous,x_minimap,y_minimap);
        //len = point_distance(x_previous,y_previous,x_minimap,y_minimap)*100;
        len = 1;
        swipe_speed = (mouse_xinicial - mouse_x)/tiempo_pulsado;
        tiempo_pulsado = 1;
    }
	#endregion

///Cambiar entre pestañas boton

	tope = x_offcam;
	v = (tope - abs(x_pause))/tope; //velocidad de movimiento de pestañas

	//Mover interfaz pestañas
	if (pause_tab = pause_tabs.objetivos and x_pause < 0){ 
	        x_pause += 100 * (1-(v)+0.2);
	        if (x_pause > 0)x_pause = 0;
	}

	else if (pause_tab = pause_tabs.mapa and x_pause > -x_offcam){
	        x_pause -= 100 * (v+0.2);
	        if (x_pause < -x_offcam)x_pause = -x_offcam;
	}

	//establecer parametros para cada pestaña
	if (pause_tab = pause_tabs.objetivos ){
	        objectives_x = 1.51;
	        c_objectives = c_white;
	        a_objectives = 1;
        
	        map_x = 1.16;
	        c_map = c_ltgray;
	        a_map = 0.3;
	}
	else {
	        objectives_x = 2.3;
	        c_objectives = c_ltgray;
	        a_objectives = 0.3;

	        map_x = 1.51;
	        c_map = c_white;
	        a_map = 1;
	}

///Mover entre pestañas deslizando

	if (mouse_check_button_pressed(mb_left)){
	    MouseXStart = mouse_x;
	    MouseYStart = mouse_y;
	    x_pausaStart = x_pause;
	}

	if (mouse_check_button(mb_left) and abs(mouse_y - MouseYStart) > 20 and pause_tab = pause_tabs.mapa and abs((mouse_x - MouseXStart)) < 20)moviendo_mapa = true; //Para bloquear luego el mov.horizontal a la vez que mueves el mapa
	if (mouse_check_button_released(mb_left)) moviendo_mapa = false;

	if (moviendo_mapa = false){ 
	    if (mouse_check_button(mb_left)){
	       x_pause = mouse_x - MouseXStart + x_pausaStart;
	    }
	    else if (len > 0)
	    {
	        x_minimap += lengthdir_x (len,dir)
	    }
       
	    //Clamp
	    x_pause = clamp(x_pause , -x_offcam, 0);
	}

	//Pasar de pestaña si se desliza rapido
	if (swipe_speed <= -swipe_jump_spd and pause_tab = pause_tabs.mapa) tab_izquierda();
	else if (swipe_speed >= swipe_jump_spd and pause_tab = pause_tabs.objetivos) tab_derecha();
}