/// @description Variables
image_speed = .5;

image_xscale =3;
image_yscale =3;

attached = instance_nearest(x, y, obj_planeta);
angulo = point_direction (attached.x,attached.y,x,y) - attached.image_angle + 20;  //El +20 es para q la bandera aparezca un poco a nuestro lado,y no justo encima nuestra

offsetDist = 660;

