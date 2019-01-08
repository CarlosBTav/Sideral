/// @description recibir daño
with(obj_nave){
    hp -=1;
    flash=5;
	audio_play_sound (snd_hit,2,0);
}

instance_destroy();