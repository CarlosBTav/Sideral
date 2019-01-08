/// @description usar dentro de landing
var rebote = 80;
var px,py;

px=lengthdir_x(rebote,point_direction(other.x,other.y,x,y))
py=lengthdir_y(rebote,point_direction(other.x,other.y,x,y));
physics_apply_impulse(other.x,other.y,px,py);
flash=5;
audio_play_sound (snd_hit,2,0);
screenshake(20,0.2);
global.hp -= 0.8;
