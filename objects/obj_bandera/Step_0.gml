/// @description pocisionar bandera

x = attached.x + lengthdir_x(offsetDist*attached.image_xscale,angulo + attached.image_angle);
y = attached.y + lengthdir_y(offsetDist*attached.image_xscale,angulo + attached.image_angle);
image_angle = attached.image_angle + angulo - 90;

///Cambiar a la animación normal de bandera
if (image_index > 15){
    sprite_index = spr_colonizacion;
    image_speed = 0.1;
}

