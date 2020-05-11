/// @description _explosion(x,y,size?)
/// @arg x
/// @arg y
/// @arg size?

if(argument_count>2)var size = argument[2];
else var size = 1;

with(obj_explosion){
	if(size>5){
		repeat(9){
			instance_create_depth(argument[0]+random_range(-16,16),argument[1]+random_range(-16,16),depth-1,obj_explosion_piece)	
		}
	}
	part_particles_create(ps_explosion_center,argument[0],argument[1],pt_explosion_center,2)
	part_particles_create(ps_explosion_center_simple,argument[0],argument[1],pt_explosion_center_simple,2)
}
