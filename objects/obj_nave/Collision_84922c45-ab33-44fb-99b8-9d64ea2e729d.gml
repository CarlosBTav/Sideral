/// @description recibir daño

global.hp -=1;
flash=5;
audio_play_sound (snd_hit,2,0);

/*
with (other) {
	instance_destroy();
}
*/