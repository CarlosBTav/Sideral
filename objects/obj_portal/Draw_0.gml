/// @description Fondo oscuro portal

//Dibujar fondo oscuro
var radio = image_xscale*sprite_width/1.9;
draw_set_alpha(.5)
draw_set_blend_mode(bm_subtract)
draw_circle_color(x,y,radio,c_white,c_black,false)
draw_set_alpha(1)
draw_set_blend_mode(bm_normal)
	
draw_self();