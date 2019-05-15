/// @description notificaciones y debug
#region Debug
draw_set_halign(fa_left);
draw_set_color(c_white);

//draw_text_transformed(30, 60, "fps" + string(fps_real),0.7,0.7,0);
//draw_text(100,50,"mouse to gui->"+string(device_mouse_x_to_gui(0)));
//draw_text(100,150,"hover->"+string(hovering()));

#endregion


#region Show goals completed
if(notif_active){
	draw_set_halign(fa_center);
	if(notif_show){
		notif_pos += min(0.023,(1.17-notif_pos)/5); //solo desacelera al final
		notif_alfa = min(1,notif_alfa+0.07);
	}
	else{
		notif_pos += max(-0.015,-0.005-(3*(0.025+((0.92-notif_pos)/10)))); //ecuación rara para que acelere poco a poco
		notif_alfa = max(0,notif_alfa-0.1);
		if(notif_pos < 0.93)notif_active = false;//Para poder llamar a la función otra vez.Nos indica cuando acaba
	}
	notif_pos = clamp(notif_pos,0.92,1.17);
	g=2;
	draw_set_alpha(notif_alfa);
	draw_text(display_get_gui_width()/2,display_get_gui_height()/notif_pos,notif_text)
}
#endregion