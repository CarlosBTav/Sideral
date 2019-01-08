/// @description variables iniciales

//application_surface_enable(false);   //Mejorar rendimiento(?) pero no se puede usar la foto del menú de pausa
//yA ESTÁ LLAMADA ESa función desde la nave pero no se si habrá que activarla al principio del todo ummm

///variables camara
var camera = instance_create(x,y,obj_camera);
camera.foco = id;

x = room_width/2;
y = -room_height*1.5;
xTo = x;
yTo = y;
cam_suavidad = 40;
cam_spd = 0;
cam_spd_target = 30;

next = false;
creditos = false;
skip = false;
alpha_titulo = 0; //Para el título en evento draw
alpha_start = 0;
alpha_spd = 0.01;

title_offset_amount = 500; //La distancia que sube el título
start_pulsado= false;
tiempo_pulsado = 0;
cinematica = true;
scale_boton = 4;

//background
movx_bg = room_width/2;
movy_bg = room_height/2;

cam = view_camera[0];

view_w_half = camera_get_view_width(cam)/2;
view_h_half = camera_get_view_height(cam)/2;

//alarmas
alarm[0] = room_speed * 2.5; //Cometa cruzando pantalla
