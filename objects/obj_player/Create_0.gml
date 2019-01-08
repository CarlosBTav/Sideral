image_xscale = 0.5;
image_yscale = 0.5;

image_speed = 1;
tilt = 0;
attached = instance_nearest(x,y,obj_planeta);
offsetDist = 660 * attached.image_xscale; //(Ya indicado en la generacion de los planetas)
nearest = 0;

angle = -attached.image_angle;
angle_inicio =  point_direction(attached.x,attached.y,x,y)

instance_create(x,y,obj_gun);