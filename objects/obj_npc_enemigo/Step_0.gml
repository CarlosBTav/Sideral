/// @description estado
if (!instance_exists(obj_nave)) estado = states.patrulla;
if (spawn_padre.diplomacia = "guerra") estado = states.ataque;
/*
//CAMBIAR DIRECCIÓN:
//Elegir cual va a ser el planeta o sol cercano a esquivar
nearest = instance_nearest(x,y,obj_planeta);
if (instance_exists(obj_sol)){
nearest_sol = instance_nearest(x,y,obj_sol);
if (point_distance(x,y,nearest_sol.x,nearest_sol.y)/nearest_sol.image_xscale < 900)nearest = nearest_sol;   
}

if (distance_to_point(attached.x,attached.y)< 1100*attached.image_xscale or distance_to_point(planeta_padre.x,planeta_padre.y)> 5700*planeta_padre.image_xscale){
    dif = point_direction(x,y,attached.x,attached.y)
    angle = phy_rotation;
    phy_rotation = 180 - dif;
    angle2 = phy_rotation;
    diferencia = angle - angle2;
    while (diferencia * sign (diferencia)> 360 or diferencia * sign (diferencia) <0)diferencia += (-360*sign (diferencia));
    phy_rotation = angle;

    if (diferencia * sign (diferencia) < 275 and diferencia * sign (diferencia) > 75){  //Si hay que redireccionar dentro del area que debe estar la nave:
        if (distance_to_point(attached.x,attached.y)< 1100*attached.image_xscale){          //Si está muy cerca del planeta
            gg = 1;
            vgiro = 2;  //Corrige más rápido el giro si se va a chocar con el planeta porque es más urgente rectificar
        } 
        else {         //Si está muy lejos del planeta
            gg = -1;
            vgiro = 1;   
        }
    
        if ((diferencia * sign (diferencia)) >180)giro = -vgiro * gg * sign (diferencia);
        else if ((diferencia * sign (diferencia)) <180)giro = vgiro * gg * sign (diferencia);
    }
    else giro = 0;
}

else if (nearest != planeta_padre and distance_to_point(nearest.x,nearest.y) < 1100 * nearest.image_xscale) attached = nearest; //Si se acerca mucho a un planeta hacer ese planeta el attached temporalmente para que funcione el código de esquivarlo
*/
 script_execute(states_array[estado]);

/* */
///orientación
phy_rotation =  -point_direction(0, 0, phy_speed_x, phy_speed_y);
