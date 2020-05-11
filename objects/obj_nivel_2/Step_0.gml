/// @description 

if(global.nave_exists){
	if(obj_nave.y < 35000 and !bool_mostrado_asteroides){
		bool_mostrado_asteroides = true;
		scr_text("Para romper asteroides puedes usar tu disparo",4)
		//pausa(3,room_width/2,32650);
	
		obj_gui_boton_b.image_alpha_to = .5;
	}

	if(obj_nave.phy_position_y < 30750 and !destacada_plataforma){
		destacada_plataforma = true;
		destacar(instance_nearest(5700,28800,obj_platform),0,false,280,100,10);
		audio_play_sound(snd_intriga,1,0)	
	}

	#region Último combate
	if(combate_cerrado(0,4300) and !bool_mostrado_enemigos){
		bool_mostrado_enemigos = true;
		
		scr_text("¡Combate final!",4)
		
		#region crear 
		instance_create(obj_camera.x+global.view_w/4,global.cam_y+500,obj_npc_peon)
		instance_create(obj_camera.x,global.cam_y+500,obj_npc_peon)
		instance_create(obj_camera.x-global.view_w/4,global.cam_y+500,obj_npc_peon)
		#endregion
	}
	
	else if(bool_mostrado_enemigos and !bool_mostrado_combate_primero_ganado and !npc_onscreen()){
			bool_mostrado_combate_primero_ganado= true;
			
			#region Crea naves
			instance_create(global.cam_x-100,global.cam_y-100,obj_npc_peon);
			instance_create(global.cam_x-100,global.cam_y+global.view_h+100,obj_npc_peon);
			instance_create(global.cam_x+global.view_w+100,global.cam_y-100,obj_npc_peon);
			instance_create(global.cam_x+global.view_w+100,global.cam_y+global.view_h+100,obj_npc_peon);
			#endregion
	}

	else if(bool_mostrado_enemigos and obj_combate_cerrado.activo=false and bool_mostrado_combate_primero_ganado and !bool_mostrado_combate_ganado){
		if(instance_exists(obj_menu_pausa))obj_menu_pausa.goal[2] = true;
		bool_mostrado_combate_ganado = true;
		
		abrir_portal();
	}
	#endregion
}