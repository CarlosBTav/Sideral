/// @description Pasar textos

#region Pasar textos
if(instance_exists(obj_text)){
	if(mouse_check_button_pressed(mb_left)){
		if(txt.text_typing){
			//completar texto
			with(txt)time = text_length-1; //Completar texto.Ponemos -1 para que se ejecute el código que completa el texto en el objeto.También podriamos hacer esto mismo aumentando la velocidad de escritura pero no queda tan guay.
		}
		else{
			//siguiente
			if(texto = 2){
				if(obj_nave.impulsando){
					texto++;
					with (txt) instance_destroy();
					alarm[2] = 1;	
				}
			}
			else{
				with (txt) instance_destroy();
				texto++;
				alarm[2] = 1;
			}
		}
	}
}
#endregion

#region Acciones tutorial
if(texto = 1 or texto = 2)scr_glow(obj_gui_boton_a);
#endregion