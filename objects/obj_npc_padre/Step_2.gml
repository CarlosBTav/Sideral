/// @description Mover y actualizar
if (hp <= 0) {
	instance_destroy();
	screenshake(60,0.25); //Lo ponemos aquí porque solo queremos que haya SS si lo mata el jugador
}

image_angle = direction_target;
hspeed *=.95;
vspeed *=.95;

//Actualizar solo si no hay pausa y si están dentro(o casi) de cámara.
//Sumamos la velocidad por una parte y por otra la h&vspeed que se les aplica de empujones como por ejemplo
//las balas al darles.
if(active){
	x += lengthdir_x(spd,image_angle)+hspeed;
	y += lengthdir_y(spd,image_angle)+vspeed
}