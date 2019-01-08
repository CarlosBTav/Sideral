/// @description ///cambiar modo joystick
if (global.control_mode !=control_modes.botones){
	if(global.joystick_mode = 1)global.joystick_mode = 0;
	else global.joystick_mode = 1;

	//Sonido click
	audio_play_sound(snd_bip_seleccion,1,0);
}