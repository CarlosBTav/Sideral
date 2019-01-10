/// @description Explosion y GameOver
global.dead = true;
screenshake(50,1);

instance_create(x,y,obj_explosion);
instance_create(x,y,obj_GameOver);

///Desactivar particulas
part_emitter_destroy(part_sys_chispas,part_emit_chispas)
part_emitter_destroy(partPower_sys,partPower_emit)
part_emitter_destroy(fuego_sys,fuego_emitter)
audio_stop_sound(snd_propulsion);