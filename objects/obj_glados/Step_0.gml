/// @description Botones (& Game Over)
#region botones 1 toque *2
//botones
if (mouse_check_button_pressed(mb_left) == true){		//**Averiguar sobre quien estamos al momento de pulsar
	hover_inicial = hovering();
}
	
if (mouse_check_button_released(mb_left) == true){	
	if(hovering() == hover_inicial){					//**Si al soltar si seguimos sobre el mismo botón:
		switch(hover_inicial)
		{
			case botones.resume: //Salir de room y continuar
				audio_play_sound(snd_bip,1,0);
			    room_goto (global.roomAnterior);
			    if (global.roomAnterior != -1){
				    global.roomAnterior = -1;
				    // sprite_delete (global.pauseScreenshot);
				}
				break;
			case botones.home: //home
				game_restart();
				break;
			case botones.settings: 
				#region cambiar volumen
					if (mute = "nada"){
					mute = "musica";
					audio_pause_sound (aiad);
					audio_master_gain(1);
					}
					else if (mute= "musica"){
					mute = "todo";
					audio_master_gain(0);
					}
					else {
					mute = "nada";
					audio_resume_sound(aiad);
					audio_master_gain(1);
					}
					///sonido click
					audio_play_sound(snd_bip,1,0);
				#endregion
				break;
			case botones.left_tab:
				with(obj_menu_pausa)tab_izquierda();
				break;
			case botones.right_tab:
				with(obj_menu_pausa)tab_derecha();
				break;
			case botones.pause:
				#region pause
					if(obj_menu_pausa.activado == true and global.hasControl == true){ //*1
						audio_play_sound(snd_bip,1,0);
						with(obj_menu_pausa){
							/*
							var width = surface_get_width(application_surface),
							height = surface_get_height(application_surface);

							global.pauseScreenshot = sprite_create_from_surface(application_surface,0,0,width,height,false,false,0,0);
							*/

							room_persistent = true;
							global.roomAnterior = room;
							//declarar variables de la room actual antes de pasar a la room pausa
							space_room_height = room_height;
							nave_x = obj_nave.x;
							nave_y = obj_nave.y;
							nave_rot = obj_nave.image_angle;
							escala = room_width/860; //860 representa el valor horizontal que queremos que ocupe el mapa en el menú pausa
							y_minimap = y_minimap_original - nave_y/escala + (pause_room_height - y_minimap_original)/2; //Centrar mapa en la nave al abrirlo.Para ello: << margen superior + pocision de la nave relativa en el mapa - mitad de lo que mide el mapa>>


							room_goto (rm_pause);
							with (obj_gui_vk){
							vk_keys_set = false;
	
							audio_stop_sound(snd_propulsion);
							}
						}
					}
				#endregion
				break;
			case botones.inventario:
				if (obj_inventario.showInv = false)obj_inventario.showInv = true;
				else obj_inventario.showInv = false;
				break;
			case botones.colonizar:
				#region poner bandera
				if (obj_boton_colonizar.image_alpha > 0.2){  //Si no se ve el botón no se puede activar
					with(obj_nave){
						if (attached.colonizado = false and distance_to_object(attached) < 1){
						    instance_create(x,y,obj_bandera);
						    attached.colonizado = true;

						    var texto = "Planeta Colonizado";
						    if(!global.typ)scr_text(texto,30,1280/2,35,5);
						}
					}
				}
				#endregion
				#region poner jugador (desactivado)
				/*
				///poner jugador
				//if (obj_boton_colonizar.image_alpha > 0.2){
				if (!instance_exists(obj_player) and instance_exists(obj_planeta)){
				    obj_glados.foco = obj_player;
				    obj_glados.cam_angle_suavidad = 10;
				    obj_glados.cam_suavidad = 15;
				    instance_create(x,y,obj_player);
				}
				else {
				    obj_glados.foco = obj_nave;
				    obj_glados.cam_angle_suavidad = 10;
				    obj_glados.cam_suavidad = 15;
				    with(obj_player)instance_destroy();
				}
				//}
				*/
				#endregion
				break;
		}
	}
}
#endregion


#region game over
if (global.gameover and global.alpha_gui >0) global.alpha_gui -=0.01;
#endregion


//Notas:
/*
*1: Es importante comprobar si está activado para no abrir el menú antes de que se genere la lista de
	planetas,y comprobamos si tenemos control para que en las trancisiones entre salas o en las cinemáticas
	no puedas abrir el menú.
*2: Estos son los botones ;usualmente de menú; que solo se activan si apretamos y soltamos encima suya
*3: Estos son los botones que están activados mientras los estemos tocando

*/