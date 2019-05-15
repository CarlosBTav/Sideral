/// @description Set up Camera
cam = view_camera[0];
foco = noone;

bg_layer1 = layer_get_id("bg_stars_1");
bg_layer2 = layer_get_id("bg_stars_2");
bgid_layer1 = layer_background_get_id(bg_layer1);
bgid_layer2 = layer_background_get_id(bg_layer2);

layer_background_xscale(bgid_layer1,3);
layer_background_yscale(bgid_layer1,3);

layer_background_xscale(bgid_layer2,3);
layer_background_yscale(bgid_layer2,3);

#region view/cameras
view_w = camera_get_view_width(cam);
view_h = camera_get_view_height(cam);
view_w_half = camera_get_view_width(cam)/2;
view_h_half = camera_get_view_height(cam)/2;

orig_xview_size = 1280*5.5;
orig_yview_size = 720*5.5;
zoom = 1;
target_zoom = 1;
zoom_spd = 0.013;
zoom_smoothness = 1;
cam_suavidad = 1;

if (instance_exists(foco)){
	x = foco.x;
	y = foco.y;
}
else{
	x = room_width/2;
	y = room_height/2;
}
  
v_angle = 0;
cam_angle_suavidad = 5;

//zoom (- = alejar; + = acercar)
zoom_max = .41;
zoom_min = .57;
viewcerca_player = .4;

//debug cam
cam_debug_x = 0;
cam_debug_y = 0;
cam_debug_spd = 30;
#endregion

//Screenshake*
shake_length = 0;
shake_magnitude = 0;
shake_remain = 0;
//buff = 32; //De "buffer"*

//Notas*
/*
-Para el zoom he usado este tutorial: https://youtu.be/t8D5WAECKAI
 Y para el manejo de la cámara en general este de Shaun Spalding: https://youtu.be/YbppozAV1Q8
 
-(Es un espacio extra que se deja en los bordes de la room en vez de pegarse a ellos para que cuando haya un shake en los bordes de la pantalla
 no se vea fuera de la room, pero para mi juego de momento no es necesario)
*/