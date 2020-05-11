/// @description gravedad
//No usamos el script de gravedad porque este es solo para objetos sin physics.
//Además no hacemos tantas comprobaciones pues las rocas estas solo duraran un momento.


//Empequeñecer
image_xscale -= 0.01;
image_yscale = image_xscale;

image_alpha -= 0.015;

#region gravedad
	if(planet!=noone){
	var g = 1.5;
	gdir = point_direction(x,y, planet.x, planet.y); 

	hspeed += lengthdir_x(g,gdir); 
	vspeed += lengthdir_y(g,gdir);
	if (point_distance(x,y,planet.x,planet.y)<planet.radioDist+5){
		//Particulas polvo pequeñas
		part_particles_create(ps_dust_destroy,x+random_range(-2,2), y+random_range(-2,2),pt_dust_destroy, 1);
		instance_destroy();
	}
}
#endregion 

//Update movement
x += hspeed;
y += vspeed;

if (image_xscale <= 0 or image_alpha <=0)instance_destroy();