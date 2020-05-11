/// hit (daño,flash,sound,shake)
/// @description hit (daño,flash,sound,shake)
/// @param daño
/// @param flash
/// @param sound
/// @param shake

/*
if(shields_obj_array[shield].hp>0){
	with(shields_obj_array[shield])scr_hit_escudo(30);
}*/


var damage = argument[0];

flash=5;
audio_play_sound (snd_hit,2,0);
screenshake(150*damage/global.hp_max,0.4);
//global.hp -= damage;

debug(100*damage/global.hp_max)