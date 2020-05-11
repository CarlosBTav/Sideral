/// @description Ejecutar estado
/// @description Ejecutar estado

//Pausa
if(global.pause){
		phy_speed_x = 0;
		phy_speed_y = 0;
		phy_angular_velocity=0;
}

//Script movimiento
else if(global.controlling = obj_nave and global.hasControl = true) script_execute(control_modes_array[global.control_mode]); //Global controlling servia para el astronauta pero ahora mismo no se está usando

//script_execute(scr_nave_mov_joystick_solo);
//script_execute(scr_nave_disparo_joystick);

#region Limitar velocidad
if (max_speed !=0){
	if (phy_speed > max_speed) {
	    var factor = max_speed/phy_speed;
	    phy_speed_x *= factor;
	    phy_speed_y *= factor;
	}
}
#endregion

#region pocision listener
audio_listener_position(x, y, 0);
#endregion

#region If Impulsando
if (impulsando){
	landed = false;
	stick_planeta = false;
	angulo_nuevo = true;
	global.combustible -= 1/(room_speed*tiempo_consumo_combustible);
	if(!audio_is_playing(snd_propulsion))audio_play_sound(snd_propulsion,1,0);
}
else audio_stop_sound(snd_propulsion);
#endregion 

#region particulas
//fuego impulso
var vx =cos(degtorad(image_angle));
var vy =-sin(degtorad(image_angle));
var ori = point_direction (x,y,x-vx,y-vy);
part_type_direction(pt_fuego,ori,ori,0,1);
part_type_orientation(pt_fuego,90,90,0,1,true);
var radio = 25;   //radio nave - distancia de origen de las particulas

if (impulsando){
	part_emitter_region(ps_fuego,pe_fuego,x+lengthdir_x(radio,image_angle-180),x+lengthdir_x(radio,image_angle-180),y+lengthdir_y(radio,image_angle-180),y+lengthdir_y(radio,image_angle-180),ps_shape_ellipse,ps_distr_linear);
	part_emitter_burst(ps_fuego,pe_fuego,pt_fuego,1)
}

//humo
scr_humo(random_range(55,150));
if (sumergido)scr_humo(0);

//particulas de daño
if(global.hp < 3 and cooldown_chispas<=0){
	repeat(3)instance_create(phy_position_x,phy_position_y,obj_explosion_piece)
	cooldown_chispas = room_speed+room_speed*(global.hp);
}
else cooldown_chispas --;

#endregion

#region Escudo
if(global.shield!=noone){
	if(!instance_exists(shields_obj_array[global.shield]))
		instance_create_layer(0,0,layer,shields_obj_array[global.shield]);		
}
#endregion

#region Textos
/*
if (distance_to_object(obj_npc_padre) < 500 and global.typ = false and texEnemy = false){
	texto = "Naves alienigenas,mejor no molestarles";
	scr_text(texto,30,1280/2,35);
	alarm [3] = room_speed * 5;  //Borrar texto
	texEnemy = true;
}

if (distance_to_object(obj_sol) < 3000 and global.typ = false and texSol = false){
	text_length = @"Una estrella ardiente.La nave se derretirá"
	scr_text(text,30,1280/2,35);
	alarm [3] = room_speed * 5;  //Borrar texto
	texSol = true;
}

///Cuando sales del mapa
if ((x < 2000 or x > (room_width - 2000) or y < 1000 or y > (room_height -2000)) and global.typ = false){
	text1 = "Por aqui te sales del mapa";
	text2 = "Volvamos a la ruta principal"
	scr_text(choose(text1,text2),30,1280/2,35);
	alarm [3] = room_speed * 5;  //Borrar texto
}*/
#endregion

#region Si está cerca de planeta:

if (instance_exists(obj_planeta)){
	attached = instance_nearest(x, y, obj_planeta);
	//Gravedad
	scr_gravedad_obj(attached);
    
	//Modo sin gravedad para lucha
	if (attached.tipo_planeta = planetas.enemigo){
	    //phy_linear_damping = .1; //Si ponemos esto tambien hay que quitarlo si se aleja del planeta enemigo
	}
	//Asistencia orientación nave (No se aplica si está en planeta enemigo en combate)
	else if (distance_to_point(attached.x,attached.y) < 1300 * attached.image_xscale){
	    phy_linear_damping = 0.2;   //Crear friccion simulando la atmósfera
	    if (A = false and D = false){
	        diferencia = dif_angulo(x,y,attached.x,attached.y,true)
			
	        if (abs(diferencia) < 176){  //si no está bien orientado (Si el ángulo no es casi 180(contrario)con el planeta) corregir agulo
	            if (diferencia < 0)phy_angular_velocity += fuerza_ajuste_giro;
	            else phy_angular_velocity -= fuerza_ajuste_giro;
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
    var point_dir = point_direction(attached.x,attached.y,x,y);
	
	if (attached.planeta_liquido == true){
	    //comprobar si está encima de suelo firme
	    over_water = true; //suponemos que está over_water y luego si hay tierra abajo lo cambiamos a falso.
	    for (var i = 0;i < attached.terrenos_elevados;i++){
	        if (cycle(point_dir-attached.image_angle) > attached.pos_angle[i] and cycle(point_dir-attached.image_angle) < attached.pos_angle[i]+attached.land_size[i])over_water = false;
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
	}
	
	#region Particulas humo y polvo
	//Polvo levantandose
	if(point_dir<attached.radioDist+1000){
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
	//HUMO Normal
	if((distance < attached.radioDist + 50 + 200) and impulsando)humo = true;
	else humo = false;
	#endregion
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
	    //texto = "Tendré que sacrificar O2 por combustible";
	    //scr_text(texto,20,1280/2,35);
	    global.typ = true;
	    //dialogo[1] = true;
	    alarm [3] = room_speed * 5;  //Borrar texto
	}
}
#endregion

#region Rebote Fuera del mapa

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
#endregion
	
#region Disparar
cooldown = max(0,cooldown-1);
if (global.controlling = obj_nave and global.hasControl = true and b_shoot and cooldown <=0){	
	script_execute(obj_menu_tienda.mejoras_matriz[global.arma,3]); //El 3 es el script de disparo
	
	audio_sound_pitch(sn_disparo,random_range(0.95,1.05));
	audio_play_sound(sn_disparo,2,0);
	cooldown = cooldown_time;
	screenshake(5,0.1);
}
#endregion

#region Colisiones con no physics
//NPC
var colliding = collision_rectangle(x-sprite_width/2,y-sprite_height/2,x+sprite_width/2,y+sprite_height/2,obj_npc_padre,true,true);

if(colliding != noone){
	with(colliding){
		if(spawn_padre!= noone)spawn_padre.diplomacia = diplomacias.guerra;
		instance_destroy();
	}
	
	scr_hit(1)
}

//Balas
var colliding = collision_rectangle(x-sprite_width/2,y-sprite_height/2,x+sprite_width/2,y+sprite_height/2,obj_bala_npc_padre,true,true);

if(colliding != noone){
	scr_hit(colliding.damage)
	with(colliding)instance_destroy();
}
#endregion