/// @description Ejecutar estado
//Movimiento
if (global.controlling = obj_nave and global.hasControl = true) script_execute(control_modes_array[global.control_mode]);

///pocision listener
audio_listener_position(x, y, 0);

#region Limitación de velocidad(No sé si funciona)
    if (phy_speed_x > limitev) phy_speed_x = limitev;
    if (phy_speed_x < -limitev) phy_speed_x = -limitev;
    if (phy_speed_y > limitev) phy_speed_y = limitev;
    if (phy_speed_y < -limitev) phy_speed_y = -limitev;
#endregion 

#region If Impulsando
if (impulsando){
	landed = false;
    stick_planeta = false;
    angulo_nuevo = true;
    global.combustible -= 1/(room_speed*tiempo_consumo_combustible);
    if(!audio_is_playing(snd_propulsion))audio_play_sound (snd_propulsion,0,0);
}
else audio_stop_sound(snd_propulsion);
#endregion 

#region particulas
//fuego impulso
vx =cos(degtorad(image_angle));
vy =-sin(degtorad(image_angle));
ori = point_direction (x,y,x-vx,y-vy);
part_type_direction(pt_fuego,ori,ori,0,1);
radio = 50;   //radio nave - distancia de origen de las particulas

if (impulsando){
    part_emitter_region(ps_fuego,pe_fuego,x+lengthdir_x(radio,image_angle-180),x+lengthdir_x(radio,image_angle-180),y+lengthdir_y(radio,image_angle-180),y+lengthdir_y(radio,image_angle-180),ps_shape_ellipse,ps_distr_linear);
    part_emitter_burst(ps_fuego,pe_fuego,pt_fuego,1)
}

//humo
scr_humo(random_range(55,150));
if (sumergido)scr_humo(0);

//particulas de daño
    part_emitter_region(ps_chispas,pe_chispas,x-50,x+50,y-50,y+50,ps_shape_ellipse,ps_distr_gaussian);
    if (global.hp < global.hp_max/4) particulas = 3;
    else if (global.hp < global.hp_max/2) particulas = 2;
    else if (global.hp < global.hp_max/1.4) particulas = 1;
    else particulas = 0;
    
    part_emitter_stream(ps_chispas,pe_chispas,pt_chispas,particulas);
#endregion

#region Escudo
//recargar
if (landed)escudo_time = 100
else escudo_time = max(0,escudo_time-1);

//activar/de-activar
if(escudo_time <= 0)escudo = false;
else escudo = true;

//Acción Escudo
if(escudo){
	with(collision_circle(x,y,escudo_radio,obj_padre_rocas,true,true)){
		instance_destroy();
		other.escudo_alpha +=0.5;
	}
}
#endregion

#region Textos
if (distance_to_object(obj_npc_enemigo) < 500 and global.typ = false and texEnemy = false){
    texto = "Civilización alienigena,mejor no molestarles";
    scr_text(texto,30,1280/2,35);
    alarm [3] = room_speed * 5;  //Borrar texto
    texEnemy = true;
}

if (distance_to_object(obj_sol) < 3000 and global.typ = false and texSol = false){
    tex1 = @"Demasiado calor para un bombón
como tú é.é";
    tex2 = @"Una estrella ardiente.La nave se derretirá
    como yo al ver a iris"
    scr_text(choose(tex1,tex2),30,1280/2,35);
    alarm [3] = room_speed * 5;  //Borrar texto
    texSol = true;
}

///Cuando sales del mapa
if ((x < 2000 or x > (room_width - 2000) or y < 1000 or y > (room_height -2000)) and global.typ = false){
    tex1 = "Por aqui te sales del mapa tia";
    tex2 = "Por aqui se acaba el mapa"
    scr_text(choose(tex1,tex2),30,1280/2,35);
    alarm [3] = room_speed * 5;  //Borrar texto
}
#endregion

///Si está cerca de planeta:

