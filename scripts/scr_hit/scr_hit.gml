/// hit (daño,flash,sound,shake)
/// @description hit (daño,flash,sound,shake)
/// @param daño
/// @param flash
/// @param sound
/// @param shake

var damage = argument[0];

flash=5;
audio_play_sound (snd_hit,2,0);
screenshake(20,0.2);
global.hp -= damage;