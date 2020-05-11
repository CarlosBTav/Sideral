if (room != rm_menu and room != rm_pause and room != rm_tienda){
	var width = 100;

	//Barrera room
	draw_line_width_colour(0,0,0,room_height,width,c_white,c_white);
	draw_line_width_colour(0,0,room_width,0,width,c_white,c_white);
	draw_line_width_colour(room_width,0,room_width,room_height,width,c_white,c_white);
	draw_line_width_colour(0,room_height,room_width,room_height,width,c_white,c_white);
}

if(keyboard_check(vk_add)){
physics_world_draw_debug(phy_debug_render_shapes)
physics_world_draw_debug(phy_debug_render_coms)	
}