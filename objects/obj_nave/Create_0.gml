/// @description Propiedades
__glow_texture = sprite_index;
global.nave_exists = true;

global.hp_max_ship = 100; //Sin contar la de los mods
global.hp_max =global.hp_max_ship;
global.hp=global.hp_max_ship;

global.combustible_max = 5;
global.combustible = global.combustible_max;          //Es global porque la usa ""obj_datos" en "draw"
tiempo_consumo_combustible = 25/global.combustible_max;   //Segundos que tarda en agotarse todo el combustible(Dividido entre cada barra).En Last horizon son 25
tiempo_recarga_combustible = 3;
global.oxigeno_max = 5;
global.oxigeno = global.oxigeno_max;
tiempo_consumo_oxigeno = 40/global.oxigeno_max; //Igual que el tiempo de consumo del combst. El tiempo el Last horizon es de 40 secs + 10 de faint(Lo que le da más intensidad).
tiempo_recarga_oxigeno = 5;

spd=8;
humo = false;
fuerza_ajuste_giro = 15;
margen_aterrizaje = 20;

image_index = 0;
image_speed = 0;

#region MODOS DE CONTROL
enum control_modes{
	botones,
	joystick,
	size			//Esta variable se usa para saber cuanto mide la lista de enums.
}

control_modes_array[control_modes.botones] = scr_nave_mov_botones;
control_modes_array[control_modes.joystick] = scr_nave_mov_joystick;
#endregion

// MODS
global.array_active_mods=array_create(0,-1);

#region ARMAS,ESCUDOS

#region Armas
//Enums declarados en tienda
global.arma = armas.basic;

disparo_lado = -1; //Varia entre -1,1 y 0 para disparar de la izquierda, derecha o centro respectivamente
#endregion

#region Escudos
//Enums declarados en tienda
shields_obj_array[escudos.basic] = obj_shield_basic;
shields_obj_array[escudos.reflect] = obj_shield_reflect;
shields_obj_array[escudos.tutorial] = obj_shield_tutorial;

global.shield = escudos.tutorial;
#endregion

#endregion

//Para el script de movimiento
impulso = 380;
limiteg = 800000;
max_speed = 30; //0= sin límite. Máximo 40(Debido a las actualizaciones por sec del mundo físico)
impulsando = false; //Para saber si la nave/el usuario está intentando moverse.

//Disparo
cooldown = -1;
cooldown_time_base = 0.16*room_speed;
bullet_spd = 50;

// control shader flash daño
flash = 0;
flash_q = shader_get_uniform(sh_saturation, "Position");

///establecer listener para sonidos
audio_listener_orientation(0,1,0,0,0,1);


///Particulas
#region particulas
cooldown_chispas = true;

//*************************************Fuego *****************************************
//crear sistema particulas
ps_fuego = part_system_create()
part_system_depth(ps_fuego,layer_get_depth(layer));

//crear fuego particula
pt_fuego = part_type_create()
part_type_sprite(pt_fuego,spr_part_fuego,1,1,0);
part_type_life(pt_fuego,12,12)
part_type_colour3(pt_fuego, c_blue,c_orange,c_red); 
part_type_size(pt_fuego,1.3,1.4,-0.05,0.02)
part_type_blend(pt_fuego,1);
part_type_alpha3(pt_fuego,1,1,0);
part_type_speed(pt_fuego,6,8,0,0)

//llamar particulas en emisor
pe_fuego = part_emitter_create(ps_fuego)

//***********************************HUMO: ***************************************
//Particle System
ps_humo = part_system_create();
part_system_depth(ps_humo,layer_get_depth(layer));

//Particle
pt_humo = part_type_create();
//part_type_sprite(pt_humo,spr_humo,false,false,false);
part_type_shape(pt_humo,pt_shape_smoke);
part_type_scale(pt_humo,1,1);
part_type_size(pt_humo,.5,1.2,0.025,0);
part_type_alpha2(pt_humo,.5,0);
part_type_speed(pt_humo,.1,.4,0,0);
part_type_colour1(pt_humo,c_gray);
part_type_life(pt_humo,room_speed,room_speed*2);
part_type_blend(pt_humo,false);
part_type_direction(pt_humo,0,359,0,1);

//Particle Emitter
pe_humo = part_emitter_create(ps_humo);

s = 1;

//***********************************Salpicaduras agua: ***************************************
//variables
dist_min_to_spawn_part = 500;
//Particle System
ps_water_splash = part_system_create();
part_system_depth(ps_water_splash,layer_get_depth(layer));

//Particle
pt_water_splash = part_type_create();
part_type_shape(pt_water_splash,pt_shape_disk);
part_type_size(pt_water_splash,.2,.3,+0.025,0);
part_type_alpha2(pt_water_splash,.5,0);
part_type_colour1(pt_water_splash,make_colour_rgb(220,220,255));
part_type_life(pt_water_splash,room_speed,room_speed*2);
part_type_blend(pt_water_splash,false);
//propiedades que se cambiaran despues en cada step(las inicializamos):
part_type_speed(pt_water_splash,10,12,0,1);
part_type_direction(pt_water_splash,0,180,0,1);
part_type_gravity(pt_water_splash, 0, 0);

//Particle Emitter
pe_water_splash = part_emitter_create(ps_water_splash);
#endregion


///variables inicio
stick_planeta = false;
angulo_nuevo = true;
over_water = false;
fading_por_asfixia = false;
cooldown_damage = 0;

landed = false; //Si landed =2 es que está sobre una plataforma y para las comprobaciones sigue funcionando como verdadero si es más de uno.

texSol = false;
texEnemy = false;

sumergido = false;
activado = true; //Se usa dentro del step: si está cerca de planeta

outlimit = 250; //Para el step event 8 (fuera de mapa)

scr_input();

//Datos para guardar al pausar
phy_spdx = 0;
phy_spdy = 0;