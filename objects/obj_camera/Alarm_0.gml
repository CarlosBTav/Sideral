/// @description deactivate draw ratio
//Distancia entre la cámara y el punto más lejos de la pantalla = 4250~ usaremos al menos 4500
alarm[0] = 10;
var d = 80; //Distancia desde los bordes en la que se permite dibujar.

/*
//Desactivar zona fuera de vista
instance_deactivate_region((x-view_w_half) - d, (y-view_h_half) - d,view_w + (d*2), view_h + (d*2), false, true);
instance_activate_region((x-view_w_half) - d, (y-view_h_half) - d,view_w + (d*2), view_h + (d*2), true);

//Activar area inicial donde están todos los objetos que no deben desactivarse
instance_activate_region(0,0,1300,800, true); //*Esta parte deberia sustituirse por alguna clase de lista 
instance_activate_layer("control_layer");
instance_activate_object(obj_transition);
instance_activate_object(obj_nave);
*/