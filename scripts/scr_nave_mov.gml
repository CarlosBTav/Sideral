///scr_nave_mov

scr_input();

impulso = 5460;
limitev = 500;

giro = 30;
limiteg = 800000;

//rotación
//if(!collision_circle(x,y,14,obj_planeta,true,false)){
    if (D){
         phy_angular_velocity+=giro;
         //if (phy_angular_velocity > limiteg)phy_angular_velocity = limiteg/room_speed;
    }
    if (A){
         phy_angular_velocity-=giro;
         //if (phy_angular_velocity < -limiteg)phy_angular_velocity = -limiteg/room_speed; 
    }
//impulso
if (W && global.combustible >0){
    physics_apply_local_force(0,0,impulso,0);
    global.combustible -= 1/(room_speed*tiempo_consumo_combustible);
    if(!audio_is_playing(snd_propulsion))audio_play_sound (snd_propulsion,0,0);
    stick_planeta = false;
    angulo_nuevo = true;
}

//limite velocidad
/*
if (phy_speed_x > limitev) phy_speed_x = limitev;
if (phy_speed_x < -limitev) phy_speed_x = -limitev;
if (phy_speed_y > limitev) phy_speed_y = limitev;
if (phy_speed_y < -limitev) phy_speed_y = -limitev;
*/