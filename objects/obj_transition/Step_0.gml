/// @description Cambiar alfa

if (mode != trans_mode.off){
	//Update fade variables
	if (mode == trans_mode.intro){
		alpha = max(alpha - paso_in,0);
	}
	else alpha = min(alpha + paso_out,1);
	
	//Una vez acabado el fade:
	if (alpha == 1 or alpha == 0){
		switch(mode){
			case trans_mode.intro:
				mode = trans_mode.off;
				break;
			case trans_mode.next:
				mode = trans_mode.intro;
				if(instance_exists(obj_menu_pausa))obj_menu_pausa.activado = false;
				room_goto_next();
				break;
			case trans_mode.goto:
				mode = trans_mode.intro;
				room_goto(target);
				break;
			case trans_mode.restart:
				game_restart();
				break;
		}
	}
}