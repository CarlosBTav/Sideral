/// @description hacer daño si sumergido
if(over_water){
    global.hp -= .5;
    flash=5;
	audio_play_sound (snd_hit,2,0);
}
activado = true;

