/// @description ?

if (tiempo_pulsado/room_speed < 1 and next == false and cinematica == false){
	audio_play_sound(snd_click_inicio,1,0);
    transition(trans_mode.next);
	next = true;
}

//resetear variables
start_pulsado= false;
tiempo_pulsado = 0;