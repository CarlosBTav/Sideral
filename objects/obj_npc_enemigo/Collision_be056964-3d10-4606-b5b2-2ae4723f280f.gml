/// @description Reacción
estado = states.ataque

///hp daño
hp -= 5;
flash += .3;
if (hp <= 0) {
	instance_destroy();
	screenshake(60,0.25);
}

with (other) {
action_kill_object();
}
