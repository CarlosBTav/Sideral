/// @description agitar pantalla y sonido
screenshake(10,0.2);
audio_play_sound (snd_explosion,2,0);

instance_destroy();
with (other) {
instance_destroy();
}
