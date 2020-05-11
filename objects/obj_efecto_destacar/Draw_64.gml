/// @description 


if(acelerar){
	radio= approach(radio,radio_target,acelerar)
	acelerar +=aceleracion;
}
else radio = approach_gradualmente(radio,radio_target,suavidad_reduccion_radio);

image_alpha =approach_gradualmente(image_alpha,-alfa_reduccion,9);
draw_set_alpha(image_alpha)
	
draw_set_blend_mode(bm_add)
	
if(!gui)draw_circle_color(x_to_gui(foco_x),y_to_gui(foco_y),radio,c_black,c_gray,false)
else draw_circle_color(foco_x,foco_y,radio,c_black,c_gray,false)

draw_set_alpha(1)
draw_set_blend_mode(bm_normal)