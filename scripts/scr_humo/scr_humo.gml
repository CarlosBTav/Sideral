/// @description scr_humo(dist_humo)
/// @param dist_humo
if (humo = true){        //Humo = 1 al acercarse al planeta.Lo define el planeta
    dist_humo = argument[0] //La distancia del origen del humo a la nave
    part_emitter_region(partPower_sys,partPower_emit,x+lengthdir_x(dist_humo,image_angle-180+random_range(+25,-25)),x+lengthdir_x(dist_humo,image_angle-180+random_range(+25,-25)),y+lengthdir_y(dist_humo,image_angle-180+random_range(+25,-25)),y+lengthdir_y(dist_humo,image_angle-180+random_range(+25,-25)),ps_shape_ellipse,ps_distr_gaussian);
    if (s=1){
        part_emitter_stream(partPower_sys,partPower_emit,partPower,1);
        s = 0;
        alarm [1] = 7.5;
    }
}
else part_emitter_stream(partPower_sys,partPower_emit,partPower,0);  //Para detener las particulas
