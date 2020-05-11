/// @description Dibujar cuadro negro

if (mode != trans_mode.off){
	if(mode=trans_mode.flash){
		color=c_white;
		draw_set_blend_mode(bm_add)
	}
	else{
		color=c_black;	
	}
	
	draw_set_color (color);
	draw_set_alpha (alpha);
	
	draw_rectangle(0,0,gui_w,gui_h,false);
	
	draw_set_alpha(1);
	draw_set_blend_mode(bm_normal)
}