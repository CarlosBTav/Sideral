/// @description scr_nave_mov_joystick
scr_input();
/*
if (phy_angular_velocity > 250)giro = 20;
else giro = 30;
*/
//rotación 
if (instance_exists(obj_joystick)){
    if(obj_joystick.var_joystick_active and landed = false){
        //phy_rotation = -obj_joystick.var_direction
        var suavidad_giro = (1-obj_joystick.var_fuerza_giro)*3;
        phy_rotation += angle_difference(-obj_joystick.var_direction,phy_rotation)/(1+suavidad_giro);
        phy_angular_damping = 1;
    }
    else phy_angular_damping = 10;
}
else phy_angular_damping = 10;

//impulso
if (W && global.combustible >0){
    impulsando = true;
    physics_apply_local_force(0,0,impulso,0);
}