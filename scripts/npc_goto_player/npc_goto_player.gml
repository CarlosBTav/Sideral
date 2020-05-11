/// npc_goto_player

if(instance_exists(obj_nave)){ 
    var target_dir = point_direction (x,y,obj_nave.x,obj_nave.y); //Seguir a la nave 
    direction_target += angle_difference(target_dir,image_angle)/spd_giro;
}
else estado = states.patrulla;