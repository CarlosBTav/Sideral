/// @description Dibujar mar con alfa
draw_set_alpha (alpha);
draw_circle_colour (x,y,attached.radio_water,attached.col1,attached.col2,false);
draw_set_alpha(1);


#region Draw agua
if (attached.planeta_liquido = true and surface_exists(srf_water)){	
	#region water line shader
	//Dibujar superficie que tapará lo que se salga del ratio del agua
	surface_set_target(srf_water_buffer)
	draw_clear(c_white);
	draw_set_color(c_black);
	draw_circle(attached.radio_water+10,attached.radio_water+10,attached.radio_water,false);
	surface_reset_target();
	
	//-----------------------------------------------------------------------------
	// get distortion variables:
	//-------------------------------------------------------------------------
	water_shift_R		+= 1;
	water_shift_G		+= 1;
	water_shift_B		+= 1;
	var strength_x		=0.16;
	var strength_y		=.17;
	var pattern_w		= 1 * sprite_get_width(sprite_distort)  * 2;		// mustn't be <= 0
	var pattern_h		= 1 * sprite_get_height(sprite_distort) * 0.25;	// mustn't be <= 0

	// get colour variables:
	//-------------------------------------------------------------------------
	var blend_col		= make_color_hsv(255,255,255);
	var water_col		= make_color_hsv(0,0,0);
	var col_mix_0		= 0.5;
	var col_mix_1		= 0.5;
	
	var brightness		= 0.5;
	var saturation		= 1;
	var contrast		= 1;
	

	// prepare GPU & surface:
	//-------------------------------------------------------------------------
	gpu_set_tex_filter(0);
	
	
	// draw reflections, water line & flotsam reflections to surface:
	// optimization: flotsam reflectioons should actually only draw when in view
	//-------------------------------------------------------------------------
	surface_set_target(srf_water);
		draw_clear_alpha(c_black, 1);
		
		//gpu_set_colorwriteenable(true, true, true, false); // not that important but use this if you notice the water surface looses alpha
		draw_set_color(c_white);
		draw_circle_width_scripts(attached.radio_water,attached.radio_water,attached.radio_water,3,50);
		//gpu_set_colorwriteenable(true, true, true, true);
	surface_reset_target();
	
	// draw surface back to aplication:
	//-------------------------------------------------------------------------
	shader_set(shader);
		shader_set_uniform_f(u_water_shift_RGB,		water_shift_R, water_shift_G, water_shift_B);
		shader_set_uniform_f(u_distort_strength,	strength_x, strength_y);			// could be turned into a constant
		shader_set_uniform_f(u_pattern_size,		pattern_w, pattern_h);				// could be turned into a constant
		shader_set_uniform_f(u_water_col,			color_get_red(water_col)/255, color_get_green(water_col)/255, color_get_blue(water_col)/255); // could be turned into a constant
		shader_set_uniform_f(u_col_mix,				col_mix_0, col_mix_1);				// could be turned into a constant
		shader_set_uniform_f(u_brt_sat_con,			brightness, saturation, contrast);	// could be turned into a constant
		shader_set_uniform_f(u_blend_mode,			bm_add);						// for testing only
		texture_set_stage(u_distort_tex,			distort_tex);
	
		surface_set_target(srf_water_final)
			draw_clear_alpha(c_black, 1);
			draw_surface_ext(srf_water, 10, 10, 1 , 1 , 0, blend_col, .5);
		surface_reset_target()
		
	shader_reset();
	
	surface_set_target(srf_water_final)			
		draw_set_blend_mode(bm_subtract);
		draw_set_alpha(0)//Por algún motivo solo funciona así,como si estuviese invertido el alfa
		draw_surface(srf_water_buffer, 0, 0);
		draw_set_blend_mode(bm_normal);
	surface_reset_target();
	
	draw_set_blend_mode(bm_add);
	draw_surface_ext(srf_water_final, x-attached.radio_water-10, y-attached.radio_water-10, 1 , 1 , 0, attached.col2, .5);
	draw_set_blend_mode(bm_normal);
	
	// reset GPU:
	//-------------------------------------------------------------------------
	gpu_set_tex_filter(false);
	#endregion
}
#endregion
