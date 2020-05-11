/// @description Comprar mejora(mejora)
/// @arg mejora

var mejora = argument[0];

if(global.dinero>50){
	global.dinero-=50;
	aplicar_mejora(mejora);
	audio_play_sound(snd_mejora,1,0);//Sonido mejora hecha
	return true;
}
else{
	debug("TE FALTA DINERO");
	audio_play_sound(snd_accion_denegada,1,0);	//Sonido
	dinero_shake = 7;
	return false;
}