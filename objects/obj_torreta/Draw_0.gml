/// @description Dibujar cañón
var dir = point_direction(attached.x,attached.y,x,y);

if (instance_exists(obj_nave)){
    var target_dir = point_direction(x,y,obj_nave.x,obj_nave.y);
    rot += angle_difference(target_dir,image_angle+90+rot)/15;
}

rot = clamp(rot,-90,90);

draw_sprite_ext(spr_canion,0,x,y,3,1.2,image_angle+90+rot,c_white,1);
draw_self();

