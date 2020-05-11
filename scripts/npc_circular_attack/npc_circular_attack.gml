///npc_circular_attack()

if (instance_exists(obj_nave)){
	npc_mov_wave();
	
	#region Disparar
	if (cooldown = true){
	    cooldown = false
		alarm[0] = cooldown_time * room_speed;   
		audio_sound_pitch(sn_disparo,random_range(0.4,0.5));
	    audio_play_sound (sn_disparo,2,0);
		
		repeat(5){
			with(instance_create_layer(x,y,"bullets",obj_bala_enemiga)){
				alarm[0] = other.bullet_life_time * room_speed;
				speed = other.bullet_spd;
				decay_spd = other.bullet_decay_spd;
				direction = random(360);
		
				image_angle = direction; //Establecemos la dirección de la bala sin que influya la velocidad de la nave que le añadamos luego
		
				//Agregar velocidad de la nave
				vspeed += other.vspeed;
				hspeed += other.hspeed;
			}
		}
	}
    #endregion 

    //Cambio de estado
    if (point_distance(x,y,obj_nave.x,obj_nave.y) > distanciaAlerta) estado = states.patrulla;
	//Avisar al planeta de que está en guerra contigo
	else if(spawn_padre != noone)spawn_padre.atacando = true; 

}
else estado = states.patrulla;