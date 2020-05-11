/// @description Ajustes variables (Alfa a 0,..)

obj_gui_boton_a.image_alpha_to = 0;
obj_gui_boton_a.image_alpha = 0;

obj_gui_boton_b.image_alpha_to = 0;
obj_gui_boton_b.image_alpha = 0;

obj_gui_flecha.image_alpha_to = 0;
obj_gui_flecha.image_alpha = 0;


obj_gui_separador.image_alpha_to = 0;
obj_gui_separador.image_alpha = 0;

//obj_datos.image_alpha = 0;

obj_datos.image_alpha = 0;

instance_destroy(obj_boton_colonizar);

if(instance_exists(obj_joystick))obj_joystick.image_alpha_to = 0;

obj_nave.fuerza_ajuste_giro = 100 //Hacemos más fuerte la ayuda en el primer nivel
obj_nave.max_speed =30;