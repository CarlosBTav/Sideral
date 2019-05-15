/// @description hovering()
/// @param device_num

if(argument_count>0)var device = argument[0]; //Podemos indicar que device(O dedo) queremos.Si no lo indicamos solo detectará el primer dedo que se ponga
else var device = 0;
//Mira si el ratón (o el dedo) está sobre algún botón y si es así devuelve la varibale identificativa de este

var hovered = collision_point(device_mouse_x_to_gui(device),device_mouse_y_to_gui(device),obj_gui_boton,false,true);

if (hovered != noone)return hovered.boton;
else return -1;