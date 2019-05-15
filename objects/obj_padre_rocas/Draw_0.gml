/// @description Colorear de rojo meteoritos
//Dibujamos el spirte normal y luego el sprite en rojo por encima en modo aditivo.
//El nivel de rojo depende de la distancia al planeta y de la velocidad del cometa

draw_self()

if (instance_exists(obj_planeta) or instance_exists(obj_sol)) and (physic = true){ //physic asegura que no se aplicará este efecto hasta que la roca se haya hecho una fixture para volverse un obj fisico
	var dist_planeta = 0;
	var planeta = 0;

	if(instance_exists(obj_planeta)){
		planeta = instance_nearest(x,y,obj_planeta);
		dist_planeta = distance_to_point(planeta.x,planeta.y);
	}
	if(instance_exists(obj_sol)){
		var sol =  instance_nearest(x,y,obj_sol);
		var dist_sol = distance_to_point(sol.x,sol.y);
		if ( (planeta = 0) or (sol.dist_atmosfera-dist_sol) > (planeta.dist_atmosfera-dist_planeta)){ //*1
			dist_planeta = dist_sol;
			planeta = sol;
		}
	}

	dist_comienzo_rojo = planeta.dist_atmosfera; //funciona porque tanto en los planetas como en el sol tenemos esa variable que se llama igual
	velocidad_max_rojo = 35;

	if (dist_planeta < dist_comienzo_rojo){
	    if (phy_speed >velocidad_max_rojo) velocidad = 1;
	    else velocidad = phy_speed/velocidad_max_rojo;

		var rojo = (dist_comienzo_rojo-dist_planeta)/400;
		rojo = clamp(rojo,0,1);
		rojo *= velocidad; //la velocidad determina el nivel de rojo tanto como la distancia
	    var color =  make_colour_rgb(rojo*255,0,0);
	
		//dibujar
	    draw_set_blend_mode(bm_add);  
	    draw_sprite_ext(sprite_index,image_index,x,y,image_xscale,image_yscale,image_angle,color,1)    
	    draw_set_blend_mode(bm_normal);
	}
}

//Notas:
/*
1-Si planeta es 0 es porque no hay planeta.Es importante primero comprobar si hay planeta(Es decir, si planeta es distinto de 0) porque sino nos dará error al intentar acceder a la variable planeta que será "0" cuando deberia ser el id de un planeta.
*/