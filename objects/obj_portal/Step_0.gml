/// @description ?

if (active){
	scr_gravedad(obj_nave);
	if(rot_spd > 1)rot_spd -=0.3;
	image_angle -= rot_spd;
	
	if(image_xscale<1){
		image_xscale +=0.05;
		image_yscale = image_xscale;
		rot_spd = 10; //Gira más rápido al abrirse
	}
	
	if(image_alpha<1)image_alpha +=0.08;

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
}