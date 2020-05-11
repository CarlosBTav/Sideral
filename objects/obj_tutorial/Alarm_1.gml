/// @description Sustituir nuevo texto

with (obj_text) instance_destroy();

texto = "Empezemos por lo básico: Este es el botón de impulso.Mientras lo mantegas pulsado impulsaras la nave de frente.";

alarm [2] = room_speed * 5;
scr_text(texto,30,1280/2,35,4,true);

tutorial_finger(500,500,5);
