///scr_red_hit
//La nave parpadea roja por daño

image_blend = make_colour_rgb(255,150,110);
alarm[0] = room_speed*0.1;
audio_play_sound (snd_hit,2,0);