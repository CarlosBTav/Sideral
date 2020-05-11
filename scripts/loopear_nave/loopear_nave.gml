/// @description loopear_nave()

//Usamos las variables temporales porque la pocisión actual de la nave tarda un frame en actualizarse y
//el script de destacar se haria en las coordenadas anteriores a la teletransportación

var margen = 50;

if(global.nave_exists){
	//y
	if(obj_nave.y<camera_get_view_y(view_camera[0])-margen){
		var yy =camera_get_view_y(view_camera[0])+camera_get_view_height(view_camera[0])+margen;
		obj_nave.phy_position_y = yy;
		destacar(obj_nave.phy_position_x,yy,false);
	}
	else if(obj_nave.y>camera_get_view_y(view_camera[0])+camera_get_view_height(view_camera[0])+margen){
		var yy =camera_get_view_y(view_camera[0])-margen;
		obj_nave.phy_position_y = yy;
		destacar(obj_nave.phy_position_x,yy,false);
	}
	//x
	if(obj_nave.x<camera_get_view_x(view_camera[0])-margen){
		var xx=camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0])+margen;
		obj_nave.phy_position_x = xx;
		destacar(xx,obj_nave.phy_position_y,false);
	}
	else if(obj_nave.x>camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0])+margen){
		var xx=camera_get_view_x(view_camera[0])-margen;
		obj_nave.phy_position_x = xx;
		destacar(xx,obj_nave.phy_position_y,false);
	}
}