/// @description Ajustes variables (Alfa a 0,..)

if(instance_exists(obj_gui_boton_b)){
	obj_gui_boton_b.image_alpha_to = 0;
	obj_gui_boton_b.image_alpha = 0;
}

instance_destroy(obj_boton_colonizar);

obj_camera.x = obj_nave.x;
obj_camera.y = obj_nave.y;

with(obj_spawner_rocas_y_cometas)instance_destroy(); 

