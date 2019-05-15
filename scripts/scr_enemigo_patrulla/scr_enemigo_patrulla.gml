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
