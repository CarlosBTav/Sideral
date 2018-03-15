///scr_attached_planeta()

angulo = -90; 
montes = 0;
montesf = 0;
edificios = 0;
volcanes = 0;

//Definir estructuras del planeta
switch (tipo_planeta){
    case "enemigo":
        if (image_xscale > 1)edificios = irandom_range (5,7);
        else edificios = irandom_range (3,5);
        break;
        
    case "liquido":
        liquido =instance_create(x,y,obj_draw_Fore5);
        liquido.image_xscale = image_xscale;
        liquido.alpha = 0.85;
        liquido.attached = id;
        col1 = c_black
        col2 = make_colour_rgb(110,110,255);
        break;
   
    case "lava":
        liquido =instance_create(x,y,obj_draw_Fore5);
        liquido.image_xscale = image_xscale;
        liquido.alpha = 0.95;
        liquido.attached = id;
        col1 = c_black
        col2 = make_colour_rgb(255,89,10);
        volcanes = irandom_range(1,2);
        break;

    case "normal":
            if (y < room_height/3) montesf = irandom_range (1,2);
            else if (y < room_height/2) montesf = irandom_range(3,4);
            else montesf = 0 
            if (image_xscale > 1){
            montesf *= 2;  
            montes = irandom_range (7,10);
            }
            else montesf *= 1; montes = irandom_range (3,5);       
        break;
        
}

//Draw atmosfera,mar y montañas en objeto background
draw = instance_create(x,y,obj_draw_Back5);
draw.montes = montes;
draw.attached = id;

//edificios
for (i=0; i < edificios; i = i+1){
edificio[i] = instance_create(x,y,obj_edificio);
edficio_img[i]=irandom(5);
edificio_scale[i] = random_range(0.8,1.2);
edificio_orientation[i] = choose (1,-1);
edificio_pos_angular[i]= random(360);
if (instance_exists(edificio[i])){                     ///Para que no haya un planeta donde spawnees ni de error 
    edificio[i].image_index = edficio_img[i];
    edificio[i].image_xscale = (image_xscale+edificio_scale[i])*edificio_orientation[i];
    edificio[i].image_yscale = image_yscale+edificio_scale[i];
    
    edificio[i].ii = i;
    //Los colocamos ya desde el create para calcular distancias.Hay que definir la x y la phy_position_x porque sino no termina de desplazar los edificios en esta etapa..no preguntes XD 
    edificio[i].x = x + lengthdir_x(offsetDist+(20*image_xscale),edificio_pos_angular[i]+image_angle);
    edificio[i].y = y + lengthdir_y(offsetDist+(20*image_xscale),edificio_pos_angular[i]+image_angle);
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
            edificio[i].x = x + lengthdir_x(offsetDist+(20*image_xscale),edificio_pos_angular[i]+image_angle);
            edificio[i].y = y + lengthdir_y(offsetDist+(20*image_xscale),edificio_pos_angular[i]+image_angle);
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

//montes colisionables
for (i=0; i < montesf; i = i+1){
pos_angularf[i]= random(360);
monte_imgf[i]=irandom(5);
scalef[i] = random_range(0.8,1.2);
//orientationf[i] = choose (1,-1);
orientationf[i] = 1 //Hay que arreglar las fixtures para que se puedan invertir horizontalmente
montef[i] = instance_create(x,y,obj_monte);
if (instance_exists(montef[i])){                    //Para que no haya un planeta donde spawnees ni de error 
    montef[i].image_index = monte_imgf[i];
    montef[i].image_xscale = (image_xscale*scalef[i])*orientationf[i];
    montef[i].image_yscale = image_yscale*scalef[i];
    }
}

//volcanes
for (i=0; i < volcanes; i = i+1){
pos_angularf[i]= random(360);
monte_imgf[i]=irandom(1);
scalef[i] = random_range(1.3,1.5);
//orientationf[i] = choose (1,-1);
orientationf[i] = 1 //Hay que arreglar las fixtures para que se puedan invertir horizontalmente
montef[i] = instance_create(x,y,obj_volcan);
if (instance_exists(montef[i])){                    //Para que no haya un planeta donde spawnees ni de error 
    montef[i].image_index = monte_imgf[i];
    montef[i].image_xscale = (image_xscale*scalef[i])*orientationf[i];
    montef[i].image_yscale = image_yscale*scalef[i];
    }
}
