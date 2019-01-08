/// @description movimiento misil
if (instance_exists(obj_nave)){
var dir = point_direction(x,y,obj_nave.x,obj_nave.y);

speed = max (0,50)

hspeed += lengthdir_x (5,dir);
vspeed += lengthdir_y (5,dir);
}

x += hspeed;
y += vspeed;

image_angle = direction-90;

///colision
if (point_distance(x,y,obj_nave.x,obj_nave.y)<60)event_perform(ev_collision,obj_nave)

