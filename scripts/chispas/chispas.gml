/// @description _explosion(x,y,size?)
/// @arg x
/// @arg y
/// @arg amount?
/// @arg range

if(argument_count>2 and argument[2]!=0)var amount = argument[2];
else var amount = 1;
if(argument_count>3)var range = argument[3];
else var range = 16;

if(!instance_exists(obj_explosion)){
	instance_create_layer(0,0,"explosiones",obj_explosion);
}

with(obj_explosion){
	part_particles_create(obj_explosion.ps_explosion_piece,argument[0]+random_range(-range,range),argument[1]+random_range(-range,range),obj_explosion.pt_explosion_piece,1)
}
