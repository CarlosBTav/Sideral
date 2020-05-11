/// @description

if(room=rm_tienda){
	//Titulo
	draw_set_halign(fa_center)
	draw_set_valign(fa_middle)
	draw_set_color(c_white);
	draw_set_font(fnt_Gasalt)
	draw_text(gui_width/2,50,"M E J O R A S");

	//Dinero
	draw_set_color(make_color_rgb(255,255-dinero_shake*20,255-dinero_shake*20))
	draw_sprite_ext(spr_dinero,0,view_wport[0]/2-15+dinero_offset,90,.2,.2,0,c_white,1);
	draw_text_transformed(view_wport[0]/2+15+dinero_offset,90,global.dinero,.95,.95,0);

	#region Botones
	debug(id);
	shop_obj(gui_width/5,gui_height/2,100,100,0);
	
	shop_obj(gui_width/2.5,gui_height/2,100,100,1)
	#endregion
	
	#region Descripcion
	//Rectángulo
	draw_set_blend_mode(bm_subtract)
	draw_rectangle_color(gui_width/1.8,150,gui_width/1.05,580,c_white,c_black,c_black,c_black,false);
	//Linea
	draw_set_blend_mode(bm_add)
	draw_line_color(gui_width/1.8+20,200,gui_width/1.2,200,c_white,c_black)
	draw_set_blend_mode(bm_normal)
	draw_set_color(c_white);
	
	//Texto
	draw_set_halign(fa_left)
	draw_text(gui_width/1.8+20,180,string(mejoras_matriz[mejora_boton[icon_selected],mejoras_datos.nombre])+":");
	draw_set_valign(fa_top)//Porque escribimos hacia abajo
	draw_text_ext(gui_width/1.8+20,220,mejoras_matriz[mejora_boton[icon_selected],mejoras_datos.descripcion],30,450)
	#endregion

	//Boton vuelta
	draw_set_valign(fa_middle)
	var boton2 = scr_boton(gui_width/2,650,gui_width/5,80);
	if (boton2)room_goto(global.room_playing);
	draw_set_halign(fa_center)
	draw_text(gui_width/2,650,"Cancelar mejora");
}


else if(instance_exists(obj_nave) and obj_nave.landed>1){
	var boton = scr_boton(gui_width/2,650,gui_width/5,80);
	if (boton){
		if(room!=rm_tienda){
			planeta = instance_nearest(obj_nave.phy_position_x,obj_nave.phy_position_y,obj_planeta);
			plataforma = obj_nave.landed;
			preparar_tienda();
			room_goto_menu(rm_tienda);
		}
	}
		
	draw_set_color(c_white);
	draw_set_halign(fa_center)
	draw_text(gui_width/2,650,"Mejorar");
}
