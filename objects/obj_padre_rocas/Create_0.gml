/// @description 

rojez_uniform=shader_get_uniform(sh_rojo,"rojez");
chispas_timer=0;
rojo = 0;

#region particulas
//Particle System (Las particulas que se sueltan al romper la roca)
ps_roca_rotura = part_system_create();
part_system_depth(ps_roca_rotura,layer_get_depth(layer));

//Particle
pt_roca_rotura = part_type_create();
//part_type_sprite(partPower,spr_humo,false,false,false);
part_type_sprite(pt_roca_rotura,spr_rocas,0,0,1);
part_type_scale(pt_roca_rotura,.6,.6);
part_type_size(pt_roca_rotura,.5,1.2,-0.025,0);
part_type_speed(pt_roca_rotura,4,6,0,0);
part_type_orientation(pt_roca_rotura,0,0,10,0,0);
part_type_life(pt_roca_rotura,room_speed,room_speed*2);
part_type_direction(pt_roca_rotura,0,359,0,1);

//Particle Emitter
pe_roca_rotura = part_emitter_create(ps_roca_rotura);
#endregion