/// @description Escudo planetario enemigo
if (instance_exists(obj_nave) and escudo = true){
    if (point_distance(obj_nave.x,obj_nave.y,x,y)>700 * image_xscale + 2000 and point_distance(obj_nave.x,obj_nave.y,x,y)<700 * image_xscale + 2500){
        var dir = point_direction(obj_nave.x,obj_nave.y,x,y);
        var xf = lengthdir_x(50,dir)
        var yf = lengthdir_y(50,dir)
        with(obj_nave)physics_apply_impulse(x,y,xf,yf);
    }
}

///spawnear naves
if (can_spawn =true and naves < navesmax and hangar > 0) {
 ang = random (360);
 var npc_type=choose(obj_npc_peon,obj_npc_tele);
 npc = instance_create(x+lengthdir_x (planet_attached.offsetDist,ang),y+ lengthdir_y (planet_attached.offsetDist,ang),npc_type);
 npc.planeta_padre = planet_attached;
 npc.spawn_padre = id;
 alarm[2] = room_speed * tiempoRespawn;
 can_spawn = false;
 naves ++;
 hangar --;
}

///diplomacia
#region planeta Derrotado!
if (naves = 0 and hangar = 0 and diplomacia != diplomacias.alianza){
	atacando = false;
	diplomacia = diplomacias.alianza; //Cambiar en futuro por propietario.(Cambiar tipo de planeta?)
	destacar(x,y,false)
	audio_play_sound(snd_mejora,1,false);
	planeta_attached = instance_nearest(x, y, obj_planeta);
	with(planeta_attached){
		col = make_colour_rgb(220,220,250);
		image_blend = col;
	}
	///Apartar a la nave del planeta
	if(collision_circle(x,y,planeta_attached.radioDist +100,obj_nave,false,true)){
		var dir_apartar_nave = point_direction(planeta_attached.x,planeta_attached.y,obj_nave.phy_position_x,obj_nave.phy_position_y)
		obj_nave.phy_position_x = x+lengthdir_x(planeta_attached.radioDist +700,dir_apartar_nave)
		obj_nave.phy_position_y = y+lengthdir_y(planeta_attached.radioDist +700,dir_apartar_nave)
		obj_nave.phy_rotation = dir_apartar_nave;
	}
}
#endregion

if (atacando = true){
    diplomacia = diplomacias.guerra
    contando = false;
    escudo = true;
}
else escudo = false;

if (diplomacia = diplomacias.guerra and atacando = false and contando = false ){
    contando = true;
    alarm[1] = room_speed * tiempo_paz;
}