if (instance_exists(obj_planeta)){
    attached = instance_nearest(x, y, obj_planeta);
    dif = point_direction(x,y,attached.x,attached.y)
    
    //Modo sin gravedad para lucha
    if (attached.tipo_planeta = planetas.enemigo){
        //phy_linear_damping = .1; //Si ponemos esto tambien hay que quitarlo si se aleja del planeta enemigo
    }
    //Asistencia orientación nave (No se aplica si está en planeta enemigo en combate)
    else if (distance_to_point(attached.x,attached.y) < 1300 * attached.image_xscale){
        phy_linear_damping = 0.2;   //Crear friccion simulando la atmósfera
        if (A = false and D = false){
            angle = phy_rotation;
            phy_rotation = 180 - dif;
            angle2 = phy_rotation;
            diferencia = angle - angle2;
            while (abs(diferencia)> 360 or abs(diferencia) <0)diferencia += (-360*sign (diferencia));
            phy_rotation = angle;
            if (abs(diferencia) < 358 and abs(diferencia) > 2){  //si no está bien orientado corregir agulo
                if (sign (diferencia) = -1){
                    if (diferencia * sign (diferencia) >180)phy_angular_velocity -= fuerza_ajuste_giro;
                    else phy_angular_velocity += fuerza_ajuste_giro;
                }
                else {
                    if (abs(diferencia) >180)phy_angular_velocity += fuerza_ajuste_giro;
                    else phy_angular_velocity -= fuerza_ajuste_giro;
                }
            }
            else  phy_angular_velocity *= 0.5;            //Si sí está bien orientado frenar giro                
        }
    }
    else  phy_linear_damping = 0; //elimina fricción atmósfera si está lejos del planeta
	
	if(instance_exists(obj_boton_colonizar)){
	    if (attached.colonizado = false and distance_to_object(attached) < 1 and !attached.planeta_liquido and !attached.planeta_lava){
	        obj_boton_colonizar.image_alpha = 1
	    }
	    else {
	        obj_boton_colonizar.image_alpha = 0
	    }
	}

    //Comprobar si estamos SOBRE LÍQUIDO
    var distance = distance_to_point(attached.x,attached.y)
    
    if (attached.planeta_liquido == true){
        var pos = point_direction(attached.x,attached.y,x,y);
        
        //comprobar si está encima de suelo firme
        over_water = true; //suponemos que está over_water y luego si hay tierra abajo lo cambiamos a falso.
        for (var i = 0;i < attached.terrenos_elevados;i++){
            if (cycle(pos-attached.image_angle) > attached.pos_angle[i] and cycle(pos-attached.image_angle) < attached.pos_angle[i]+attached.land_size[i])over_water = false;
        }
        
        //Si está sobre agua ver si está dentro del agua,y si es así sufrir daño
        if (over_water = true and distance < attached.radioDist+28){
            phy_linear_damping = 1;
            if(activado){
                alarm[5] = 5;
                activado = false;
            }
        }
        else phy_linear_damping = 0;
    
        //Particulas Agua
        if(pos<attached.radioDist+1000){
            //spawn coordenadas
            var r = collision_line_circle_point();
            if (r[0] = true){ //Si hay colisión entre el vector y el planeta generamos las particulas allí
                var dist_agua = point_distance (x,y,r[1],r[2]);
                if(dist_agua < dist_min_to_spawn_part){ //Si la distancia es menor a la minima que exigimos
                    var angle_emitter_agua = point_direction(attached.x,attached.y,r[1],r[2])
                    var part_intensidad = (dist_min_to_spawn_part-dist_agua)/dist_min_to_spawn_part //La intensidad dada en un margen de 0 a 1 (min/max)
                    //Dirección particulas
                    if(irandom(1)>0)part_type_direction(pt_water_splash,angle_emitter_agua+85,angle_emitter_agua+90,0,1);
                    else part_type_direction(pt_water_splash,angle_emitter_agua-90,angle_emitter_agua-85,0,1);
                    //Gravedad particulas
                    part_type_gravity(pt_water_splash, -0.1*part_intensidad, angle_emitter_agua); //la gravedad nos ayuda a fingir la curvatura de las particulas en el agua
                    //Velocidad particulas (más a mayor intensidad)
                    part_type_speed(pt_water_splash,exp(part_intensidad),part_intensidad*12,-.1,1);
                    
                    //Emitter
                    part_emitter_region(ps_water_splash,pe_water_splash,r[1]-15,r[1]+15,r[2],r[2],ps_shape_ellipse,ps_distr_linear);
                    if(impulsando)part_emitter_burst(ps_water_splash,pe_water_splash,pt_water_splash,part_intensidad*10)
                }
            }
        }
    }
    
    //HUMO PARTICULAS
    if((distance < attached.radioDist + 50 + 200) and impulsando)humo = true;
    else humo = false;
}

