xx = room_width/2;
yy = room_height/2;

texto = @"Año 2098,
Eres un hacker informático mundialmente conocido por haberle dado dislike a un vídeo de Sette Marquez.

Hoy la humanidad te declara la guerra y debes escapar.
La única escapatoria era abandonar la tierra así que agarras la nave de tu abuelo y te lanzas a la aventura espacial!

Crece,hazte fuerte y vuelve a la tierra para imponerte.";

audio_play_sound(snd_typing,0,1);
audio_sound_gain(snd_typing,.5,0);
alarm [0] = room_speed * 8.5;  //Detener audio
scr_text(texto,.7,5,5);

global.soltado = 0;
textoFinalizado = 0;

