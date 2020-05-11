/// @description 
//Las variables deben leerse en "step" para asegurar que las pillan.

if (mouse_check_button_pressed(mb_left) == true){		//**Averiguar sobre quien estamos al momento de pulsar
	hover_inicial = hovering();
}
	
if (mouse_check_button_released(mb_left) == true){	
	if(hovering() == hover_inicial){					//**Si al soltar si seguimos sobre el mismo botón:
		hover_inicial.activo=true;
	}
}