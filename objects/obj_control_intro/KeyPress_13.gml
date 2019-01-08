if (global.soltado){
    if (textoFinalizado){
    audio_play_sound(snd_click,2,0);
    if (audio_is_playing(snd_typing))audio_stop_sound(snd_typing);
        transition(trans_mode.next)
    }
    else {
        with(obj_text)
        {
        instance_destroy();
        }
        scr_text(texto,1000,5,5);
        audio_stop_sound(snd_typing);
        textoFinalizado = 1;
    }
}


