///scr_landing
//variables:
margen_aterrizaje = 20;
rebote = 250;
angle = phy_rotation;
phy_rotation = 180 - dif;
angle2 = phy_rotation;
diferencia = angle - angle2;
while (diferencia * sign (diferencia)> 360 or diferencia * sign (diferencia) <0)diferencia += (-360*sign (diferencia));
phy_rotation = angle;      
offsetDist = 680; //mientras sea menos del radio (660) funciona pues si la nave está dentro del planeta,este le expulsa.

//función si choca contra el planeta en un mal ángulo
if (diferencia * sign (diferencia) < 360 - margen_aterrizaje and diferencia * sign (diferencia) > margen_aterrizaje){ 
    scr_rebote();
}
//Si aterriza bien
else {
    if (phy_speed < 12){
        if (W != 1){
            if (angulo_nuevo = true){        //La función de hacer un angulo nuevo es que solo se actualice cada vez que nos posamos en el planeta y no todo el rato porque esto da errores
                angulo = point_direction (attached.x,attached.y,x,y) - attached.image_angle;
                audio_play_sound(snd_touchdown,2,0);
                angulo_nuevo = false;
            }
        phy_position_x = attached.x + lengthdir_x(offsetDist*attached.image_xscale,angulo + attached.image_angle);
        phy_position_y = attached.y + lengthdir_y(offsetDist*attached.image_xscale,angulo + attached.image_angle);
        phy_rotation =-point_direction (attached.x,attached.y,x,y);
        A = 0; //Desactivar giro
        D = 0;
        }    
    }
    else scr_rebote();  
}
