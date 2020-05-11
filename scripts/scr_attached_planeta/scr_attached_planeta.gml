/// @description scr_attached_planeta()
next_layer = layer_get_depth(layer)+1; //Para ahorrar procesamiento.Se usará para la capa fore y los objetos attacheds

#region iniciar variables a 0
//terreno
    montes = 0;
    montesf = 0;
    minerales = 0;
    dunas = 0;
    
//vegetacion
    cactus = 0;
    arboles_secos = 0;
    arbustos_secos = 0;

//Edificios
    volcanes = 0;
    torretas = 0;
    edificios = 0;
    enem_antenas = 0;
#endregion

#region Definir estructuras del planeta
switch (tipo_planeta){
    case planetas.enemigo:
        if (image_xscale > 1)edificios = irandom_range (5,7);
        else edificios = irandom_range (3,5);
        torretas = 2;
        enem_antenas = 2;
		create_attached_phy(obj_platform,1,2);
        break;
        
    case planetas.acuatico:
		planeta_liquido = true;
        liquido =instance_create_depth(x,y,next_layer,obj_draw_Fore5);
        liquido.image_xscale = image_xscale;
        liquido.alpha = 0.85;
        liquido.attached = id;
        col1 = c_black
        col2 = make_colour_rgb(110,110,255);
        montes = 3*image_xscale;
        arbustos_secos = 6;
        break;
   
    case planetas.lava:
		planeta_liquido = true;
        liquido =instance_create_depth(x,y,next_layer,obj_draw_Fore5);
        liquido.image_xscale = image_xscale;
        liquido.alpha = 0.95;
        liquido.attached = id;
        col1 = c_black
        col2 = make_colour_rgb(255,89,10);
        volcanes = 5*image_xscale;
        break;
        
    case planetas.seco:
		planeta_liquido = true;
        liquido =instance_create_depth(x,y,next_layer,obj_draw_Fore5);
        liquido.image_xscale = image_xscale;
        liquido.alpha = 0.85;
        liquido.attached = id;
        col1 = c_black
        col2 = make_colour_rgb(168,190,120);
        
        arboles_secos = irandom_range(2,5)*image_xscale;
        //arbustos_secos = irandom_range (4,7)*image_xscale;
        arbustos_secos = 8;
        break;
    
    case planetas.desierto:
        dunas = 5*image_xscale;
        cactus = irandom_range(3,5)*image_xscale;
        break;
    
    case planetas.normal:
        if (y < room_height/3)montesf = irandom_range (1,2);
        else if (y < room_height/2) montesf = irandom_range(3,4);
        else montesf = 0 
        
        if (image_xscale > 1)montesf *= 2;
        else montesf *= 1;
        montes = irandom_range (2,4)*image_xscale;
        minerales = irandom_range(1,4);
        break;        
}
#endregion 

//Draw atmosfera,mar y montañas en objeto background
if(!layer_exists(layer_get_id("bg_planetas")))layer_create(300,"bg_planetas");
draw = instance_create_layer(x,y,"bg_planetas",obj_draw_Back5);
draw.montes = montes;
draw.attached = id;

   
#region Terrenos elevados planetas liquidos
if (planeta_liquido = true){
    altura_elevado = radioDist+50;
    //Posibilidades planeta
        if (irandom(10) < 5){
        terrenos_elevados = 1;
        //1 terreno:
            pos_angle[0] = 0;
            land_size[0] = 200;
        }
        
        else {
        terrenos_elevados = 2;
        //2 terrenos
            if (irandom(10)<5){
            //2.1
            pos_angle[0] = 0;
            land_size[0] = 135;
    
            pos_angle[1] = 190;
            land_size[1] = 75;
            }
            else{
            //2.2
            pos_angle[0] = 0;
            land_size[0] = 265;
    
            pos_angle[1] = 300;
            land_size[1] = 35;
            }
        }
   //colision para los terrenos elevados 
    for(i=0;i<terrenos_elevados;i++){
        fixtures = ceil(land_size[i]/45)    //Rendondeamos hacia arriba el numero
        for (m = 0;m < fixtures;m++){       //Dividimos los fixtures en porciones de como máximo X grados(creo que 45 grados es lo suyo), ya que no podemos usar fixtures de más de 180 grados porque se haria convexo, y aunque arreglasemos eso tendria demasiado pocos vertices por angulo
            //Definimos los puntos del fixture.El primer punto siempre será el centro
            xx[0] = x;
            yy[0] = y;
            xx[1] = x+lengthdir_x(radioDist+50, pos_angle[i]+(land_size[i]*m/fixtures)+land_size[i]/fixtures);
            yy[1] = y+lengthdir_y(radioDist+50, pos_angle[i]+(land_size[i]*m/fixtures)+land_size[i]/fixtures);  
        
            for (j=0; j<6; j++) {                        //No podemos poner más de 8 vertices por fixture
                rot_half = (j+1)*(land_size[i]/fixtures)/6;
                xx[j+2] = x+lengthdir_x(radioDist+50, pos_angle[i]+(land_size[i]*m/fixtures)+land_size[i]/fixtures-rot_half);
                yy[j+2] = y+lengthdir_y(radioDist+50, pos_angle[i]+(land_size[i]*m/fixtures)+land_size[i]/fixtures-rot_half);
            }  
        
            phy = physics_fixture_create();
            physics_fixture_set_polygon_shape(phy);
            for(var z=0; z<(8); z++) {
              physics_fixture_add_point(phy, xx[z]-x, yy[z]-y);
            }
            // set physics properties
            physics_fixture_set_density(phy, 0);
            physics_fixture_bind(phy, id);
            physics_fixture_delete(phy);
        }
    }
}
#endregion

