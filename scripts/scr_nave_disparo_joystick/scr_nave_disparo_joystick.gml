/// @description scr_nave_mov_joystick_solo

//EN DES-USO ACTUALMENTE!!
if (phy_angular_velocity > 250)giro = 20;
else giro = 30;

//rotación 
if (instance_exists(obj_joystick_battle)){
    if(obj_joystick_battle.var_joystick_active and landed = false){
        //phy_rotation = -obj_joystick.var_direction
        var suavidad_giro = (1-obj_joystick_battle.var_fuerza_giro)*3;
        phy_rotation += angle_difference(-obj_joystick_battle.var_direction,phy_rotation)/(1+suavidad_giro);
        phy_angular_damping = 1;
		b_shoot = true;
    }
    else phy_angular_damping = 10;
}
else {
	phy_angular_damping = 10;
	instance_create(x,y,obj_joystick_battle);
}