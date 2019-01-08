/// @description scr_nave_mov_battle()

scr_input();

if (phy_angular_velocity > 250)giro = 20;
else giro = 30;
limiteg = 800000;

//rotación 
    if (D and landed = false){
         //if (giro < limitegiro)giro ++;
         phy_angular_damping = 1;       
         phy_angular_velocity+=giro;
         //if (phy_angular_velocity > limiteg)phy_angular_velocity = limiteg/room_speed;
    }
    if (A and landed = false){
         phy_angular_damping = 1;
         phy_angular_velocity-=giro;
         //if (phy_angular_velocity < -limiteg)phy_angular_velocity = -limiteg/room_speed; 
    }
    if (A=0 and D=0) phy_angular_damping = 10; //Aumentamos la resistencia cuando no estamos girando para que frene rápido y la bajamos cuando giramos para poder controlar mejor con el sistema que he puesto.
//impulso
if (W && global.combustible >0){
    physics_apply_local_force(0,0,impulso,0);
    impulsando = true;
}
