/// @description Recargas landed
scr_landing();

if (landed == true){
	if (global.oxigeno < global.oxigeno_max)global.oxigeno += global.oxigeno_max/(room_speed*tiempo_recarga_oxigeno);
	if (global.combustible < global.combustible_max){
		global.combustible += global.combustible_max/(room_speed*tiempo_recarga_combustible);
		if (!audio_is_playing(snd_repostando)) audio_play_sound(snd_repostando,10,0);
    }
	if(global.hp<global.hp_max)global.hp=min(global.hp_max,global.hp+0.5);
}

if (other.alpha > 0.5) room_goto_next(); //Temporal muy cutre!