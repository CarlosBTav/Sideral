/// @description Randomize y alarma 0 para destruirse
//Crear los planetas del mapa

alarm[0] = 2; //Eliminar objeto porque ya no es necesario
var yy,xx;
randomize();

enum planetas{
	lava,
	acuatico,
	seco,
	desierto,
	enemigo,
	normal,
	length //Se consulta esta variable para saber la longitud del enum
}

///generación planetas/mapa
if (room == rm_menu){
	for (yy = room_height;yy > 0;yy -= random_range(400,500)){
	        xx = random_range (0,room_width)
			if(!layer_exists(layer_get_id("planetas")))layer_create(100,"planetas");
			planeta = instance_create_layer(xx,yy,"planetas",obj_planeta);
	        with (planeta){
	            image_xscale = random_range(0.4,0.4);
	            image_yscale = image_xscale;
	            //Actualizamos las variables
				offsetDist = 630 * image_xscale;  //radio para poner cosas (Un poco dentro del planeta)
	            radioDist = 660 * image_xscale; // Para crear la fixture 
				dist_atmosfera = 1200*image_xscale; //Para los asteroides que se ponen rojos y para saber en general cuando estamos dentro del rango del planeta
				radio_water=radioDist+38;
				//Comprobar que no colisiona con otros planetas
				if (collision_circle(xx,yy,offsetDist*3,obj_planeta,false,true) or collision_circle(xx,yy,offsetDist*2,obj_sol,false,true) or (yy<room_height/1.4 and yy > 0)){
					instance_destroy();
					break;
				}
				//Inicializar planeta
	            scr_planeta_fixture();
	            scr_propiedades_planeta();
	            scr_attached_planeta();
	        }
	}
}

else if(room = rm_procedural){
	var planeta;
	//Planetas aleatorios
	for (yy = 7000;yy < 85000;yy += random_range(500,2000)){
	        xx = random_range (8000,room_width-8000)
	        planeta = instance_create_layer(xx,yy,"planetas",obj_planeta);
	        with (planeta){
	            image_xscale = random_range(0.8,1.2);
	            image_yscale = image_xscale;
	            offsetDist = 630 * image_xscale;  //radio para poner cosas (Un poco dentro del planeta)
	            radioDist = 660 * image_xscale; // Para crear la fixture
				radio_water=radioDist+38;
				
				//Comprobar que no colisiona con otros planetas
				if (collision_circle(xx,yy,offsetDist*2,obj_planeta,false,true) or collision_circle(xx,yy,offsetDist*2,obj_sol,false,true)){
					instance_destroy();
					break;
				}
				//Inicializar planeta
	            scr_planeta_fixture();
	            scr_propiedades_planeta();
	            scr_attached_planeta();
	        }
	}

	//planeta Inicial
	planeta = instance_create_layer(27870,88000+(660*2.3),"planetas",obj_planeta);
	with (planeta){
	    image_xscale = 1.6;
	    image_yscale = image_xscale;
	    offsetDist = 630 * image_xscale;  //radio para poner cosas (Un poco dentro del planeta)
	    radioDist = 660 * image_xscale; // Para crear la fixture            
	    scr_planeta_fixture();
	    scr_propiedades_planeta(planetas.normal);
	    scr_attached_planeta();
		
		create_attached_phy(obj_platform,1,2);
	}

	//planeta Final
	planeta = instance_create_layer(27870,1200,"planetas",obj_planeta);
	with (planeta){
	    image_xscale = 1.75; 
	    image_yscale = image_xscale;
	    offsetDist = 630 * image_xscale;  //radio para poner cosas (Un poco dentro del planeta)
	    radioDist = 660 * image_xscale; // Para crear la fixture            
	    scr_planeta_fixture();
	    scr_propiedades_planeta(planetas.normal);
	    scr_attached_planeta();
	    alpha = 1;
	}
}

///generación nebulosas
if (room != rm_menu){
	for (yy = 0;yy < room_height;yy += random_range(1000,2000)){
		    xx = random_range (8000,room_width-8000)
		    instance_create_layer(xx,yy,"nebulosas",obj_nebulosa);
	}
}