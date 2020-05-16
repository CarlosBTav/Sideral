/// @description input de un botón circular
/// @arg boton
/// @arg area<1>?

var boton = argument0;

//Chequeamos para todos los inputs(Multitouch para movil)
if(instance_exists(boton)){
	for (var device = 0;device < 4;device++)
		if(device_mouse_check_button(device,mb_left))
			if (point_distance(device_mouse_x_to_gui(device),device_mouse_y_to_gui(device),boton.x,boton.y)< boton.sprite_height/1.8)
				return true;
			else return false;
}
else {
	return false;
	debug("NO SE ENCUENTRA BOTÓN");
}
