/// @description Set up Camera

cam = view_camera[0];
//Variables mayormente usadas para acceder a ellas desde fuera en vez de recalcularlas
global.cam_x = 0;
global.cam_y = 0;
global.view_w = 0;
global.view_h = 0;

#region foco
//Foco define el objeto y foco_x e foco_y se usan para las coordenadas.Esto es porque no siempre vamos a 
//basar las coordenadas en un objeto.
//----------------------------
//foco=1->Coordenadas manuales.
//foco=noone ->No hay foco
//foco="numero"->objeto
//-----------------------------
foco = noone;
foco_x = -1;
foco_y = -1;
foco_after_pause=noone;
focox_after_pause=-1;
focoy_after_pause=-1;
#endregion

#region backgroun layers
bg_layer1 = layer_get_id("bg_stars_1");
bg_layer2 = layer_get_id("bg_stars_2");
bgid_layer1 = layer_background_get_id(bg_layer1);
bgid_layer2 = layer_background_get_id(bg_layer2);

layer_background_xscale(bgid_layer1,3);
layer_background_yscale(bgid_layer1,3);

layer_background_xscale(bgid_layer2,3);
layer_background_yscale(bgid_layer2,3);
#endregion

#region view/cameras/DESACTIVADO
/*
#region scaling según yoyogames
var base_w = 1280;
var base_h = 720;
var max_w = display_get_width();
var max_h = display_get_height();
var aspect = display_get_width() / display_get_height();
    // landscape
    var VIEW_HEIGHT = min(base_h, max_h);
    var VIEW_WIDTH = VIEW_HEIGHT * aspect;

camera_set_view_size(view_camera[0], floor(VIEW_WIDTH), floor(VIEW_HEIGHT))
view_wport[0] = max_w;
view_hport[0] = max_h;
surface_resize(application_surface, view_wport[0], view_hport[0]);
#endregion */

view_w = camera_get_view_width(cam);
view_h = camera_get_view_height(cam);

orig_xview_size = 1280*5.5;
orig_yview_size = 720*5.5;

//zoom (- = alejar; + = acercar)
zoom = 1;
target_zoom = 1;
zoom_spd_default = 77; //1=instantaneo.Para arriba = más progresivo.Guardamos el default para volver a él tras cambiarlo en cinemáticas u otros.
zoom_spd = zoom_spd_default;
zoom_max = .41;
zoom_min = .57;

cam_suavidad = 20;
barra_cinem_h = 0; //Barras negras cinemáticas

gui_w = display_get_gui_width();
gui_h = display_get_gui_height();

cam_x_set = .5; //Para controlar si queremos que la cámara quede más hacia un lado u otro[Valor entre 0-1]
cam_y_set = .56; //0.5 = Centrado.0 = cam atrasada abajo/derecha(Nave arriba-derecha) y 1 viceversa. 
cam_x_set_to = cam_x_set; //Como variable temporal para mover suavemente.
cam_y_set_to = cam_y_set;
cam_y_before_pause = 0; //Variable temporal para recordar el valor de cam_y_set cuando la cámara lo cambia para centrarlo al enfocar a otra cosa con el script pause.

//Pocisión Inicial de cámara(No es muy relativo)
if (instance_exists(foco)){ //Foco = Lo que sigue la cámara
	x = foco.x;
	y = foco.y;
}
else{
	x = room_width/2;
	y = room_height/1.3;
}
  
//v_angle = 0;
//cam_angle_suavidad = 5;

//debug cam
cam_debug_x = 0;
cam_debug_y = 0;
cam_debug_spd = 100
cam_debug_zoom = 1;
debug_cam = false;
debug_cam_advance_mode = true; 
alpha_before_pause = 1; //Recordatorio del alfa que habia tras volver de la pausa
#endregion

deactivate_pausa = false; //Cuando está activo quiere decir que se prepare para desactivar la pausa(Ejemplo cuando la cámara se centre en la nave)

//Screenshake*
shake_length = 0;
shake_magnitude = 100;
shake_level = 0;
//buff = 32; //De "buffer"*

//Notas*
/*
-Para el zoom he usado este tutorial: https://youtu.be/t8D5WAECKAI
 Y para el manejo de la cámara en general este de Shaun Spalding: https://youtu.be/YbppozAV1Q8
 
-(Es un espacio extra que se deja en los bordes de la room en vez de pegarse a ellos para que cuando haya un shake en los bordes de la pantalla
 no se vea fuera de la room, pero para mi juego de momento no es necesario)
*/