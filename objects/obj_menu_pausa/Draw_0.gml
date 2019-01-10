/// @description cuadricula
x_minimap = x_pause + x_offcam + x_minimap_original;
if (room = rm_pause){
    draw_sprite_ext(spr_cuadricula_larga,0,x_minimap,y_minimap_original,1,1,0,c_white,1);
}

///minimap

if (room = rm_pause){
    //Dibujar Planetas
    for (i = 0; i < ds_list_size(global.lista_planetas); i++){
        draw_set_blend_mode(bm_add);
        draw_circle_colour(x_minimap+planeta_x[i]/escala,y_minimap+planeta_y[i]/escala,planeta_w[i]*.9/escala,merge_colour(merge_colour(c_white,planeta_col[i],0.8),c_black,0.5),c_black,false);
        draw_circle_colour(x_minimap+planeta_x[i]/escala,y_minimap+planeta_y[i]/escala,planeta_w[i]*.77/escala,merge_colour(merge_colour(c_white,planeta_col[i],0.8),c_black,0.5),c_black,false);
        draw_set_blend_mode(bm_normal);
        
        scr_minimap(x_minimap,y_minimap,escala,planeta_x,planeta_y,planeta_w,planeta_col);
    }
    //Dibujar Lunas
    for (i = 0; i < ds_list_size(global.lista_lunas); i++){
        scr_minimap(x_minimap,y_minimap,escala,luna_x,luna_y,luna_w,luna_col);
    }
    //Dibujar Soles
    for (i = 0; i < ds_list_size(global.lista_soles); i++){
        draw_set_blend_mode(bm_add);
        draw_circle_colour(x_minimap+sol_x[i]/escala,y_minimap+sol_y[i]/escala,sol_w[i]*1.9/escala,merge_colour(merge_colour(c_white,c_orange,0.8),c_black,0),c_black,false);
        draw_circle_colour(x_minimap+sol_x[i]/escala,y_minimap+sol_y[i]/escala,sol_w[i]*1.5/escala,merge_colour(merge_colour(c_white,c_orange,0.8),c_black,0),c_black,false);
        draw_circle_colour(x_minimap+sol_x[i]/escala,y_minimap+sol_y[i]/escala,sol_w[i]*1.3/escala,merge_colour(c_white,c_orange,0.8),c_black,false);
        draw_circle_colour(x_minimap+sol_x[i]/escala,y_minimap+sol_y[i]/escala,sol_w[i]*1.15/escala,merge_colour(c_white,c_orange,0.8),c_black,false);
        draw_set_blend_mode(bm_normal);
        
        draw_sprite_ext(spr_sol,0,x_minimap+sol_x[i]/escala,y_minimap+sol_y[i]/escala,sol_w[i]/655/escala,sol_w[i]/655/escala,0,c_white,1);
    }
    
    //Dibujar nave
    draw_sprite_ext(spr_nave,0,x_minimap+nave_x/escala,y_minimap+nave_y/escala,3/escala,3/escala,nave_rot,c_white,1);
    draw_set_colour(c_red);
    draw_sprite_ext(spr_indicador_planetas,0,x_minimap+nave_x/escala + lengthdir_x (separacion,nave_rot),y_minimap+nave_y/escala + lengthdir_y (separacion,nave_rot),0.5,0.5,nave_rot-90,c_red,.55);
    
    //Flecha en movimiento nave
    if (separacion <24)signo = .7;
    if (separacion >34)signo = -.7;
    separacion += signo;
}

///Dibujar textos y simbolos

if (room = rm_pause){
	//Dibujar fondo a partir de la captura
	    //draw_sprite (global.pauseScreenshot,-1,0,0);

	    //Oscurecer fondo
	//    draw_set_color (c_black);
	//    draw_set_alpha (0.2);
	//    draw_rectangle(0,0,view_wview,view_hview,0);

	draw_set_halign(fa_left); 
	draw_set_font(fnt_pixel);

	//Textos
	draw_set_alpha (1);
	draw_set_color (c_ltgray);
	draw_text_transformed(room_width/23,room_height/8,string_hash_to_newline("Level: " + string(global.level)),1,1,0);
	draw_set_alpha (1);
	draw_set_color (c_white);
	draw_text_transformed(room_width/23,room_height/22,string_hash_to_newline("Universe"),1.4,1.4,0);
	draw_text_transformed(room_width/11.8,room_height/1.53,string_hash_to_newline("Home"),1,1,0);
	draw_text_transformed(room_width/11.8,room_height/1.31,string_hash_to_newline("Settings"),1,1,0);
	//draw_text_transformed(room_width/11.8,room_height/1.31,"Restart",1,1,0);
	draw_text_transformed(room_width/11.8,room_height/1.15,string_hash_to_newline("Continue"),1,1,0);

	//textos de mapa y objetivo
	draw_set_halign(fa_center); 
	draw_text_transformed_colour(room_width/map_x,room_height/22,string_hash_to_newline("Map"),1.4,1.45,0,c_map,c_map,c_map,c_map,a_map);
	draw_text_transformed_colour(room_width/objectives_x,room_height/22,string_hash_to_newline("Objectives"),1.4,1.45,0,c_objectives,c_objectives,c_objectives,c_objectives,a_objectives);


	//Simbolos
	draw_set_alpha (1);
	draw_set_color (c_white);
	draw_triangle(room_width/15.61,room_height/1.1,room_width/25,room_height/1.13,room_width/25,room_height/1.07,false);
	draw_set_halign(fa_center); 
	draw_sprite_ext(spr_home,0,room_width/19,room_height/1.46,0.4,0.4,0,c_white,1);
	draw_sprite_ext(spr_settings,0,room_width/19,room_height/1.255,0.4,0.4,0,c_white,1);
	//draw_sprite_ext(spr_replay,0,room_width/19,room_height/1.255,0.24,0.24,0,c_white,1);
}

///Dibujar textos objetivos

if (room = rm_pause){
	draw_set_halign(fa_center); 
	draw_set_font(fnt_barras);
	draw_set_alpha (1);
	draw_set_colour(c_white);
	
	//Establecer la lista de objetivos
	var rm;
	switch (global.roomAnterior){
		case rm_nivel_1: rm = obj_glados.rm1;break;
		case rm_nivel_2: rm = obj_glados.rm2;break;
		case rm_procedural: rm = obj_glados.rmp;break;
	}
	
	draw_text_transformed(x_pause + room_width*0.66,room_height/2,ds_list_find_value(rm,0),1,1,0);
	draw_text_transformed(x_pause + room_width*0.66,room_height/1.72,ds_list_find_value(rm,1),1,1,0);
}

///recuadro
if (room = rm_pause){
	col = make_color_rgb (150,150,150);
	col1= make_color_rgb (200,200,250);
	draw_set_alpha(0.25);
	//if (keyboard_check (vk_up)){
	    draw_rectangle_colour(0,0,416,720,col,col,col,col,false)
	    draw_rectangle_colour(416,0,420,720,col1,col1,col1,col1,false)   
	draw_set_alpha(1);
}

///textos debug     
//draw_text_transformed(room_width/2,room_height/20,"debug:" + string(debugg),1.4,1.4,0);