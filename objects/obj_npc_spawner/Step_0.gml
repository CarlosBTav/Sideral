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
 npc = instance_create(x+lengthdir_x (attached.offsetDist,ang),y+ lengthdir_y (attached.offsetDist,ang),obj_npc_enemigo);
 npc.attached = attached;
 npc.spawn_padre = id;
 alarm[2] = room_speed * tiempoRespawn;
 can_spawn = false;
 naves ++;
 hangar --;
}

///diplomacia

if (naves = 0 and hangar = 0)atacando = false;

if (atacando = true){
    diplomacia = "guerra"
    contando = false;
    escudo = true;
}
else escudo = false;

if (diplomacia = "guerra" and atacando = false and contando = false ){
    contando = true;
    alarm[1] = room_speed * tiempo_paz;
}

