/// @description Iniciar

audio_play_sound(snd_musica_combate,1,1);
obj_glados.music = 0;

obj_nave.phy_linear_damping = .5; //Realmente solo haria falta llamarlo una vez
obj_camera.target_zoom =1.7; //Realmente solo haria falta llamarlo una vez
activo = true;