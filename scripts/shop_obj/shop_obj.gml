/// shop_obj(x,y,size)
/// @param x
/// @param y
/// @param ancho
/// @param alto
/// @param numero_icon

//Este script dibuja el botón y funciona como botón devolviendo si se pulsa.
//Va en evento draw gui

var xx = argument[0];
var yy = argument[1];
var ancho = argument[2];
var alto = argument[3];
var num_icon = argument[4];
var mejora = mejora_boton[num_icon];
var sprite=mejoras_matriz[mejora,mejoras_datos.sprite];


#region Draw botón
draw_set_color(c_white);
draw_rectangle(xx-ancho/2,yy-alto/2,xx+ancho/2,yy+alto/2,true);
if(icon_selected==num_icon){
	var i=1
	repeat(5){
		draw_rectangle(xx-ancho/2-i,yy-alto/2-i,xx+ancho/2+i,yy+alto/2+i,true);
		i++;
	}
}

if(argument_count>4){
	var xscale = ancho/sprite_get_width(sprite)
	var yscale = xscale; //Suponemos que es cuadrado
	draw_sprite_ext(sprite,0,xx,yy,xscale,yscale,0,c_white,1)
}
#endregion

#region Detectar si pulsado
for(temp_joystick=0; temp_joystick<4; temp_joystick++){
	if(device_mouse_check_button_pressed(temp_joystick,mb_left) && device_mouse_x_to_gui(temp_joystick) < xx+ancho && device_mouse_x_to_gui(temp_joystick) > xx-ancho && device_mouse_y_to_gui(temp_joystick) > yy-alto && device_mouse_y_to_gui(temp_joystick) < yy+alto){	
		//icon[x,0]=el numero de icono
		//Para que haga su función el botón debe haberse pulsado hace poco(estar activo) y que fuese el último pulsado.
		if(icon[num_icon,0] and icon_selected=num_icon){
			if(comprar_mejora(mejora)){
				room_goto(global.room_playing);
				transition(trans_mode.flash,global.room_playing)
				alarm[0]=1;
			}
		}
		else {
			icon[num_icon,0]=true;
			icon_selected=num_icon; 
		}
	}
}
#endregion