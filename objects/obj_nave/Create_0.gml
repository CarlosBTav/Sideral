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
wheel = 0;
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

//Enum modos de control.(*Son globales)(Para referirnos a ellos usamos "control_modes.botones")
enum control_modes{
	botones,  // = botones = 0;
	joystick_impulso, // = joystick_impulso = 1 ...etc
	joystick,
	size			//Esta variable se usa para saber cuanto mide la lista de enums.
}

control_modes_array[control_modes.botones] = scr_nave_mov_botones;
control_modes_array[control_modes.joystick_impulso] = scr_nave_mov_joystick_impulso;
control_modes_array[control_modes.joystick] = scr_nave_mov_joystick;

global.control_mode = control_modes.botones;

//Para el script de movimiento
impulso = 700;
limitev = 50;
limiteg = 800000;
impulsando = false; //Para saber si la nave/el usuario está intentando moverse.

//Disparo
cooldown = -1;
angle_bala = 70;


image_index = 1;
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
fuego_sys = part_system_create()
part_system_depth(fuego_sys,60);

//crear fuego particula
llamaFuego = part_type_create()
part_type_sprite(llamaFuego,spr_part_fuego,1,1,0);
part_type_orientation(llamaFuego,0,359,0,0,0);
part_type_life(llamaFuego,12,12)
//part_type_colour3(llamaFuego, c_yellow,c_orange,c_red); 
part_type_colour3(llamaFuego, c_blue,c_orange,c_red); 
part_type_blend(llamaFuego,1);
part_type_alpha3(llamaFuego,1,1,0);
part_type_speed(llamaFuego,6,8,0,0)

//llamar particulas en emisor
fuego_emitter = part_emitter_create(fuego_sys)

//***********************************HUMO: ***************************************
//Particle System
partPower_sys = part_system_create();
part_system_depth(partPower_sys,0);

//Particle
partPower = part_type_create();
//part_type_sprite(partPower,spr_humo,false,false,false);
part_type_shape(partPower,pt_shape_smoke);
part_type_scale(partPower,1,1);
part_type_size(partPower,.5,1.2,0.025,0);
part_type_alpha2(partPower,.5,0);
part_type_speed(partPower,.1,.4,0,0);
part_type_colour1(partPower,c_gray);
part_type_life(partPower,room_speed,room_speed*2);
part_type_blend(partPower,false);
part_type_direction(partPower,0,359,0,1);

//Particle Emitter
partPower_emit = part_emitter_create(partPower_sys);

s = 1;

//**********************************Daño nave************************************
//Particle System
part_sys_chispas = part_system_create();
part_system_depth(part_sys_chispas,-11);

//Particle
part_chispas = part_type_create();
//part_type_sprite(partPower,spr_humo,false,false,false);
part_type_shape(part_chispas,pt_shape_disk);
part_type_scale(part_chispas,0.5,0.5);
part_type_size(part_chispas,0.7,1.5,-.05,0);
part_type_alpha2(part_chispas,1,.5);
part_type_colour2(part_chispas,c_yellow,c_red);
part_type_life(part_chispas,room_speed/1.5,room_speed/1.8);
part_type_blend(part_chispas,false);

//Particle Emitter
part_emit_chispas = part_emitter_create(part_sys_chispas);

//***********************************Salpicaduras agua: ***************************************
//variables
dist_min_to_spawn_part = 500;
//Particle System
water_sys = part_system_create();
part_system_depth(water_sys,0);

//Particle
water_ptype = part_type_create();
part_type_shape(water_ptype,pt_shape_disk);
part_type_size(water_ptype,.2,.3,+0.025,0);
part_type_alpha2(water_ptype,.5,0);
part_type_colour1(water_ptype,make_colour_rgb(220,220,255));
part_type_life(water_ptype,room_speed,room_speed*2);
part_type_blend(water_ptype,false);
//propiedades que se cambiaran despues en cada step(las inicializamos):
part_type_speed(water_ptype,10,12,0,1);
part_type_direction(water_ptype,0,180,0,1);
part_type_gravity(water_ptype, 0, 0);

//Particle Emitter
water_emit = part_emitter_create(water_sys);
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

pickup_number = 0;
alpha_pickup = 0;

outlimit = 250; //Para el step event 8 (fuera de mapa)

scr_input();