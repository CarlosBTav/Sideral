/// @description update speed

//movimiento misil
if (instance_exists(obj_nave)){
var dir = point_direction(x,y,obj_nave.x,obj_nave.y);

speed = max (0,15)

hspeed += lengthdir_x (5,dir);
vspeed += lengthdir_y (5,dir);
}

image_angle = direction-90;

event_inherited();