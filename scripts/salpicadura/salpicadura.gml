/// @desc crea salpicaduras de un líquido
/// @arg obj

if(!instance_exists(obj_salpicadura))instance_create(0,0,obj_salpicadura);

debug("Salpicadura")
with(obj_salpicadura){
	var obj = argument[0];
	var spd = obj.phy_speed;
	if(obj=obj_padre_rocas)spd*=10;
	var planeta = instance_nearest(obj.x,obj.y,obj_planeta)
	
	if(planeta.planeta_liquido and spd>8){
		var angle= point_direction(planeta.x,planeta.y,obj.x,obj.y)
		var xx= planeta.x+lengthdir_x(planeta.radio_water,angle);
		var yy= planeta.y+lengthdir_y(planeta.radio_water,angle);
		var g = point_direction(obj.x,obj.y,planeta.x,planeta.y)
		debug("x:"+string(xx)+" y:"+string(yy))

		//espuma
		part_type_speed(pt_espuma_agua,.9,1,0,0)
		part_type_direction(pt_espuma_agua,angle+90,angle+90,0,0)
		part_particles_create(ps_espuma_agua,xx+lengthdir_x(random(25),angle+choose(-90,90)),yy+lengthdir_y(random(25),angle+choose(-90,90)),pt_espuma_agua,10*spd/4)

		//salpicaduras
		part_type_color1(pt_splash_agua,planeta.col2);
		
		part_type_direction(pt_splash_agua,angle-60,angle+60,0,0)
		part_type_gravity(pt_splash_agua,1.75,g)
		part_type_speed(pt_splash_agua,spd/2,spd,-1,0)
		part_particles_create(ps_splash_agua,xx+random_range(-4,4),yy+random_range(-4,4),pt_splash_agua,5)
	}
}