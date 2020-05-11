/// @description 
speed -=friction;

x += hspeed;
y += vspeed;


part_particles_create(obj_explosion.ps_explosion_piece,x+random_range(-4,4),y+random_range(-4,4),obj_explosion.pt_explosion_piece,3)

//destruir
if(speed<=0){
	instance_destroy();	
}