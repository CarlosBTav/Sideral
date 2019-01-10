/// @description ?
image_angle --;

scr_gravedad(obj_nave);

//trancision
if(instance_exists(obj_nave)and point_distance(x,y,obj_nave.x,obj_nave.y)<200){
	//Pasar de nivel
	if(room_next(room)!=rm_pause)transition(trans_mode.next);
	else transition(trans_mode.restart);
	
	obj_camera.foco = other;
	global.hasControl = false;
	screenshake(10,1);
	
	//aumentar la gravedad y disminuir alpha poco a poco
	masa = 20000;
	obj_nave.image_alpha-=0.03;
}
