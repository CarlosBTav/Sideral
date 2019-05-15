/// @description 
//definir lista planetas
activado = false;
alarm [0] = 2//No se puede activar la pausa hasta un segundo de haber empezado el juego

///variables minimap
x_minimap = 1300;
y_minimap = 150;

x_minimap_original = 420;
y_minimap_original = 150;

separacion = 20; //separacion de la flecha indicadora de la pocision de la nave
signo = 1;

mouse_xinicial = 0;
mouse_yinicial = 0;
len = 0;
dir = 0;
swipe_speed = 0;
tiempo_pulsado = 1; //El tiempo empieza en 0 en vez de 1 para que no exista el posible problema de dividir entre 0
swipe_jump_spd = 15;

x_pausaStart = 0; //No deberia tener porque declararla pero por algún motivo da error si no lo hago (step linea 116)

///variables textos 

objectives_x = 1.51
map_x = 1.16

c_objectives = c_ltgray;
a_objectives = 0.3;

c_map = c_white;
a_map = 1;

enum pause_tabs{
	mapa,
	objetivos
}
pause_tab = pause_tabs.mapa;
x_offcam =1300;
x_pause = -x_offcam;

global.level = 0;
MouseXStart = 0;
MouseYStart = 0;
moviendo_mapa = false; //Se usa para bloquear el mov. horizontal mientras se mueve el mapa

///Tamaño room
pause_room_height = 720;
//pause_room_width = XXX No está en uso actualmente

global.lista_planetas = ds_list_create();
global.lista_lunas = ds_list_create();
global.lista_soles = ds_list_create();

#region objetivos
for(var i=0;i<3;i++){ //Declara las 3 variable para los 3 objetivos
	goal[i] = false; //false = no cumplido
	txt_percent[i] = 0;
	txt_alpha[i] = 1;
}
//altura de cada objetivo
hgt[0] = 2.5;
hgt[1] = 2;
hgt[2] = 1.72;
#endregion

//Para mover el fondo
bg_layer1 = layer_get_id("bg_stars_1");
bg_layer2 = layer_get_id("bg_stars_2");