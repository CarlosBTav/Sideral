/// @description 

if(instance_exists(obj_nave)){
	var xx= x+(obj_nave.phy_position_x-padre_origen_x);
	var yy= y+(obj_nave.phy_position_y-padre_origen_y);

	radio-=8;
	if(radio<=0)instance_destroy()
	else{
		draw_set_color(c_white)
		draw_set_alpha(1)

		draw_circle(xx,yy,radio,false)

		draw_set_alpha(0.5)
		draw_circle(xx,yy,radio*1.5,false)
	}
}