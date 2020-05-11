/// @description scr_nave_mov_joystick_solo

//EN DES-USO ACTUALMENTE!!
//scr_input();

if (phy_angular_velocity > 250)giro = 20;
else giro = 30;

//rotación 
if (instance_exists(obj_joystick)){
    if(obj_joystick.var_joystick_active and landed = false){
        //phy_rotation = -obj_joystick.var_direction
        var suavidad_giro = (1-obj_joystick.var_fuerza_giro)*3;
        phy_rotation += angle_difference(-obj_joystick.var_direction,phy_rotation)/(1+suavidad_giro);
        phy_angular_damping = 1;
    }
    else phy_angular_damping = 10;

	//impulso
	if (global.combustible >0 and obj_joystick.var_joystick_active){
	    impulsando = true;
	    v_impulso = obj_joystick.var_fuerza_giro*impulso; //la fuerza de giro por defecto viene entre 0 y 1
	    physics_apply_local_force(0,0,v_impulso,0);
	}
}
else phy_angular_damping = 10;