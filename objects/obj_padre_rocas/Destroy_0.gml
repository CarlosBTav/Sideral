/// @description particles rotura
//part_emitter_region(ps_roca_rotura,pe_roca_rotura,bbox_left, bbox_right,bbox_top, bbox_bottom,ps_shape_ellipse, ps_distr_gaussian);

//Salpicar al morir en agua
if(phy_active){ //A veces no da tiempo a que sean phy
	x=phy_position_x;
	y=phy_position_y;
	if(over_water(x,y,instance_nearest(x,y,obj_planeta)))salpicadura(id);
}
else if(over_water(x,y,instance_nearest(x,y,obj_planeta)))salpicadura(id);

#region desintegracion
//Crear efecto desintegración(Más grande para rocas grandes)
if(object_get_name(object_index) = "obj_roca_grande"){
	repeat(irandom(3))instance_create(x,y,obj_roca); //Crear rocas más chicas
	part_emitter_burst(ps_roca_rotura,pe_roca_rotura,pt_roca_rotura,2.2*(image_xscale*6));
	with(instance_create_layer(x,y,layer,obj_fx_desintegrar)){
		radio = 65*image_xscale;
		col = make_color_rgb(51,22,50);
	}
}
else{
	with(instance_create_layer(x,y,layer,obj_fx_desintegrar)){
		radio = 40*image_xscale;
		col = make_color_rgb(50,32,67);
	}
}


//Si muere chocando contra un planeta o sol:
var sun = instance_nearest(x,y,obj_sol);
if (instance_exists(obj_sol) and point_distance(x,y,sun.x,sun.y)<=sun.radioDist*1.2)explosion(3);
else if (instance_exists(obj_planeta)){ //And if ha explotado contra el planeta o muy cerca de él.
	var planet_ = instance_nearest(x,y,obj_planeta);
	if(point_distance(x,y,planet_.x,planet_.y)<planet_.radioDist*2.2)var gravedad=true
	else gravedad = false; //Solo aplicamos gravedad si se encuentra cerca de un planeta
	
	//Comprobar si se trata de roca grande o chica para soltar más o menos rocas.
	if(object_get_name(object_index) = "obj_roca_grande")var roca_grande = true;
	else var roca_grande = false;
	
	repeat(4+2*roca_grande){
		with(instance_create_layer(x,y,layer,obj_part_rocas)){
			if(gravedad){
				planet = planet_;
				speed = random(25);
				direction = point_direction(planet.x,planet.y,x,y)+(random(90)*choose(-1,1));
			}
			else {
				speed = random(15);
				direction=random(360);	
			}
		}
	}
}
#endregion