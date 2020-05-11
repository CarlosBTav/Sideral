/// @arg x1
/// @arg y1
/// @arg x2
/// @arg y2

//Creamos una instancia de botón y hacemos que las coordenadas sean los dos extremos del rectángulo.

var x1 =argument[0]
var y1 =argument[1]
var x2 =argument[2]
var y2 =argument[3]
var spr_width = sprite_get_width(spr_gui_boton);
var spr_height = sprite_get_height(spr_gui_boton);


var boton = instance_create_layer(0,0,"control_layer",obj_gui_boton);
with(boton){
	image_xscale= (x2-x1)/spr_width
	image_yscale= (y2-y1)/spr_height
	x= x1+sprite_width/2 //Debido a que el sprite está centrado
	y= y1+sprite_height/2
}

return boton;