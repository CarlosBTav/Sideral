/// @description Salir de cinemática pausa
//Y devolver variables a sus pocisiones originales antes de ser cambiadas para la cinemática.

global.hasControl = true;
global.alpha_gui_to = alpha_before_pause;

deactivate_pausa = true;
cam_y_set_to = cam_y_before_pause;
alarm[2] = room_speed*1;

if(foco_after_pause!=noone){
	if(foco_after_pause=1){ //Foco es coordenadas
		foco_x = focox_after_pause
		foco_y = focoy_after_pause
	}
	else if(instance_exists(foco)){ //Foco es un objeto
		foco=foco_after_pause;
	}
	else debug("No se encuentra foco de cámara");
}
else foco = obj_nave;

foco_after_pause = noone;//Reseteamos esta variable tras usarla

//Devolver a la nave la velocidad que llevaba
with(obj_nave){
	phy_speed_x = phy_spdx/2;
	phy_speed_y = phy_spdy/2;
}