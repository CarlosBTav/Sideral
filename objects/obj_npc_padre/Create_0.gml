/// @description Variables inicio comunes NPCs

distanciaAlerta = 3000;
cooldown = true;
despegando = true;
planeta_padre = noone;
spawn_padre = noone;
direction_target = 0; //En forma de Ángulo
active=false; //Se activan cuando están cerca de cámara

angle = 0;
angle2=0

hp = 5;
flash = 0;

enum states {
    patrulla,
    ataque    
}

flash_q = shader_get_uniform(sh_saturation, "Position"); // control shader

dir = random (360)+720;
t = 0; 
giro = 0;
diferencia = 0;
alarm[1] = 1; //Este código sirve para recordar cual es el planeta padre a pesar de cambiar el attached.
//Por alguna razón hay que ejecutarlo fuera del create.Debe ser porque el attached es definido desde el spawner
