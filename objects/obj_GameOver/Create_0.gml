/// @description variables
global.gameover = true;
audio_play_sound(snd_gameover,10,0);
transition(trans_mode.restart);
room_restart();