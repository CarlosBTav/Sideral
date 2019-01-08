/// @description Acercar a la nave y pickup
if (instance_exists(obj_nave)){
    if (distance_to_object(obj_nave)<5000){
    dir = point_direction(x,y, obj_nave.x, obj_nave.y); 
    x += lengthdir_x(spd,dir); 
    y += lengthdir_y(spd,dir); 
    if(spd<200)spd ++;
    }
    if (collision_circle(x,y,obj_nave.sprite_width/2,obj_nave, false,true)){
        ///coger piedra
        scr_itemPickUp(0);
        obj_nave.alpha_pickup = 1;
        obj_nave.pickup_number += 1;
        instance_destroy();
        }
}

else {
    x += (xprevious - x)/2
    y += (yprevious - y)/2;
}

///impulso inicial
 x+= hspeed;
 y+= vspeed;
 
 //Ir disminuyendo la velocidad del impulso inicial
 hspeed *= 0.9;
 vspeed *= 0.9;
 

