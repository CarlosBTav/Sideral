/// @description dibujar texto

//Titulo
if (y > 0){
	alpha_titulo = min(1,alpha_titulo+alpha_spd);
}
var title_offset = (1-(y+room_height*1.5)/(view_h_half+room_height*1.5))*title_offset_amount;
draw_sprite_ext(spr_titulo,0,room_width/2,room_height/2.5 + title_offset,6,7,0,c_white,alpha_titulo);

//credito inicial
draw_set_font(fnt_barras);
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_text_transformed(room_width/2,-room_height/1.3,"CSKHARD\nPresents:",5,5,0);

//Pulsa para empezar
if (y > view_h_half/1.1){
	//alpha wave
	if(!next){	//Una vez que empiece la trancisión para jugar hacemos desaparecer el botón con un fade
		if (alpha_start>=1)fase = -1;
		else if (alpha_start<=0.4)fase= 1;    

		if (alpha_start >= 0.9)paso = 0.002; //*1
		else paso = 0.015;
		alpha_start += paso*fase;
	}
	else if (start_pulsado) alpha_start = min (1,alpha_start+0.01); //Para que no parpadee mientras pulsamos
	else alpha_start -=0.05;
	
	//Draw
	//feedback escala boton
	if (start_pulsado) scale_boton = max(3.8,scale_boton-0.07);
	else scale_boton = min(4,scale_boton+0.07);
	
	draw_set_alpha(alpha_start);
	draw_text_ext_transformed(room_width/2, room_height/1.7,string_hash_to_newline("Pulsa para empezar"),10,1000,scale_boton,scale_boton,0);
	draw_set_alpha(1);
}

//Creditos
if (creditos = true){
	draw_set_color (c_black);
	draw_rectangle(0,room_height/1.025,395,room_height/1.19,0);
	draw_set_halign(fa_left);
	draw_set_color (c_white);
	draw_text_transformed (10,room_height/1.15,string_hash_to_newline("Juego en desarollo por Carlos-CSKHARD"),1,1,0);
	draw_text_transformed (10,room_height/1.08,string_hash_to_newline("Versión: Prealfa 7.9"),1,1,0);
}

/*
Notas:
-1: Le bajamos la velocidad cuando esté en alfa casi 1 para que se quede más tiempo visible y parpadee cada cierto tiempo.