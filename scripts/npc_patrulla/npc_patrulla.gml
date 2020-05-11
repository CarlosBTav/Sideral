//Cambio de estado

//Si no está ni cerca ni lejos del planeta padre ni cerca de ningún otro:
if (t = room_speed*2){   //cada dos segundos vuelve a elegir el modo de giro aleatorio
    giro = choose (1,0,-1);
    t=0;
}
else t++;

dir += giro;

//mover
direction = dir;

//Añadir que esto solo pase si son agresivos de naturaleza.De momento no hay npcs neutros.
if (instance_exists(obj_nave) and point_distance(x,y,obj_nave.x,obj_nave.y) < distanciaAlerta) estado = states.ataque;