/// @description scr_input

A = keyboard_check(ord("A"));
D = keyboard_check(ord("D"));



//tactil

W = max(input_boton_circular(obj_gui_boton_a),keyboard_check(ord("W")));

b_shoot = max(input_boton_circular(obj_gui_boton_b),keyboard_check(vk_space));
	
for (var device = 0;device < 4;device++){
	if(device_mouse_check_button(device,mb_left)){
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
