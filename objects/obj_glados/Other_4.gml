/// @description New room

if(new_room){
	debug("new room")
	global.room_playing = room;
	// La pausa y las notificaciones deben consultar los mismos objetivos.
	switch (room){
		case rm_nivel_1: objetivos_actuales = rm1; break;
		case rm_nivel_2: objetivos_actuales = rm2; break;
		case rm_procedural: objetivos_actuales = rmp; break;
		default: objetivos_actuales = -1; break;
	}
	
	//Declaraciones
	global.alpha_gui_to =1;
	global.gameover = false;
	global.controlling = obj_nave;
	global.hasControl = true;
	
	if(!instance_exists(obj_camera)) {
		instance_create_depth(x,y,-999,obj_camera); //*1
		obj_camera.foco = global.controlling;
	}
	if(instance_exists(obj_nave))obj_camera.foco =obj_nave;

	//Crear objetos necesarios al inicio de una room que sea un mapa.
	if(room != rm_pause and room != rm_menu and room !=inicializar){ 
		instance_create_layer(x,y,"control_layer",obj_inicio);
		
	   #region Botones GUI
	   //BS = boton sprite(No es el botón en sí)
		bs_flecha_izq = instance_create(111,630,obj_gui_flecha); //*2
		bs_flecha_izq.image_xscale = 0.7;
		bs_flecha_izq.image_yscale = 0.7;
	
		bs_flecha_der = instance_create(330,630,obj_gui_flecha);//*2
		bs_flecha_der.image_xscale = -0.7;
		bs_flecha_der.image_yscale = 0.7;
	
		var bs_impulso = instance_create(1090,600,obj_gui_boton_a);
		bs_impulso.image_xscale = 1.9;
		bs_impulso.image_yscale = 1.9;
	
		var bs_disparo = instance_create(890,650,obj_gui_boton_b);
		bs_disparo.image_xscale = 1.4;
		bs_disparo.image_yscale = 1.4;
	/*
		var bs_colonizar = instance_create(1100,410,obj_boton_colonizar);
		bs_colonizar.image_xscale = 1.35;
		bs_colonizar.image_yscale = 1.35;
		/*
		var b_colonizar = instance_create(1100,410,obj_gui_boton);
		b_colonizar.boton = botones.colonizar;
		b_colonizar.image_xscale = 1.35;
		b_colonizar.image_yscale = 1.35;
	*/
		var bs_menu = instance_create(1200,39,obj_boton_menu);
		bs_menu.image_xscale = 1.5;
		bs_menu.image_yscale = 1.2;
		
		var b_menu = instance_create(1200,39,obj_gui_boton);
		b_menu.boton = botones.pause;
		b_menu.image_xscale = 1.4;
		b_menu.image_yscale = 1.3;
	
		var s_separador = instance_create(222,706,obj_gui_separador);
		s_separador.image_xscale = 1.5;
		s_separador.image_yscale = 1.2;
	   #endregion
	}
	
	with(obj_menu_pausa){ //Alarma para crear minimapa
		activado = false;
		alarm[0] = 2;
		
		//resetear objetivos
		for(var i=0;i<3;i++){ //Declara las 3 variable para los 3 objetivos
			goal[i] = false; //false = no cumplido
			txt_percent[i] = 0;
			txt_alpha[i] = 1;
		}
		hgt[0] = 2.4;
		hgt[1] = 2;
		hgt[2] = 1.72;
	}
	notif_done[0] = 0;
	notif_done[1] = 0;
	notif_done[2] = 0;
	
	if(!layer_exists(layer_get_id("explosiones")))layer_create(150,"explosiones");
}

new_room = false; //Para ejecutar este evento solo una vez por room

// El menú persiste desde inicializar, donde aún no existen estas capas.
if (room == rm_pause){
	with (obj_menu_pausa){
		bg_layer1 = layer_get_id("bg_stars_1");
		bg_layer2 = layer_get_id("bg_stars_2");
	}
}

if (global.control_mode == control_modes.joystick and room!= rm_menu and room!= rm_pause and !instance_exists(obj_joystick))instance_create_layer(x,y,"control_layer",obj_joystick);

//Notas:
//*1:Parece que la profundidad no afecta para que se dibuje por encima de los botones
//*2:Guardamos los nombres de estos objetos porque los necesitamos para checkear el input desde el scr_input