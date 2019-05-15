/// @description Reacción
estado = states.ataque

///hp daño
hp -= 5;
flash += .3;
if (hp <= 0) {
	instance_destroy();
	screenshake(60,0.25); //Lo ponemos aquí porque solo queremos que haya SS si lo mata el jugador
}
screenshake(60,0.25);

/*
with (other) {
	instance_destroy();
}
*/