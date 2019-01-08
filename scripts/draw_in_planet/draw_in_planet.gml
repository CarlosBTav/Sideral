/// @description draw_in_planet(sprite,sub_img,pos_angular,scale,col(opt,dist(opt)
/// @param sprite
/// @param sub_img
/// @param pos_angular
/// @param scale
/// @param col(opt
/// @param dist(opt
pos_a = argument[2];
scl = argument[3];

if (argument_count > 4) color = argument[4];
else color = attached.col;
if (argument_count > 5) dist = argument[5];
else dist = attached.offsetDist;

xx = x + lengthdir_x(dist,pos_a+attached.image_angle);
yy = y + lengthdir_y(dist,pos_a+attached.image_angle);
angle = point_direction (x,y,xx,yy);

esc_x = attached.image_xscale*scl;
esc_y = attached.image_yscale*scl;
 
//Dibujar minerales
draw_sprite_ext(argument[0],argument[1],xx,yy,esc_x,esc_y,angle+attached.angulo,color,1);

/* Nota: Tener cuidado con crear funciones que se llamen igual y sean unas arrays y otras normal
por eso he cambiado los nombres como "scale" a "scl" para que no se llame igual que las variables que son listas
