//global.control_mode ++;
//if (global.control_mode >= control_modes.size)global.control_mode = 0;

if (global.control_mode == control_modes.botones)global.control_mode = control_modes.joystick;
else global.control_mode = control_modes.botones;

image_index = global.control_mode;

audio_play_sound(snd_bip_seleccion,1,0);