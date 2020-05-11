/// @description 

#region Escudo
if(escudo_alpha >0 or global.escudo_health>0){
	//Parpadear si queda poca vida al escudo
	if(global.escudo_health < 15)escudo_alpha_target = wave(0.3,0.5,0.3,0);
	else escudo_alpha_target = 0.5;
	
	escudo_alpha = approach(escudo_alpha,escudo_alpha_target,0.04);  //Regularizar alfa
	escudo_alpha = clamp(escudo_alpha,0,1);
	
	draw_set_alpha(escudo_alpha)
	draw_circle_colour(x,y,escudo_radio,c_blue,c_white,true)
	draw_set_alpha(1);
}
#endregion