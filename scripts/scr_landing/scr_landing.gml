/// @description scr_landing
///@arg plataforma?

//variables:
var angle,angle2,diferencia,offsetDist,dif;
dif = point_direction(x,y,attached.x,attached.y)

//if(argument[0]>0 and argument[0]=true)var plataforma=true;
//else var plataforma=false;

angle = phy_rotation;
phy_rotation = 180 - dif;
angle2 = phy_rotation;
diferencia = angle - angle2;
while (abs(diferencia) > 360 or abs(diferencia) < 0)diferencia += (-360*sign (diferencia));
phy_rotation = angle;      

offsetDist = attached.radioDist;
if(attached.tipo_planeta = "liquido" )offsetDist += 47 ; //mientras sea menos del radio (660) funciona pues si la nave está dentro del planeta,este le expulsa.

//función si choca contra el planeta en un mal ángulo
if ((abs(diferencia) < 360 - margen_aterrizaje and abs(diferencia) > margen_aterrizaje) or phy_speed > 24){ 
    if(cooldown_damage<=0)scr_rebote(diferencia);
}
//Si aterriza bien
else {
    if (impulsando = false){
			landed = true;
            if (angulo_nuevo = true){        //La función de hacer un angulo nuevo es que solo se actualice cada vez que nos posamos en el planeta y no todo el rato porque esto da errores
                angulo = point_direction (attached.x,attached.y,x,y) - attached.image_angle;
                audio_play_sound(snd_touchdown,2,0);
                angulo_nuevo = false;
            }
            //Atach al planeta
			//phy_position_x = attached.x + lengthdir_x(offsetDist,angulo + attached.image_angle);
            //phy_position_y = attached.y + lengthdir_y(offsetDist,angulo + attached.image_angle);
            //phy_rotation =-point_direction (attached.x,attached.y,x,y);
    }  
}
