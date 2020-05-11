/// @description

life_time --;

//Actualizar movimiento
x += hspeed;
y += vspeed;

//disminuir tamaño
if(decay_spd!=0){
	image_xscale -= 1/(60*decay_spd);
	image_yscale = image_xscale;
}

#region colisiones
//W-planeta
if(instance_exists(obj_planeta)){
	nearest_planet = instance_nearest(x,y,obj_planeta);
	if(!nearest_planet.in_bg){ //No chocar contra planetas en el fondo
		nearest_dist = distance_to_point(nearest_planet.x,nearest_planet.y);
		if (nearest_dist < nearest_planet.radioDist){
			instance_destroy();
			instance_create_layer(x,y,"explosions",obj_bullet_hit);
		}
	}
}
//*Las colisiones con la nave se checkean desde ella pues es mucho menos costoso pues solo hay una.
#endregion

