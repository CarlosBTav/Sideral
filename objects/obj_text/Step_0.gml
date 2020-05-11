/// @description sonido
if (time < text_length){
    if(!audio_is_playing(snd_typing))audio_play_sound(snd_typing,10,0);
}

else {
	audio_stop_sound(snd_typing);
	text_typing = false;	
}

