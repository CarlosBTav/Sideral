/// @description hovering()
//Mira si el ratón (o el dedo) está sobre algún botón y si es así devuelve la varibale identificativa de este
var hovered;

hovered = collision_point(device_mouse_x_to_gui(0),device_mouse_y_to_gui(0),obj_gui_boton,false,true);

if (hovered != noone)return hovered.boton;
else return -1;