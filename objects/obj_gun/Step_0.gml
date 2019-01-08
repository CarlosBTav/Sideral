//if (obj_player.image_yscale < 0) ori = 10; else ori = -10;
dir = obj_player.image_angle + 90 + ori;

x = obj_player.x + lengthdir_x(30,dir);
y = obj_player.y + lengthdir_y(30,dir);

image_angle = obj_player.image_angle;
image_xscale = obj_player.image_xscale;

