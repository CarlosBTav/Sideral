/// @description 

#region splash
//crear sistema particulas
ps_espuma_agua = part_system_create()
part_system_depth(ps_espuma_agua,layer_get_depth(layer_get_id("planetas"))-2);

//crear particula
pt_espuma_agua = part_type_create()
part_type_shape(pt_espuma_agua,pt_shape_explosion);
part_type_color3(pt_espuma_agua,c_white,c_white,c_white)
part_type_alpha3(pt_espuma_agua,.1,0.07,0);
part_type_blend(pt_espuma_agua,bm_normal)
part_type_size(pt_espuma_agua,.15,.2,-0.01,0)
part_type_life(pt_espuma_agua,30,47)
part_type_orientation(pt_espuma_agua,0,360,0,0,0)
part_type_speed(pt_espuma_agua,0,0,0,0)
part_type_direction(pt_espuma_agua,0,360,0,0)
#endregion

#region gotas
//crear sistema particulas
ps_splash_agua = part_system_create()
part_system_depth(ps_splash_agua,layer_get_depth(layer_get_id("bg_planetas"))-1);

//crear particula
pt_splash_agua = part_type_create()
part_type_shape(pt_splash_agua,pt_shape_sphere);
part_type_color1(pt_splash_agua,c_white)
part_type_alpha1(pt_splash_agua,1);
part_type_blend(pt_splash_agua,bm_normal)
part_type_size(pt_splash_agua,.2,.4,-0.01,0)
part_type_life(pt_splash_agua,20,27)
part_type_orientation(pt_splash_agua,0,360,0,0,0)
part_type_speed(pt_splash_agua,15,25,-1,0)
part_type_direction(pt_splash_agua,0,360,0,0)
#endregion