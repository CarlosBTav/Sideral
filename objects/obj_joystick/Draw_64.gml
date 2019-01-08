if (global.control_mode != control_modes.botones){
	draw_set_color(c_white);
	//Circulo contenedor
	draw_set_alpha(0.08);
    draw_circle(x,y,joystick_ratio*var_screan_size,false);
	//puntero joystick
	draw_set_alpha(.5);
    draw_circle(x+var_x_dir,y+var_y_dir,28*var_screan_size,false);
	draw_circle(x+var_x_dir,y+var_y_dir,23*var_screan_size,false);
	draw_set_alpha(1);
}