/// @description Sonido
//Screenshake solo se hace cuando lo mata el jugador
audio_play_sound (snd_explosion,2,0);
explosion(1);
///Actualizar numero de naves en attached
if(planeta_padre != noone)spawn_padre.naves -= 1;

repeat(2){
	var xx = random(50)
	var yy = random(50)
	instance_create(x+xx,y+yy,obj_lootbox);
}