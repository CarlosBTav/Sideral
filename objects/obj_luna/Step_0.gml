/// @description orbitar planeta
if (orbitando = true){
	phy_position_x = attached.x + lengthdir_x(offsetDist,angulo + attached.image_angle*vtraslacion);
	phy_position_y = attached.y + lengthdir_y(offsetDist,angulo + attached.image_angle*vtraslacion);
	image_angle += vrotacion; //Aunque tampoco se nota pero bueno XD
	spd_x = phy_position_x - phy_position_xprevious; //Vamos guardando la velocidad para luego aplicarla cuando pierda la orbita
	spd_y = phy_position_y - phy_position_yprevious;
}

else{
	if(!inercia_aplicada){
		inercia_aplicada = true;
		phy_speed_x = spd_x;
		phy_speed_y = spd_x;
	}
}


