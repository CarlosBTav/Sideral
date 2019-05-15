/// @description tab_izquierda()  
if(pause_tab != pause_tabs.objetivos){ //Comprobamos para no reproducir el sonido si no se pasa de pestaña
	pause_tab = pause_tabs.objetivos;
	audio_play_sound(snd_swipe,1,0);
}