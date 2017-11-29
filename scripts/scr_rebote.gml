///usar dentro de landing
px=lengthdir_x(rebote,point_direction(other.x,other.y,x,y))
py=lengthdir_y(rebote,point_direction(other.x,other.y,x,y));
physics_apply_impulse(other.x,other.y,px,py);
scr_red_hit();
audio_play_sound (snd_hit,2,0);
instance_create(x,y,obj_shake);
hp -= 1;
