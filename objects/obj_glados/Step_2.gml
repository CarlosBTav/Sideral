/// @description Trackeo de objetivos

if(instance_exists(obj_nave)){
	#region Objetivos por nivel	
	if (room==rm_nivel_1){
		if (obj_nave.impulsando and obj_menu_pausa.goal[0] = false){
			obj_menu_pausa.goal[0] = true;
		}
		if(obj_nave.landed and obj_nave.attached.y < 8000 and obj_menu_pausa.goal[1] = false){
			obj_menu_pausa.goal[1] = true;
		}
		else if(obj_nave.attached.y < 8000 and obj_nave.attached.colonizado == true and obj_menu_pausa.goal[2] = false){
			obj_menu_pausa.goal[2] = true;
		}
	}
	if (room== rm_nivel_2){
		obj_menu_pausa.goal[0] = true;
		obj_menu_pausa.goal[1] = true;
		obj_menu_pausa.goal[2] = true;
	}
	#endregion
	//Abrir portal
	if (notif_done[0] and notif_done[1] and notif_done[2] and !obj_portal.active and !notif_active){ //*1
		obj_portal.active=true;
		global.hasControl = false;
		with(obj_camera){
			foco = obj_portal;
			alarm[1] = room_speed * 4; //Aguantar la cámara unos segundos en el portal
		}
		screenshake(10,3);
	}

	//Notificaciones
	if (!notif_active){
		for(var i = 0;i<3;i++){
			if(obj_menu_pausa.goal[i] and !notif_done[i]){
				notificacion(ds_list_find_value(rm1,i));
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