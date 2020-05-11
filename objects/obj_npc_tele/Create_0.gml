/// @description Variables inicio y estados
event_inherited();

//Variables específicas
cooldown_time = 5; //En segundos
spd = 8;
spd_giro = 5;//A mayor número menor velocidad
bullet_spd = 30;

image_xscale = 2;
image_yscale = 2;

states_array[states.ataque] = npc_tele_attack;
states_array[states.patrulla] = npc_patrulla;

estado = states.ataque;