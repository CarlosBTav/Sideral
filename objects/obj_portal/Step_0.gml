/// @description ?
image_angle --;
scr_gravedad(obj_nave);

//trancision
if(instance_exists(obj_nave)and distance_to_object(obj_nave)<300){
	//Pasar de nivel
	if(room_next(room)!=rm_pause)transition(trans_mode.next);
	else transition(trans_mode.restart);
	
	global.hasControl = false;
	
	//aumentar la gravedad y disminuir alpha poco a poco
	masa = 20000;
	obj_nave.image_alpha-=0.03;
}
