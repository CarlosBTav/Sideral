/// @desc outside_view(distance) 
/// @arg distance Distancia fuera del borde que se quiere checkear

//Este script devuelve true si el objeto que lo llama está fuera del area de la cámara.
var dist = 0; //Distancia extra fuera del borde
if(argument_count>0)dist = argument[0];

if (collision_rectangle(global.cam_x - dist, global.cam_y - dist,global.cam_x + global.view_w +dist, global.cam_y + global.view_h +dist, id,false,false))return true;
else return false;