/// @description Explosion y GameOver
global.dead = true;
screenshake(50,1);

instance_create(x,y,obj_explosion);
instance_create(x,y,obj_GameOver);

///Desactivar particulas
part_emitter_destroy(ps_chispas,pe_chispas)
part_emitter_destroy(ps_humo,pe_humo)
part_emitter_destroy(ps_fuego,pe_fuego)
audio_stop_sound(snd_propulsion);