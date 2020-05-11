///@descripcion scr_arma_basic()
//Dispara dos balas, una a cada lado.

repeat(2){
	disparo_origen_lados(sprite_height/3,80);

	var xx = disparo_origen_x+lengthdir_x(sprite_get_xoffset(spr_bala_fina),image_angle);
	var yy = disparo_origen_y+lengthdir_y(sprite_get_xoffset(spr_bala_fina),image_angle)
	
	with(instance_create_layer(xx,yy,"bullets",obj_bala_fina)){
		speed = other.bullet_spd;// + other.phy_speed;
		direction = other.image_angle;
		
		image_angle = direction; //Establecemos la dirección de la bala sin que influya la velocidad de la nave que le añadamos luego
		
		//Agregar velocidad de la nave
		vspeed += other.phy_speed_y;
		hspeed += other.phy_speed_x;
	}
	with(instance_create_layer(disparo_origen_x,disparo_origen_y,"bullets",obj_disparo_destello)){
		padre=other.id;
		padre_origen_x=other.phy_position_x;
		padre_origen_y=other.phy_position_y;
	}
}