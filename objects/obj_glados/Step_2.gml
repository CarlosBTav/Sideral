/// @description Trackeo de objetivos

if(instance_exists(obj_nave) and instance_exists(obj_menu_pausa)){
	//Abrir portal
	if (notif_done[0] and notif_done[1] and notif_done[2] and !obj_portal.active and !notif_active){ //*1
		abrir_portal();
	}

	//Notificaciones
	if (!notif_active and objetivos_actuales != -1){
		for(var i = 0;i<3;i++){
			if(obj_menu_pausa.goal[i] and !notif_done[i]){
				notificacion(ds_list_find_value(objetivos_actuales,i));
				notif_done[i] = true;
				break;
			}
		}
	}
}

/*
Notas:
-1:Comprobamos si la notificacion está activa como forma de esperarnos unos segundos desde que se muestra el logro hasta que sale el portal.
	También usamos notif_done porque es local(más rápido de acceder) y porque así nos aseguramos de que todas las notif han saltado ya. 
*/