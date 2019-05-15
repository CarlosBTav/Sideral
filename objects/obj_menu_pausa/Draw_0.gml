/// @description cuadricula
x_minimap = x_pause + x_offcam + x_minimap_original;

if (room = rm_pause){	
	/*		
	#region Dibujar fondo a partir de la captura
	draw_sprite (global.pauseScreenshot,-1,0,0);
	//Oscurecer fondo
	draw_set_color (c_black);
	draw_set_alpha (0.2);
	draw_rectangle(0,0,view_wview,view_hview,0);
	#endregion
	*/
	
	#region minimap
	draw_set_alpha(1);
	draw_sprite_ext(spr_cuadricula_larga,0,x_minimap,y_minimap_original,1,1,0,c_white,1);
    //Dibujar Planetas
    for (i = 0; i < ds_list_size(global.lista_planetas); i++){
        draw_set_blend_mode(bm_add);
        draw_circle_colour(x_minimap+planeta_x[i]/escala,y_minimap+planeta_y[i]/escala,planeta_w[i]*.9/escala,merge_colour(merge_colour(c_white,planeta_col[i],0.8),c_black,0.5),c_black,false);
        draw_circle_colour(x_minimap+planeta_x[i]/escala,y_minimap+planeta_y[i]/escala,planeta_w[i]*.77/escala,merge_colour(merge_colour(c_white,planeta_col[i],0.8),c_black,0.5),c_black,false);
        draw_set_blend_mode(bm_normal);
        
		draw_sprite_ext(spr_luna,0,x_minimap+planeta_x[i]/escala,y_minimap+planeta_y[i]/escala,planeta_w[i]/70/escala,planeta_w[i]/70/escala,0,planeta_col[i],1);
    }
    //Dibujar Lunas
    for (i = 0; i < ds_list_size(global.lista_lunas); i++){
		draw_sprite_ext(spr_luna,0,x_minimap+luna_x[i]/escala,y_minimap+luna_y[i]/escala,luna_w[i]/70/escala,luna_w[i]/70/escala,0,luna_col[i],1);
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
	#endregion
	
	///Dibujar textos, simbolos e iconos
	draw_set_halign(fa_left);
	draw_set_valign(fa_middle); 
	draw_set_font(fnt_pixel);

	//Textos
	draw_set_alpha (1);
	draw_set_color (c_yellow);
	draw_text_transformed(room_width/14,room_height/6,obj_glados.materiales_array[materiales.coin],.8,.8,0);
	draw_set_alpha (1);
	draw_set_color (c_white);
	draw_text_transformed(room_width/23,room_height/10,"Level: " + string(global.level),1.4,1.4,0);
	draw_text_transformed(room_width/11.8,room_height/1.46,"Home",1,1,0);
	draw_text_transformed(room_width/11.8,room_height/1.255,"Settings",1,1,0);
	//draw_text_transformed(room_width/11.8,room_height/1.31,"Restart",1,1,0);
	draw_text_transformed(room_width/11.8,room_height/1.1,"Continue",1,1,0);

	//textos de mapa y objetivo
	draw_text_transformed_colour(room_width/map_x,room_height/10,"Map",1.4,1.45,0,c_map,c_map,c_map,c_map,a_map);
	draw_text_transformed_colour(room_width/objectives_x,room_height/10,"Objectives",1.4,1.45,0,c_objectives,c_objectives,c_objectives,c_objectives,a_objectives);


	//Materiales
	draw_sprite_ext(spr_materiales,materiales.coin,room_width/20,room_height/6,.13,.13,0,c_white,1);
	//draw_sprite_ext(spr_materiales,materiales.roca,room_width/20,room_height/4,.2,.2,0,c_white,1);
	//draw_sprite_ext(spr_materiales,materiales.hierro,room_width/20,room_height/5.8,.5,.5,0,c_white,1);
	//draw_sprite_ext(spr_materiales,materiales.oro,room_width/20,room_height/5.7,.5,.5,0,c_white,1);
	//draw_sprite_ext(spr_materiales,materiales.cristal,room_width/20,room_height/5.6,.5,.5,0,c_white,1);
	
	//Simbolos
	draw_triangle(room_width/15.61,room_height/1.1,room_width/25,room_height/1.13,room_width/25,room_height/1.07,false);
	draw_sprite_ext(spr_home,0,room_width/19,room_height/1.46,0.4,0.4,0,c_white,1);
	draw_sprite_ext(spr_settings,0,room_width/19,room_height/1.255,0.4,0.4,0,c_white,1);
	//draw_sprite_ext(spr_replay,0,room_width/19,room_height/1.255,0.24,0.24,0,c_white,1);

	///Dibujar textos objetivos 
	draw_set_halign(fa_middle);
	draw_set_font(fnt_barras);
	draw_set_alpha (1);
	draw_set_colour(c_white);
	
	//Establecer la lista de objetivos
	var rm;
	var txt_hgt = 0.5;
	
	#region objetivos
	//Comprobar objetivos según la room
	switch (global.room_playing){
		case rm_nivel_1: rm = obj_glados.rm1;break;
		case rm_nivel_2: rm = obj_glados.rm2;break;
		case rm_procedural: rm = obj_glados.rmp;break;
	}

	for(var i=0;i<3;i++){
		if(x_pause = 0 and goal[i]==true){ //*1
			txt_percent[i] = min(1,txt_percent[i]+0.1);
			txt_alpha[i] = max(0.3,txt_alpha[i]-0.1);
		}
		draw_set_alpha (txt_alpha[i]);
		draw_text_transformed(x_pause + room_width*0.66,room_height/hgt[i],ds_list_find_value(rm,i),1,1,0);
	
		//Tachado
		draw_set_alpha (0.3);
		if(goal[i] == true){
			var txt_size = 5+(string_width(ds_list_find_value(rm,i)))/2;
			draw_rectangle((x_pause + room_width*0.66)-txt_size,(room_height/hgt[i])-txt_hgt,(x_pause + room_width*0.66)-txt_size+(txt_size*2*txt_percent[i]),(room_height/hgt[i]),false);
		}
	}
	#endregion

	///recuadro
	col = make_color_rgb (150,150,150);
	col1= make_color_rgb (200,200,250);
	draw_set_alpha(0.25);
	//if (keyboard_check (vk_up)){
	    draw_rectangle_colour(0,0,416,720,col,col,col,col,false)
	    draw_rectangle_colour(416,0,420,720,col1,col1,col1,col1,false)   
	draw_set_alpha(1);
}

/*Notas
-1: Solo hacemos el tachado del objetivo si la cámara está en el menú de objetivos
*/