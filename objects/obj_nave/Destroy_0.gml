/// @description Explosion y GameOver

global.dead = true;
global.nave_exists = false;

screenshake(100,2);

explosion(7);
explosion(7);
instance_create(x,y,obj_GameOver);

///Desactivar particulas
part_emitter_destroy(ps_humo,pe_humo)
part_emitter_destroy(ps_fuego,pe_fuego)
audio_stop_sound(snd_propulsion);