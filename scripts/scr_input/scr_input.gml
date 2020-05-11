/// @description scr_input

A = keyboard_check(ord("A"));
W = keyboard_check(ord("W"));
D = keyboard_check(ord("D"));

b_shoot = keyboard_check(vk_space);

//tactil
for (var device = 0;device < 4;device++){
	if(device_mouse_check_button(device,mb_left)){
		if (instance_exists(obj_gui_boton_a) and point_distance(device_mouse_x_to_gui(device),device_mouse_y_to_gui(device),obj_gui_boton_a.x,obj_gui_boton_a.y)< obj_gui_boton_a.sprite_height/1.3){ //Si dividimos entre dos no damos margen a tocar un poco fuera, pero si dividimos entre un poco menos sí
			W = true;
		}

		if(instance_exists(obj_gui_boton_b))if (point_distance(device_mouse_x_to_gui(device),device_mouse_y_to_gui(device),obj_gui_boton_b.x,obj_gui_boton_b.y)< obj_gui_boton_b.sprite_height/1.8){
			b_shoot = true;
		}
	
		if(instance_exists(obj_glados.bs_flecha_izq)){ //Solo comprobamos uno de los dos porque siempre se deberian crear juntos
			if (point_distance(device_mouse_x_to_gui(device),device_mouse_y_to_gui(device),obj_glados.bs_flecha_izq.x,obj_glados.bs_flecha_izq.y)< obj_glados.bs_flecha_izq.sprite_height/1.8){
				A = true;
			}
			if (point_distance(device_mouse_x_to_gui(device),device_mouse_y_to_gui(device),obj_glados.bs_flecha_der.x,obj_glados.bs_flecha_der.y)< obj_glados.bs_flecha_der.sprite_height/1.8){
				D = true;
			}
		}
	}
}