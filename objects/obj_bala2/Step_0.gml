/// @description update & collisions
x += hspeed;
y += vspeed;

#region colisiones
//W-npc
if(instance_exists(obj_npc_enemigo)){
	colliding = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom,obj_npc_enemigo,true,true);
	if (colliding != noone){
		//event_perform_object(colliding,ev_collision,obj_bala2); //-> No funciona
		with(colliding){
			event_perform(ev_collision,obj_bala2);
		}
		instance_destroy();
		instance_create_layer(x,y,"explosions",obj_bullet_hit);
	}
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

//W-Moon
if(instance_exists(obj_luna)){
	nearest_moon = instance_nearest(x,y,obj_luna);
	nearest_dist = distance_to_point(nearest_moon.x,nearest_moon.y);
	if (nearest_dist < nearest_moon.sprite_width/2){
		instance_destroy();
		instance_create_layer(x,y,"explosions",obj_bullet_hit);
		nearest_moon.orbitando = false; //saca a la luna de su orbita automática.Tl vez esto deberia meterse dentro del codigo de la luna
		//Aplicar impulso a la luna(IMPLEMENTAR)
	}
}

//W-Rocas
if(instance_exists(obj_padre_rocas)){
	roca = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, obj_padre_rocas, false, true);
	if (roca != noone){
		instance_destroy();
		instance_create_layer(x,y,"explosions",obj_bullet_hit);
		with (roca){
			hp --;
			event_user(0);
		}
	}
}
#endregion

/*
//disminuir tamaño
image_xscale -= 0.1;
image_yscale = image_xscale;
*/