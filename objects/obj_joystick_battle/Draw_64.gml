//if (global.control_mode != control_modes.botones){
	draw_set_color(c_white);
	//Circulo contenedor
	draw_set_alpha(image_alpha*global.alpha_gui*alfa_default);
    draw_circle(x,y,joystick_ratio*var_screan_size,false);//relleno
	draw_set_alpha(image_alpha*2.5*global.alpha_gui*alfa_default);
	draw_circle(x,y,joystick_ratio*var_screan_size,true);//Contorno
	//puntero joystick
	draw_set_alpha(image_alpha*3*global.alpha_gui*alfa_default);
    draw_circle(x+var_x_dir,y+var_y_dir,28*var_screan_size,false);
	draw_circle(x+var_x_dir,y+var_y_dir,25*var_screan_size,false);
	draw_set_alpha(1);
//}

//debug
/*
//draw_text(100,100,"activado="+string(activado))
for(var i=0; i<4; i++){
	if(device_mouse_check_button(i,mb_left)){
		draw_text(100,150+i*50,string(i)+": pressed")	
	}
	else draw_text(100,150+i*50,string(i)+": 0")

	draw_text (400,150+50*i,device_mouse_x_to_gui(i));
}
*/
