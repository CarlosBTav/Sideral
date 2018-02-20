///scr_nave_mov

scr_input();

impulso = 700;
limitev = 50;

if (phy_angular_velocity > 250)giro = 20;
else giro = 30;
limiteg = 800000;

//rotación 
    if (D){
         //if (giro < limitegiro)giro ++;
         phy_angular_damping = 1;       
         phy_angular_velocity+=giro;
         //if (phy_angular_velocity > limiteg)phy_angular_velocity = limiteg/room_speed;
    }
    if (A){
         phy_angular_damping = 1;
         phy_angular_velocity-=giro;
         //if (phy_angular_velocity < -limiteg)phy_angular_velocity = -limiteg/room_speed; 
    }
    if (A=0 and D=0) phy_angular_damping = 10; //Aumentamos la resistencia cuando no estamos girando para que frene rápido y la bajamos cuando giramos para poder controlar mejor con el sistema que he puesto.
//impulso
if (W && global.combustible >0){
    physics_apply_local_force(0,0,impulso,0);
    global.combustible -= 1/(room_speed*tiempo_consumo_combustible);
    if(!audio_is_playing(snd_propulsion))audio_play_sound (snd_propulsion,0,0);
    stick_planeta = false;
    angulo_nuevo = true;
}
if (global.combustible <=0) audio_stop_sound(snd_propulsion);

//limite velocidad

if (phy_speed_x > limitev) phy_speed_x = limitev;
if (phy_speed_x < -limitev) phy_speed_x = -limitev;
if (phy_speed_y > limitev) phy_speed_y = limitev;
if (phy_speed_y < -limitev) phy_speed_y = -limitev;