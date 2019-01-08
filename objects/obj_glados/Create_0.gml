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
mute = "nada";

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
	resume,
	settings,
	home,
	left_tab,
	right_tab,
	pause,
	inventario
}