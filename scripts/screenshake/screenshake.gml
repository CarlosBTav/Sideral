/// @desc Screenshake(Level1-100,Seconds)
/// @arg Level sets the strength of the shake
/// @arg Seconds sets the length of the shake in seconds

with (obj_camera){
	//shake_magnitude = argument0;
	shake_level= max(shake_level,argument0/100)
	shake_level = clamp(shake_level,0,1);
	shake_length = argument1 * game_get_speed(gamespeed_fps); //Multiplicamos los segundos por los fps para pasarle al objeto los frames que durará el efecto
}

//Fuente: https://youtu.be/r9OYXCUydGg (Shaun Spalding)