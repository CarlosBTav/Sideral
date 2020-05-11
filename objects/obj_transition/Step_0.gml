/// @description Cambiar alfa

if (mode != trans_mode.off){
	//Update fade variables
	if (mode == trans_mode.intro or mode=trans_mode.flash){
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
				obj_glados.new_room = true;
				room_goto_next();
				break;
			case trans_mode.goto:
				mode = trans_mode.intro;
				obj_glados.new_room = true;
				room_goto(target);
				break;
			case trans_mode.flash:
				//No ponemos que sea new room para glados porque se usa para volver a habitaciones ya existentes
				mode = trans_mode.off;
				room_goto(target);
				break;
			case trans_mode.restart:
				mode = trans_mode.intro;
				room_restart();
				obj_glados.new_room = true; //importante
				break;
		}
	}
}