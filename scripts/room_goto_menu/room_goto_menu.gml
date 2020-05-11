///@descripcion Ir a room menu guardando la room en la que estabamos
///@arg room_menu

//Se usa para ir a pausa y a tienda

room_persistent = true;
audio_stop_sound(snd_propulsion);
room_goto(argument[0]);