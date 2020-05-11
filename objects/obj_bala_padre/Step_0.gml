/// @description colisiones y update

life_time--;

//Actualizar movimiento
x += hspeed;
y += vspeed;

#region colisiones
//Contra NPC
if(instance_exists(obj_npc_padre)){
	colliding = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom,obj_npc_padre,true,true);
	if (colliding != noone){
		//event_perform_object(colliding,ev_collision,obj_bala2); //-> No funciona
		with(colliding){
			event_perform(ev_collision,obj_bala2);
			//Restar vida
			hp -= other.damage_bala/other.image_xscale;
			//Empujar
			hspeed += other.hspeed/3;
			vspeed += other.vspeed/3;
		}
		instance_destroy();
	}
}

//Contra planeta
if(instance_exists(obj_planeta)){
	nearest_planet = instance_nearest(x,y,obj_planeta);
	if(!nearest_planet.in_bg){ //No chocar contra planetas en el fondo
		nearest_dist = distance_to_point(nearest_planet.x,nearest_planet.y);
		if (nearest_dist < nearest_planet.radioDist){
			instance_destroy();
		}
	}
}

//W-Moon
if(instance_exists(obj_luna)){
	nearest_moon = instance_nearest(x,y,obj_luna);
	nearest_dist = distance_to_point(nearest_moon.x,nearest_moon.y);
	if (nearest_dist < nearest_moon.sprite_width/2){
		instance_destroy();
		nearest_moon.orbitando = false; //saca a la luna de su orbita automática.Tl vez esto deberia meterse dentro del codigo de la luna
		//Aplicar impulso a la luna(IMPLEMENTAR)
	}
}

//W-Rocas
if(instance_exists(obj_padre_rocas)){
	roca = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, obj_padre_rocas, false, true);
	if (roca != noone){
		instance_destroy();
		with (roca){
			hp --;
			event_user(0);
		}
	}
}

//W-misil
if(instance_exists(obj_padre_rocas)){
	var colliding = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, obj_misil, false, true);
	if (colliding != noone){
		instance_destroy();
		with(colliding)instance_destroy();
		instance_create_layer(x,y,"explosions",obj_bullet_hit);
	}
}
#endregion
