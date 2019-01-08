/// @description Sustituir nuevo texto

with (obj_text) instance_destroy();

texto = "Misión: Aterriza en un planeta y colonizalo";

//alarm [0] = room_speed * 1;  //Detener audio
scr_text(texto,30,1280/2,35);

alarm[2] = room_speed * 5;

