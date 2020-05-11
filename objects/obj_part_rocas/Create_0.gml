/// @description Descripción
//La variable "planet" hacia donde se aplica la gravedad es pasada por la roca padre al morir 
//para no tener que calcularla en todas las rocas.

image_xscale = .6;
image_yscale = .6;
planet=noone;

#region particulas destruccion polvo
//Particle System
ps_dust_destroy = part_system_create();
part_system_depth(ps_dust_destroy,layer_get_depth(layer));

//Particle
pt_dust_destroy = part_type_create();
part_type_shape(pt_dust_destroy,pt_shape_disk);
part_type_size(pt_dust_destroy,.075,1,+0.01,0);
part_type_alpha3(pt_dust_destroy,1,.3,0);
part_type_colour1(pt_dust_destroy,c_white);
part_type_life(pt_dust_destroy,room_speed*.8,room_speed*2);
part_type_speed(pt_dust_destroy,1.5,2,-.08,0);
part_type_direction(pt_dust_destroy,0,360,0,0);
#endregion