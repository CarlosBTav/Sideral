/// @description usar dentro de landing
var rebote = 250;
var px,py;

px=lengthdir_x(rebote,point_direction(other.x,other.y,x,y))
py=lengthdir_y(rebote,point_direction(other.x,other.y,x,y));

physics_apply_impulse(other.x,other.y,px,py);

scr_hit(0.8);