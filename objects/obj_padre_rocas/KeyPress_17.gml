/// @description 
var range=50;
if(!instance_exists(obj_explosion))instance_create_layer(0,0,"explosiones",obj_explosion);
part_particles_create(obj_explosion.ps_explosion_piece,mouse_x+random_range(-range,range),mouse_y+random_range(-range,range),obj_explosion.pt_explosion_piece,1)