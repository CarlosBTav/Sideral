/// @description Posición y movimiento
var dist = offsetDist;

if(attached.tipo_planeta ="liquido" or attached.tipo_planeta ="lava"){
   dist += 50;
}

x = attached.x + lengthdir_x (dist,attached.image_angle + angle + angle_inicio);
y = attached.y + lengthdir_y (dist,attached.image_angle + angle + angle_inicio);


///Cámara
angle_pos = point_direction (x,y,attached.x,attached.y);
obj_glados.v_angle = -angle_pos - 90;

///Sprite       
image_angle = angle_pos + 90 + tilt;

if (keyboard_check(ord("A"))){
    sprite_index = spr_player_fly;
    //if (tilt < 20) tilt +=2;
}
else if (keyboard_check(ord("D"))){
    sprite_index = spr_player_fly;
    //if (tilt > -20) tilt -=2;
}
else {
    sprite_index = spr_player;
    //if (tilt > 0) tilt --;
    //else if (tilt < 0) tilt ++;
}



