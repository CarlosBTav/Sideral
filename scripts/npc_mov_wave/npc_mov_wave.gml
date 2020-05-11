/// @description npc_mov_wave
  
if(instance_exists(obj_nave)){ 
	//var radio = 200;
	
	angle += .05;
	var wave_angle = sin(angle);
	
	var target_dir = point_direction (x,y,obj_nave.x,obj_nave.y); //Seguir a la nave 
    //direction += angle_difference(target_dir,image_angle)/spd_giro;
	direction = 0 + wave_angle*45;
}
//else estado = states.patrulla;