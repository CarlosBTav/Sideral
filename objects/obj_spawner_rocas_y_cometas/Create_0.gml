/// @description variables
radio_area_spawn = 500;
angle_size = 40;
dis = 300 + radio_area_spawn; //Distancia del area de spawneo del border.*1
global.modoHardcore = "OFF";

///spawn cometas
tiempo_spawn_cometa = 60;
spawn_chance_comet = 50; //En porcentaje(0-100). Se aplica una vez cada vez que se activa la alarma.
alarm[0] = room_speed * tiempo_spawn_cometa;
dis_cometa = 500;

///spawn asteroides
tiempo_spawn_asteroides = 10;
alarm[1] = room_speed * tiempo_spawn_asteroides;



//Variables cámara
cam = view_camera[0];

view_w = camera_get_view_width(cam);
view_h = camera_get_view_height(cam);
view_x = camera_get_view_x(cam);
view_y = camera_get_view_y(cam);

/*
-nota 1: El primer número viene del radio máximo de las rocas con su máxima escala.
	Eso sumado a el radio de area de spawn hace que ni en el peor caso aparezcan
	rocas en el area de visión.Siempre tomamos un poco más por precaución
*/