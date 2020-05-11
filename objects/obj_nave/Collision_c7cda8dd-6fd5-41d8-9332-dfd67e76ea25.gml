/// @description Recargas landed
scr_landing();

if (landed){
	landed=other;//Si entra aqui es que ya hemos detectado que está landed y solo lo actualizamos a 2,lo cual indica que está sobre una plataforma y para las comprobaciones sigue funcionando como verdadero si es más de uno.
	
	if (global.oxigeno < global.oxigeno_max)global.oxigeno += global.oxigeno_max/(room_speed*tiempo_recarga_oxigeno);
	if (global.combustible < global.combustible_max){
		global.combustible += global.combustible_max/(room_speed*tiempo_recarga_combustible);
		if (!audio_is_playing(snd_repostando)) audio_play_sound(snd_repostando,10,0);
    }
	if(global.hp<global.hp_max_ship)global.hp=min(global.hp_max_ship,global.hp+0.5);
}


