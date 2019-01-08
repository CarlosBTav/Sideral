/// @description sonido explosion

if (distance_to_object(obj_nave) < 3000){
    instance_create(x,y,obj_explosion);
    screenshake(15,0.15)
    snd = audio_play_sound (snd_explosion_fuerte,2,0);
    dist = 1-(distance_to_object(obj_nave)/3000)
    audio_sound_gain(snd,dist,0);
}

///Detener particulas
part_emitter_destroy(part_cometa,cometa_emitter)

