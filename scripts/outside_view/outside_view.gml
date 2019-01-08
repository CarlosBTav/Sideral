/// @desc outside_view(distance) 
/// @arg distance Distancia fuera del borde que se quiere checkear

//Este script devuelve true si el objeto que lo llama está fuera del area de la cámara.
var dist = 0; //Distancia extra fuera del borde
if(argument_count>0)dist = argument[0];

if (collision_rectangle((x-obj_camera.view_w_half) - dist, (y-obj_camera.view_h_half) - dist,obj_camera.view_w + (dist*2), obj_camera.view_h + (dist*2), id,false,false))return true;
else return false;