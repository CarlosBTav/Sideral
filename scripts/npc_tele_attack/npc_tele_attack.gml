/// @description npc_tele_attack
  
if (instance_exists(obj_nave)){
	npc_goto_player();
	
	#region Disparar
	if (cooldown = true){
	    cooldown = false
		alarm[0] = cooldown_time * room_speed;   
		audio_sound_pitch(sn_disparo,random_range(0.75,.80));
	    audio_play_sound (sn_disparo,2,0);
	
	    //pocision balas:
	        //frente a la nave
	        var xx = x+lengthdir_x(sprite_width/2,image_angle);
	        var yy = y+lengthdir_y(sprite_width/2,image_angle);

		with(instance_create_layer(xx,yy,"bullets",obj_misil)){
			speed = other.bullet_spd;// + other.phy_speed;
			direction = other.image_angle;
		
			image_angle = direction; //Establecemos la dirección de la bala sin que influya la velocidad de la nave que le añadamos luego
		
			//Agregar velocidad de la nave
			vspeed += other.vspeed;
			hspeed += other.hspeed;			
		}	
	}
    #endregion 
	
	//Cambio de estado
    if (point_distance(x,y,obj_nave.x,obj_nave.y) > distanciaAlerta) estado = states.patrulla;
	//Avisar al planeta de que está en guerra contigo
	else if(spawn_padre != noone)spawn_padre.atacando = true; 
}
else estado = states.patrulla;