//SI NO HAY PLANETA
else if (instance_exists(obj_boton_colonizar)){
    phy_linear_damping = 0;  //elimina fricción atmósfera si no hay planeta
    obj_boton_colonizar.image_alpha = 0;
}

///Consumir 02 por Combustible
if (global.combustible <= 0){
    global.oxigeno -= 0.25;
    global.combustible +=0.25;
    if (global.typ = false){
        texto = "Tendré que sacrificar O2 por combustible";
        scr_text(texto,20,1280/2,35);
        global.typ = true;
        dialogo[1] = true;
        alarm [3] = room_speed * 5;  //Borrar texto
    }
}

///Fuera del mapa

if (x < -outlimit or x > (room_width + outlimit) or y < -outlimit or y > (room_height + outlimit)){
    //daño
    global.hp -=1;
    flash=5;
	audio_play_sound (snd_hit,2,0);
    
    //impulso
    if (x < 0)physics_apply_impulse(0,0,1000,0);
    else if (x > (room_width)) physics_apply_impulse(0,0,-1000,0);
    
    if (y < 0)physics_apply_impulse(0,0,0,1000);
    else if (y > (room_height)) physics_apply_impulse(0,0,0,-1000);
}

#region Disparar
cooldown = max(0,cooldown-1);
if (global.controlling = obj_nave and global.hasControl = true and b_shoot and cooldown <=0){
    
    //pocision balas:
        //frente a la nave
        var xx = x+lengthdir_x(sprite_width/2,image_angle);
        var yy = y+lengthdir_y(sprite_width/2,image_angle);
        
    /*
        //Disparos laterales
        var xx = x+lengthdir_x(sprite_width/3,image_angle+angle_bala);
        var yy = y+lengthdir_y(sprite_width/3,image_angle+angle_bala);
        angle_bala *= -1;
    
	//Dirección balas
	var xdir = lengthdir_x(100000, -image_angle);
	var ydir = lengthdir_y(100000, -image_angle);
	
    //Crear bala
    with (instance_create(xx,yy,obj_bala)){
        phy_speed_x = xdir;
        phy_speed_y = -ydir;
        phy_rotation = -point_direction(0, 0, phy_speed_x, phy_speed_y) +90; 
    }
	*/

	with(instance_create_layer(xx,yy,"bullets",obj_bala2)){
		speed = other.bullet_spd;// + other.phy_speed;
		direction = other.image_angle;
		
		image_angle = direction; //Establecemos la dirección de la bala sin que influya la velocidad de la nave que le añadamos luego
		
		//Agregar velocidad de la nave
		vspeed += other.phy_speed_y;
		hspeed += other.phy_speed_x;
	}	
	
    audio_sound_pitch(sn_disparo,random_range(0.95,1.05));
    audio_play_sound(sn_disparo,2,0);
    cooldown = cooldown_time;
	screenshake(2,0.1);
}
#endregion