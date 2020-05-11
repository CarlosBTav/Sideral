/// @description 
//room_get_name(room)="rm_nivel_1"

boton_impulso_activo = false;
global.hasControl = false; //No se puede mover hasta que aparezca el botón de impulso
wave_boton = true; //Para que el boton parpadee
bool_mostrado_planeta_superior = false;

obj_camera.cam_y_set_to = 0.75;	


alarm[0] = room_speed * 3.5;
alarm[1] = 1;
alarm[2] = room_speed * 2;

obj_nave.escudo_alpha_target = 0;
obj_nave.escudo_alpha = 0;