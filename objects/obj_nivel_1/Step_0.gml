/// @description 

if(global.nave_exists){
	if(boton_impulso_activo){
		obj_gui_boton_a.image_alpha_to = 0.6;
		if(obj_gui_boton_a.image_alpha> 0.4) //la comprobación de mayor que 0.4 es para que "popee" la animacion de wave del tirón si no que espere a que haya llegado a iluminarse el boton primero
			if(!obj_nave.impulsando and wave_boton)obj_gui_boton_a.image_alpha = wave(0.5,1,.9,1);
	}
	else{
		global.hasControl = false;	
	}

	if(wave_boton){
		//Hasta que no deje de parpadear el botón mantener el combustible y el 02 cargados
		global.combustible = 5;
		global.oxigeno = 5;
	}

	#region Si hemos salido del planeta:
	if((obj_nave.phy_position_y - (planeta_inicial.y-planeta_inicial.radioDist))<-1500 and wave_boton=true){
		debug("Desactivamos parpadeo del botón de impulso y centramos cámara")
	
		scr_text("Genial, pero ahora debes atravesar el campo de asteroides.\n Usa el giro para esquivarlos.",4);
		alarm[3] = room_speed *10;//Texto 02
	
		wave_boton = false; //Desactivamos el parpadeo del botón impulso porque ya ha quedado claro que lo ha estado pulsando
		obj_menu_pausa.goal[0] = true;
		obj_camera.cam_y_set_to = 0.75;	
	
		#region activar movimiento lateral
		//Hacerlos visibles
		obj_gui_flecha.image_alpha_to = .5;
		obj_gui_separador.image_alpha_to = .5;
		if(instance_exists(obj_joystick))obj_joystick.image_alpha_to = .08;
	
		//Hacer usables
	
		#endregion
	}
	#endregion

	//Completado pasar asteroides
	if(obj_nave.y < room_height/3.3 and obj_menu_pausa.goal[1] = false){
		obj_menu_pausa.goal[1] = true;
	}

	if(obj_nave.y < 5400 and !bool_mostrado_planeta_superior){
		bool_mostrado_planeta_superior = true;
		scr_text("Ahora llega la parte complicada:\nAterriza suavemente!",4)
		obj_camera.cam_y_set_to = 0.5;	
		pausa(4,planeta_superior);
	}

	//Completado aterrizar arriba
	if(obj_nave.y < room_height/2 and obj_nave.landed){
		obj_menu_pausa.goal[2] = true;
	}
}