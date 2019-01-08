/// @description Colorear de rojo meteoritos
//Dibujamos el spirte normal y luego el sprite en rojo por encima en modo aditivo.
//El nivel de rojo depende de la distancia al planeta y de la velocidad del cometa

draw_self()

if (instance_exists(obj_planeta) and physic = true){ //physic asegura que no se aplicará este efecto hasta que la roca se haya hecho una fixture para volverse un obj fisico
planeta = instance_nearest(x,y,obj_planeta);
dist_planeta = distance_to_object(planeta); 
dist_comienzo_rojo = 300 * planeta.image_xscale;
velocidad_max_rojo = 25;

if (dist_planeta < dist_comienzo_rojo){
    if (phy_speed >velocidad_max_rojo) velocidad = 1;
    else velocidad = phy_speed/velocidad_max_rojo;
    rojo = ( 1 - (dist_planeta/dist_comienzo_rojo) ) * velocidad;
    color =  make_colour_rgb(rojo*255,0,0);
    draw_set_blend_mode(bm_add);  
    draw_sprite_ext(sprite_index,image_index,x,y,image_xscale,image_yscale,image_angle,color,1)    
    draw_set_blend_mode(bm_normal);
}
}


