///usar dentro de landing
rebote = 80;
px=lengthdir_x(rebote,point_direction(other.x,other.y,x,y))
py=lengthdir_y(rebote,point_direction(other.x,other.y,x,y));
physics_apply_impulse(other.x,other.y,px,py);
scr_red_hit();
instance_create(x,y,obj_shake);
hp -= 1;
