/// @description nave propiedades
//physics_world_create(1/17)

/*
hp max= 10
combustible max = 5
oxigeno max = 5
*/
global.hp_max = 10;
global.hp=global.hp_max;
spd=8;
global.combustible_max = 5;
global.combustible = global.combustible_max;          //Es global porque la usa ""obj_datos" en "draw"
tiempo_consumo_combustible = 15;   //Segundos que tarda
tiempo_recarga_combustible = 3;
global.oxigeno_max = 5;
global.oxigeno = global.oxigeno_max;
tiempo_consumo_oxigeno = 15;
tiempo_recarga_oxigeno = 5;
humo = false;
fuerza_ajuste_giro = 15;
margen_aterrizaje = 20;
escudo = false;
escudo_radio = 70;
escudo_alpha = 0;
escudo_time = 0; //El tiempo que va a durar el escudo.Al tocar el planeta se recarga y se gasta al salir de él
escudo_alpha_target = 0;

//Enum modos de control.(*Son globales)(Para referirnos a ellos usamos "control_modes.botones")
enum control_modes{
	botones,
	joystick,
	size			//Esta variable se usa para saber cuanto mide la lista de enums.
}

control_modes_array[control_modes.botones] = scr_nave_mov_botones;
control_modes_array[control_modes.joystick] = scr_nave_mov_joystick;

//Para el script de movimiento
impulso = 400;
limitev = 50;
limiteg = 800000;
impulsando = false; //Para saber si la nave/el usuario está intentando moverse.

//Disparo
cooldown = -1;
cooldown_time = 0.15*room_speed;
bullet_spd = 50; //Para las NO físicas


image_index = 0;
image_speed = 0;

// control shader flash daño
flash = 0;
flash_q = shader_get_uniform(sh_saturation, "Position");

///establecer listener para sonidos
audio_listener_orientation(0,1,0,0,0,1);

/* */

///Particulas
#region particulas

//*************************************Fuego *****************************************
//crear sistema particulas
ps_fuego = part_system_create()
part_system_depth(ps_fuego,layer_get_depth(layer));

//crear fuego particula
pt_fuego = part_type_create()
part_type_sprite(pt_fuego,spr_part_fuego,1,1,0);
part_type_orientation(pt_fuego,0,359,0,0,0);
part_type_life(pt_fuego,12,12)
//part_type_colour3(pt_fuego, c_yellow,c_orange,c_red); 
part_type_colour3(pt_fuego, c_blue,c_orange,c_red); 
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

//**********************************Daño nave************************************
//Particle System
ps_chispas = part_system_create();
part_system_depth(ps_chispas,layer_get_depth(layer));

//Particle
pt_chispas = part_type_create();
//part_type_sprite(pt_humo,spr_humo,false,false,false);
part_type_shape(pt_chispas,pt_shape_disk);
part_type_scale(pt_chispas,0.5,0.5);
part_type_size(pt_chispas,0.7,1.5,-.05,0);
part_type_alpha2(pt_chispas,1,.5);
part_type_colour2(pt_chispas,c_yellow,c_red);
part_type_life(pt_chispas,room_speed/1.5,room_speed/1.8);
part_type_blend(pt_chispas,false);

//Particle Emitter
pe_chispas = part_emitter_create(ps_chispas);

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

/* */
///variables inicio
stick_planeta = false;
angulo_nuevo = true;
over_water = false;

landed = false;

texSol = false;
texEnemy = false;

sumergido = false;
activado = true; //Se usa dentro del step: si está cerca de planeta

outlimit = 250; //Para el step event 8 (fuera de mapa)

scr_input();