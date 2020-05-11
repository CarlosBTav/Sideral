/// shop_obj(x,y,size)
/// @param x
/// @param y
/// @param ancho
/// @param alto
/// @param sprite?

//Este script dibuja el botón y funciona como botón devolviendo si se pulsa.
//Va en evento draw gui

var xx = argument[0];
var yy = argument[1];
var ancho = argument[2];
var alto = argument[3];


#region Draw botón
draw_set_color(c_white);
draw_rectangle(xx-ancho/2,yy-alto/2,xx+ancho/2,yy+alto/2,true);

if(argument_count>4){
	var xscale = ancho/sprite_get_width(argument[4])
	var yscale = xscale; //Suponemos que es cuadrado
	draw_sprite_ext(argument[4],0,xx,yy,xscale,yscale,0,c_white,1)
}
#endregion

#region Detectar si pulsado
for(temp_joystick=0; temp_joystick<4; temp_joystick++){
	if(device_mouse_check_button_pressed(temp_joystick,mb_left) && device_mouse_x_to_gui(temp_joystick) < xx+ancho && device_mouse_x_to_gui(temp_joystick) > xx-ancho && device_mouse_y_to_gui(temp_joystick) > yy-alto && device_mouse_y_to_gui(temp_joystick) < yy+alto){
		audio_play_sound(snd_bip,1,0);		
		return true; //Acaba el script
	}
}

return false;
#endregion