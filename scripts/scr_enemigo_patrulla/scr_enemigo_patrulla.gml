//Cambio de estado
if (!instance_exists(obj_nave))estado = states.ataque;
//else if (point_distance(x,y,obj_nave.x,obj_nave.y) < distanciaAlerta)estado = states.ataque;

//crear dirección inicial
if (dir = 0){
dir = random (360);
}

else{                                                                                     //Si no está ni cerca ni lejos del planeta padre ni cerca de ningún otro:
    if (t = room_speed*2){   //cada dos segundos vuelve a elegir el modo de giro aleatorio
        giro = choose (1,0,-1);
        t=0;
    }
    else t++;
    attached = planeta_padre; 
}


dir += giro;
//phy_rotation += giro;

//mover
phy_speed_x = lengthdir_x (vel,dir);
phy_speed_y = lengthdir_y (vel,dir);
