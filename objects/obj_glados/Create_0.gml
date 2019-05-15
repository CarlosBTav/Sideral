/// @description Escala background

//Propiedades mundo;
application_surface_enable(false); 
physics_world_update_speed (60);

///variables mundo
global.controlling = obj_nave;
global.hasControl = true;
global.gameover = false;
global.alpha_gui = 0.5;
global.typ = false;
global.modoHardcore = "Aventura";
global.joystick_mode = 1;
global.control_mode = control_modes.joystick;
mute = "nada";
new_room = true;

#region background
//Escala del fondo
bgscale = 3;
__background_set( e__BG.XScale, 0, bgscale );
__background_set( e__BG.YScale, 0, bgscale );
__background_set( e__BG.XScale, 1, bgscale );
__background_set( e__BG.YScale, 1, bgscale );
__background_set( e__BG.XScale, 2, bgscale );
__background_set( e__BG.YScale, 2, bgscale );

///background propiedades

__background_set( e__BG.Alpha, 1, .5 );
__background_set( e__BG.XScale, 1, 1.5 );
__background_set( e__BG.YScale, 1, 1.5 );

__background_set( e__BG.Alpha, 2, .5 );
__background_set( e__BG.XScale, 2, 1.5 );
__background_set( e__BG.YScale, 2, 1.5 );
#endregion

//Crear menu pausa si no existe
if (!instance_exists(obj_menu_pausa))instance_create(x,y,obj_menu_pausa);

//Botones
hover_inicial = -1;
enum botones {
	//Botones menús
	resume,
	settings,
	home,
	left_tab,
	right_tab,
	pause,
	inventario,
	colonizar
}

#region materiales
enum materiales{
	coin,
	roca,
	hierro,
	oro,
	cristal
}
//*Recordemos que es más efectivo declarar los array del mayor al menor
materiales_array[materiales.cristal] = 0;
materiales_array[materiales.oro] = 0;
materiales_array[materiales.hierro] = 0;
materiales_array[materiales.roca] = 0;
materiales_array[materiales.coin] = 0;
#endregion

#region objetivos por niveles
	rm1 = ds_list_create();
	ds_list_add(rm1,"Despega!");
	ds_list_add(rm1,"Alcanza el planeta superior del mapa");
	ds_list_add(rm1,"Coloniza el planeta superior");
	
	rm2 = ds_list_create();
	ds_list_add(rm2,"Coloniza tres planetas");
	ds_list_add(rm2,"Alcanza el último planeta");
	ds_list_add(rm2,"Atraviesa el portal");
	
	rmp = ds_list_create();
	ds_list_add(rmp,"XXXXXXXXXXXXXXX");
	ds_list_add(rmp,"Explora un planeta de cada tipo");
	ds_list_add(rmp,"Derrota un planeta enemigo");
#endregion

//Notificaciones
notif_pos = 0.92;
notif_show = false;
notif_alfa = 0;
notif_active = 0;
notif_text = 0;
notif_done[0]= false;
notif_done[1]= false;
notif_done[2]= false;