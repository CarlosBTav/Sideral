/// @description update speed
x += hspeed;
y += vspeed;

#region colisiones
//W-nave
colliding = collision_rectangle(x,y,x+50,y+50,obj_nave,true,true);
if (colliding != noone){
	//event_perform_object(colliding,ev_collision,obj_bala2); //-> No funciona
	with(colliding){
		event_perform(ev_collision,obj_bala_enemiga);
	}
	
	instance_destroy();
	instance_create_layer(x,y,"explosions",obj_bullet_hit);
}

//W-planeta
if(instance_exists(obj_planeta)){
	nearest_planet = instance_nearest(x,y,obj_planeta);
	nearest_dist = distance_to_point(nearest_planet.x,nearest_planet.y);
	if (nearest_dist < nearest_planet.radioDist){
		instance_destroy();
		instance_create_layer(x,y,"explosions",obj_bullet_hit);
	}
}
#endregion

//disminuir tamaño
image_xscale -= 0.05;
image_yscale = image_xscale;
