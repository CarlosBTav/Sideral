/// @description Crear cámara

if(new_room){
	//Declaraciones
	global.alpha_gui =0.5;
	global.gameover = false;
	global.controlling = obj_nave;
	global.hasControl = true;
	
	if(!instance_exists(obj_camera)) {
		var camera = instance_create_depth(x,y,-999,obj_camera); //*1
		camera.foco = global.controlling;
	}
	
	//obj_camera.x = obj_camera.foco.x;
	//obj_camera.y = obj_camera.foco.y;

	//Botones GUI
	if(room != rm_pause and room != rm_menu){
		var b_flecha_izq = instance_create(111,630,obj_gui_flecha);
		b_flecha_izq.image_xscale = 0.7;
		b_flecha_izq.image_yscale = 0.7;
	
		var b_flecha_der = instance_create(330,630,obj_gui_flecha);
		b_flecha_der.image_xscale = -0.7;
		b_flecha_der.image_yscale = 0.7;
	
		var b_impulso = instance_create(1170,600,obj_gui_boton_a);
		b_impulso.image_xscale = 1.9;
		b_impulso.image_yscale = 1.9;
	
		var b_disparo = instance_create(937,575,obj_gui_boton_b);
		b_disparo.image_xscale = 1.4;
		b_disparo.image_yscale = 1.4;
	
		var b_colonizar = instance_create(644,624,obj_boton_colonizar);
		b_colonizar.image_xscale = 1.5;
		b_colonizar.image_yscale = 1.5;	
	
		var b_menu = instance_create(1200,39,obj_boton_menu);
		b_menu.image_xscale = 1.5;
		b_menu.image_yscale = 1.2;
	
		var b_separador = instance_create(222,706,obj_gui_separador);
		b_separador.image_xscale = 1.5;
		b_separador.image_yscale = 1.2;
	}

	with(obj_menu_pausa){ //Crear minimapa
		activado = false;
		alarm[0] = 2;	
	}
}

new_room = false; //Para ejecutar este evento solo una vez por room

//Notas:
//*1:Parece que la profundidad no afecta para que se dibuje por encima de los botones