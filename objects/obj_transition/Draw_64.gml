/// @description Dibujar cuadro negro

if (mode != trans_mode.off){
	draw_set_color (c_black);
	draw_set_alpha (alpha);
	draw_rectangle(0,0,gui_w,gui_h,false);
	draw_set_alpha(1);
}

//draw_set_color (c_white);
//draw_text (50,50,alpha)
