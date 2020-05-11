/// @description Variables inicio y estados
event_inherited();

//Variables específicas
cooldown_time = 4; //En segundos
spd = 8;
spd_giro = 5;//A mayor número menor velocidad
bullet_spd = 5;
bullet_decay_spd = 1; //seconds
bullet_life_time = 4;

image_xscale = 2;
image_yscale = 2;

states_array[states.ataque] = npc_circular_attack;
states_array[states.patrulla] = npc_mov_wave;

estado = states.patrulla;

angle= 0;