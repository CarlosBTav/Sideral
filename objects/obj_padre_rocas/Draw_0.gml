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

	var dist_comienzo_rojo = planeta.dist_atmosfera; //funciona porque tanto en los planetas como en el sol tenemos esa variable que se llama igual
	var velocidad_max_rojo = 40;

	if (dist_planeta < dist_comienzo_rojo){
	    var velocidad = phy_speed/velocidad_max_rojo;
		velocidad = clamp(velocidad,0,1);

		rojo_to = (dist_comienzo_rojo-dist_planeta)/(dist_comienzo_rojo-planeta.radioDist*1.2);//Multiplicamos por 1.2 porque el máximo de rojo lo puede alcanzar antes de llegar al planeta
		rojo_to = clamp(rojo_to,0,1);
		rojo_to *= velocidad; //la velocidad determina el nivel de rojo tanto como la distancia	
	}
	else rojo_to = 0;
	
	rojo = lerp(rojo,rojo_to,0.1);//Para que no de saltos bruscos el rojo
	
	//dibujar
	shader_set(sh_rojo);
	shader_set_uniform_f(rojez_uniform,rojo);
	draw_self();
	shader_reset();
		
	//Shake(Cuando están rojas tiemblan)
	phy_position_x+=random_range(-7,7)*rojo;
	phy_position_y+=random_range(-7,7)*rojo;
		
	//Chispas cuando están rojas
	chispas_timer++;
	if(rojo>.25 and chispas_timer>=room_speed*(.34-rojo/3)){
		var amount = 4*sprite_width/100
		chispas(phy_position_x,phy_position_y,amount,sprite_width/2.5)
		chispas_timer=0;
	}
}


//Notas:
/*
1-Si planeta es 0 es porque no hay planeta.Es importante primero comprobar si hay planeta(Es decir, si planeta es distinto de 0) porque sino nos dará error al intentar acceder a la variable planeta que será "0" cuando deberia ser el id de un planeta.
*/