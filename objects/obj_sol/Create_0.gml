/// @description Propiedad Planeta
colonizado = true;
masa = 180100;
indicadorExists = 0;
phy_angular_velocity = 2.5;
image_speed = 0;
dead =false;
distancia_sol = 0;

radioDist = 680 * image_xscale;
dist_atmosfera = radioDist + 800*image_xscale; //Para los asteroides que se ponen rojos y para saber en general cuando estamos dentro del rango del sol

///crear sonido

s_emit = audio_emitter_create();
audio_falloff_set_model(audio_falloff_exponent_distance);
audio_emitter_falloff(s_emit, 2500, 4000, 10);  //el paso del falloff debe ser grande
audio_play_sound_on(s_emit, snd_sun, true, 10);
audio_emitter_position(s_emit, x, y, 0);

