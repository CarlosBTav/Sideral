/// @desc Screenshake(magnitude,seconds)
/// @arg Magnitude sets the strength of the shake (radius in pixels)
/// @arg Frames sets the length of the shake in seconds

with (obj_camera){
	if(argument0 > shake_remain){
		shake_magnitude = argument0;
		shake_remain = argument0;
		shake_length = argument1 * game_get_speed(gamespeed_fps); //Multiplicamos los segundos por los fps para pasarle al objeto los frames que durará el efecto
	}
}

//Fuente: https://youtu.be/r9OYXCUydGg (Shaun Spalding)