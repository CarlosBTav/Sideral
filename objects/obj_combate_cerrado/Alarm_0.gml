/// @description Parar
//Esperamos un par de frames para dejar que se puedan crear más oleadas desde otro lao.
if(!npc_onscreen()){
	activo=false;
	obj_camera.foco=obj_nave;
	audio_stop_sound(snd_musica_combate);
	//Retomar música
}