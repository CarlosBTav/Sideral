/// @description Variables inicio y estados
distanciaAlerta = 3000;
cooldown = true;
tiempo_cooldown = 3;
image_xscale = 1.7;
image_yscale = 1.7;
despegando = true;
vel = 5;
attached = noone;
bullet_spd = 30;

hp = 20;
flash = 0;

enum states {
    posado,
    despegue,
    patrulla,
    ataque    
}

estado = states.patrulla;

states_array[states.posado] = scr_enemigo_posado;
states_array[states.despegue] = scr_enemigo_despegue;
states_array[states.patrulla] = scr_enemigo_patrulla;
states_array[states.ataque] = scr_enemigo_ataque;

flash_q = shader_get_uniform(sh_saturation, "Position"); // control shader

dir = random (360)+720;
t = 0; 
giro = 0;
alerta = "ok"
diferencia = 0;
alarm[1] = 1; //Este código sirve para recordar cual es el planeta padre a pesar de cambiar el attached.
//Por alguna razón hay que ejecutarlo fuera del create.Debe ser porque el attached es definido desde el spawner

