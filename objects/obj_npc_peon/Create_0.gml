/// @description Variables inicio y estados
event_inherited();
mensaje  = "0"
//Variables específicas
cooldown_time = 2; //En segundos
spd = 15;
spd_giro = 25;//A mayor número menor velocidad
bullet_spd = 15;
image_xscale = 1.7;
image_yscale = 1.7;

states_array[states.ataque] = npc_peon_attack;
states_array[states.patrulla] = npc_patrulla;

estado = states.ataque;