#region Attacheds físicos
#region edificios
for (i=0; i < edificios; i = i+1){
    edificio[i] = instance_create(x,y,obj_edificio);
    edficio_img[i]=irandom(5);
    edificio_scale[i] = 2;
    edificio_orientation[i] = choose (1,-1);
    edificio_pos_angular[i]= random(360);
    if (instance_exists(edificio[i])){                     ///Para que no haya un planeta donde spawnees ni de error 
        edificio[i].image_index = edficio_img[i];
        edificio[i].image_xscale = edificio_scale[i]*edificio_orientation[i];
        edificio[i].image_yscale = edificio_scale[i];
        
        //Los colocamos ya desde el create para calcular distancias.Hay que definir la x y la phy_position_x porque sino no termina de desplazar los edificios en esta etapa..no preguntes XD 
        edificio[i].phy_position_x = x + lengthdir_x(offsetDist+(20*image_xscale),edificio_pos_angular[i]+image_angle);
        edificio[i].phy_position_y = y + lengthdir_y(offsetDist+(20*image_xscale),edificio_pos_angular[i]+image_angle);
    
        //ahora vemos la distancia entre el edificio q colocamos y el siguiente más cercano (No lo aplicamos al primero en crearse porque está solo
        if (i != 0){
            _x = edificio[i].phy_position_x;
            _y = edificio[i].phy_position_y;
            edificio[i].x = 0;
            edificio[i].y = 0;
            dis = instance_nearest(_x,_y,obj_edificio);
            edificio[i].x=_x;
            edificio[i].y=_y;
            
            while (point_distance(edificio[i].x,edificio[i].y,dis.x,dis.y)<250){
                edificio_pos_angular[i] ++;
                edificio[i].phy_position_x = x + lengthdir_x(offsetDist+(20*image_xscale),edificio_pos_angular[i]+image_angle);
                edificio[i].phy_position_y = y + lengthdir_y(offsetDist+(20*image_xscale),edificio_pos_angular[i]+image_angle);
                //edificio[i].image_yscale = image_yscale+edificio_scale[i]+3;
                _x = edificio[i].phy_position_x;
                _y = edificio[i].phy_position_y;
                edificio[i].x = 0;
                edificio[i].y = 0;
                dis = instance_nearest(_x,_y,obj_edificio);
                edificio[i].x=_x;
                edificio[i].y=_y;
            }
       }
       
    }
}
#endregion

#region Montes colisionables
for (i=0; i < montesf; i = i+1){
pos_angularf[i]= random(360);
monte_imgf[i]=irandom(5);
scalef[i] = random_range(0.8,1.2);
//orientationf[i] = choose (1,-1);
orientationf[i] = 1 //Hay que arreglar las fixtures para que se puedan invertir horizontalmente
montef[i] = instance_create_depth(x,y,next_layer, obj_monte);
if (instance_exists(montef[i])){                    //Para que no haya un planeta donde spawnees ni de error 
    montef[i].image_index = monte_imgf[i];
    montef[i].image_xscale = (image_xscale*scalef[i])*orientationf[i];
    montef[i].image_yscale = image_yscale*scalef[i];
    }
}
#endregion

#region Volcanes
for (i=0; i < volcanes; i = i+1){
    pos_angularf[i]= random(360);
    orientationf[i] = 1 //Hay que arreglar las fixtures para que se puedan invertir horizontalmente
    montef[i] = instance_create_depth(x,y,next_layer,obj_volcan);
    if (instance_exists(montef[i])){                    //Para que no haya un planeta donde spawnees ni de error 
        montef[i].image_index = 1;
    }
}
#endregion
#endregion

#region Resto de attacheds planeta
//Torretas
create_attached(obj_torreta,torretas,3.5);

//minerales
create_attached(obj_mineral,minerales);

//dunas
create_attached(obj_duna,dunas,1*image_xscale*choose(-1,1));

//cactus
create_attached(obj_cactus,cactus,1*image_xscale);

//arboles_secos
create_attached(obj_arbol_seco,arboles_secos,1*image_xscale);

//arbustos_secos
create_attached(obj_arbusto_seco,arbustos_secos,1*image_xscale);

//enem antenas
create_attached(obj_enem_antena,enem_antenas,1*image_xscale);
#endregion