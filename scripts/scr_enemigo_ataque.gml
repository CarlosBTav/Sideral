vel = 7;
dir = point_direction (x,y,obj_nave.x,obj_nave.y);
xx = lengthdir_x (vel,dir);
yy = lengthdir_y (vel,dir);
phy_speed_x = xx
phy_speed_y = yy
  
    //Disparo
    if (coldown = true){
        coldown = false;
        alarm[0] = room_speed * 0.5;   
        audio_play_sound (sn_disparo,2,0);   
        bala = instance_create (x+xx*20,y+yy*20,obj_bala_enemiga);  //La x e Y tienen que coincidir con el pico de la nave de manera que cuando la lance la bala no se de a si mismo
        bala.dir = dir;
        with (bala){
                physics_apply_impulse(x,y,lengthdir_x (4,dir),lengthdir_y (4,dir));                               
        }          
    }

//Cambio de estado
if (point_distance(x,y,obj_nave.x,obj_nave.y) > distanciaAlerta){
    estado = states.patrulla;
    vel = 5;
    }