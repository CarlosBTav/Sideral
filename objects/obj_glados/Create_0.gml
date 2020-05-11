/// @description Escala background

depth=-999
randomize();

//Propiedades mundo;
//application_surface_enable(false); 
physics_world_update_speed (60);
display_set_gui_size(1280,720); //Actualmente usamos un tamaño fijo

///variables mundo
global.nave_exists = false; //Se actualiza desde la nave
global.controlling = obj_nave;
global.hasControl = true;
global.gameover = false;
global.alpha_gui = 0;
global.alpha_gui_to = global.alpha_gui;
global.text_showing = false;
global.modoHardcore = "Aventura";
global.joystick_mode = 1;
global.pause = false;
global.dinero = 0;
global.escudo_health = 100;
if(os_type = os_windows)global.control_mode = control_modes.botones; //Pongo el control con botones si estamos en PC para controlarlo mejor aquí
else global.control_mode = control_modes.joystick;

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

//Crear menus si no existen
if (!instance_exists(obj_menu_pausa))instance_create(x,y,obj_menu_pausa);
if(!instance_exists(obj_menu_tienda))instance_create(x,y,obj_menu_tienda);
//instance_create(0,0,obj_botones_control) DESUSO!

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
	colonizar
}


#region objetivos por niveles
	rm1 = ds_list_create();
	ds_list_add(rm1,"Despega!");
	ds_list_add(rm1,"Atraviesa el cúmulo de asteroides");
	ds_list_add(rm1,"Aterriza");
	
	rm2 = ds_list_create();
	ds_list_add(rm2,"Dispara para romper asteroides");
	ds_list_add(rm2,"Gana tu primera batalla");
	ds_list_add(rm2,"Llega al planeta superior");
	
	rmp = ds_list_create();
	ds_list_add(rmp,"XXXXXXXXXXXXXXX");
	ds_list_add(rmp,"Explora un planeta de cada tipo");
	ds_list_add(rmp,"Derrota un planeta enemigo");
#endregion

#region Music/sounds
audio_sound_gain(snd_music_1,0.5,0);
audio_play_sound(snd_music_1,1,1);

if(os_type = os_uwp){
	music = false; //desactivar música al empezar si estamos en el pc.
	audio_pause_sound (snd_music_1);
}
else music = true;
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