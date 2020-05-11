///npc_corregir_path()
//Este script es para esquivar planetas y soles y para volver al planeta base si existe.

//Elegir cual va a ser el planeta o sol cercano a esquivar
if(instance_exists(obj_planeta))var nearest = instance_nearest(x,y,obj_planeta);
if (instance_exists(obj_sol)){
	var nearest_sol = instance_nearest(x,y,obj_sol);
	if (point_distance(x,y,nearest_sol.x,nearest_sol.y)/nearest_sol.image_xscale < 900)nearest = nearest_sol;   
}

if (distance_to_point(nearest.x,nearest.y)< 1100*nearest.image_xscale){ 
	var diferencia= dif_angulo(x,y,nearest.x,nearest.y);

	if (abs(diferencia) < 90){  //Si hay que redireccionar dentro del area que debe estar la nave:
	    mensaje="Esquivar planeta"
	    vgiro = 2;  //Corrige más rápido el giro si se va a chocar con el planeta porque es más urgente rectificar
 
	    giro = sign(diferencia)*vgiro; //El signo de diferencia de ángulo nos dice si hay que girar hacia un lado u otro cambiando el sentido de giro
	}
	else giro = 0;
}
	
else if (instance_exists(planeta_padre) and distance_to_point(planeta_padre.x,planeta_padre.y)> 2500){
	vgiro = 2;
	mensaje="Volver al planeta"
	var diferencia= dif_angulo(x,y,planeta_padre.x,planeta_padre.y);
	if(abs(diferencia) > 50)giro = -sign(diferencia)*vgiro;
	else giro = 0;
}