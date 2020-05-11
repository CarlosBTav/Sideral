/// @description añadir letras con el tiempo
if (time < text_length){
	time += spd;
	print = string_copy(text,0,time);
}

//Alfa
draw_set_alpha(alpha);
if(active and alpha < 1) alpha = min(1,alpha+alpha_spd_in);
else if (!active and alpha > 0) alpha = max(0,alpha-alpha_spd_out);
if (alpha == 0 and !active)instance_destroy();

///Renderizar textbox & text
//box
if(textbox){
	if(centered){
		draw_set_color(c_black);
		draw_rectangle(x-text_width/2,y,x+text_width/2+padding*2,y+boxheight,false);
		draw_set_color(c_gray);
		draw_rectangle(x-text_width/2,y,x+text_width/2+padding*2,y+boxheight,true);
	}
	else{
		draw_set_color(c_black);
		draw_rectangle(x,y,x+boxwidth,y+boxheight,false);
		draw_set_color(c_gray);
		draw_rectangle(x,y,x+boxwidth,y+boxheight,true);
	}
	/*
	if(textbox_flecha){
		draw_set_color(c_white);
		draw_triangle(x+boxwidth/1.8,y+boxheight/3,x+boxwidth/2+10,y+boxheight/2,x+boxwidth/1.8,y+boxheight,false);	
	}*/
}


//text
draw_set_font(font);
draw_set_color(c_white);
draw_set_valign(fa_top);
if(centered)draw_set_halign(fa_center); else draw_set_halign(fa_left)
draw_text_ext
(
    x + padding,
    y + padding,
    print,
    font_size+(font_size/2),
    maxlength
);
draw_set_alpha(1);
