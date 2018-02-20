///scr_humo
if (humo = 1){        //Humo = 1 al acercarse al planeta.Lo define el planeta
dist_humo = argument0 //La distancia del origen del humo a la nave
part_emitter_region(partPower_sys,partPower_emit,x+lengthdir_x(dist_humo,image_angle-180+random_range(+25,-25)),x+lengthdir_x(dist_humo,image_angle-180+random_range(+25,-25)),y+lengthdir_y(dist_humo,image_angle-180+random_range(+25,-25)),y+lengthdir_y(dist_humo,image_angle-180+random_range(+25,-25)),ps_shape_ellipse,ps_distr_gaussian);
if (s=1){
    part_emitter_stream(partPower_sys,partPower_emit,partPower,1);
    s = 0;
    alarm [1] = 7.5;
    }
}

if (humo = 0)part_emitter_stream(partPower_sys,partPower_emit,partPower,0);  //Para detener las particulas (Hay una copia de esta linea en el evento de morir para que no se quede el sistema de particulas emitiendo.