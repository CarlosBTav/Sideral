/// @desc pausa(tiempo,foco_temporal?) 
/// @arg tiempo
/// @arg foco_temp:obj/x?
/// @arg foco_temp:y/0?
/// @arg zoom?~0.3-0.6
/// @arg foco_vuelta:obj/x?
/// @arg foco_vuelta:y?

//podemos dar un foco temporal tanto poniendo un objeto(Y se sacaran en este script sus coordenadas) o metiendo las coordenadas directamente)
if(argument_count >1){
	if(argument_count >2 and argument[2]!=0){ //Usamos 0 cuando queremos pasar esta variable
		obj_camera.foco = 1; //Para decirle que el foco no es un objeto sino una coordenada dada.
		obj_camera.foco_x = argument[1];
		obj_camera.foco_y = argument[2];
	}
	//Si solo introducimos un argumento a parte del tiempo de pausa entendemos que se trata de un objeto.
	else {
		if(instance_exists(argument[1]))obj_camera.foco = argument[1];
		else debug("!No se encuentra el objeto para foco")
	}
}

with(obj_camera){
	alarm[1] = room_speed * argument[0];
	alpha_before_pause = global.alpha_gui_to; //Guardamos el alfa actual para que luego vuelva a la misma que estaba
	cam_y_before_pause = cam_y_set_to; //Guardamos a la que iba,no la que era, para no perder info.
	cam_y_set_to = 0.5; //Centramos la visión.
	zoom_spd = 10; //El zoom se ajusta rápidamente durante la cinemática pero luego vuelve a su valor normal en la alarma de cámara.
		
	if(argument_count>3 and argument[3]!=0)target_zoom=argument[3];
	
	#region foco after pausa
	if(argument_count>4){
		if(argument_count >5 and argument[5]!=0){
			foco_after_pause = 1; //Para decirle que el foco no es un objeto sino una coordenada dada.
			focox_after_pause = argument[4];
			focoy_after_pause = argument[5];
		}
		else {
			if(instance_exists(argument[4]))obj_camera.foco_after_pause = argument[4];
			else debug("!No se encuentra el objeto para foco after pausa")
		}
	}
	#endregion
}

//Guardamos los datos de velocidad para reaplicarselos al volver(En la alarma de la cámara)
with(obj_nave){
	phy_spdx = phy_speed_x; 
	phy_spdy = phy_speed_y;
}

global.pause = true;
global.alpha_gui_to = 0;
global.hasControl = false;