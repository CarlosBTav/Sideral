///arma_dividido()

disparo_origen_centro();

with(instance_create_layer(disparo_origen_x,disparo_origen_y,"bullets",obj_bala_fina)){
	speed = other.bullet_spd;// + other.phy_speed;
	direction = other.image_angle;
		
	image_angle = direction; //Establecemos la dirección de la bala sin que influya la velocidad de la nave que le añadamos luego
		
	//Agregar velocidad de la nave
	vspeed += other.phy_speed_y;
	hspeed += other.phy_speed_x;
}
with(instance_create_layer(disparo_origen_x,disparo_origen_y,"bullets",obj_bala_fina)){
	speed = other.bullet_spd;// + other.phy_speed;
	direction = other.image_angle -10;
		
	image_angle = direction; //Establecemos la dirección de la bala sin que influya la velocidad de la nave que le añadamos luego
		
	//Agregar velocidad de la nave
	vspeed += other.phy_speed_y;
	hspeed += other.phy_speed_x;
}
with(instance_create_layer(disparo_origen_x,disparo_origen_y,"bullets",obj_bala_fina)){
	speed = other.bullet_spd;// + other.phy_speed;
	direction = other.image_angle +10;
		
	image_angle = direction; //Establecemos la dirección de la bala sin que influya la velocidad de la nave que le añadamos luego
		
	//Agregar velocidad de la nave
	vspeed += other.phy_speed_y;
	hspeed += other.phy_speed_x;
}
