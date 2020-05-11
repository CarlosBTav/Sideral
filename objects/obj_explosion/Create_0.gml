/// Declaración sistemas
//Este objeto se llama desde explosion(x,y,..)
//Solo existe una instancia de este objeto.Las explociones se administran desde obj_control_explosion

#region Explosion central
//crear sistema particulas
ps_explosion_center = part_system_create()
part_system_depth(ps_explosion_center,layer_get_depth(layer));

//crear particula
pt_explosion_center = part_type_create()
part_type_sprite(pt_explosion_center,spr_explosion_center,1,1,0);
part_type_alpha2(pt_explosion_center,.75,0);
part_type_blend(pt_explosion_center,bm_add)
part_type_size(pt_explosion_center,1,1.3,-0.07,0)
part_type_life(pt_explosion_center,15,15)
part_type_orientation(pt_explosion_center,0,360,0,0,0)
#endregion

#region Explosion central_simple
//crear sistema particulas
ps_explosion_center_simple = part_system_create()
part_system_depth(ps_explosion_center_simple,layer_get_depth(layer));

//crear particula
pt_explosion_center_simple = part_type_create()
part_type_sprite(pt_explosion_center_simple,spr_explosion_particle1,1,1,0);
part_type_alpha2(pt_explosion_center_simple,.75,0);
part_type_blend(pt_explosion_center_simple,bm_add)
part_type_size(pt_explosion_center_simple,1.5,1.7,-0.045,0)
part_type_life(pt_explosion_center_simple,18,18)
part_type_orientation(pt_explosion_center_simple,0,360,0,0,0)
#endregion

#region Pieza de explosion
//crear sistema particulas
ps_explosion_piece = part_system_create()
part_system_depth(ps_explosion_piece,layer_get_depth(layer));

//crear particula
pt_explosion_piece = part_type_create()
part_type_sprite(pt_explosion_piece,spr_explosion_center,1,1,0);
part_type_color3(pt_explosion_piece,$69C4F9,c_orange,c_red)
part_type_alpha3(pt_explosion_piece,.75,0.5,0);
part_type_blend(pt_explosion_piece,bm_add)
part_type_size(pt_explosion_piece,0.09,0.18,-0.01,0)
part_type_life(pt_explosion_piece,20,27)
part_type_orientation(pt_explosion_piece,0,360,0,0,0)
part_type_speed(pt_explosion_piece,1,2,-0.1,0)
part_type_direction(pt_explosion_piece,0,360,0,0)
#endregion

