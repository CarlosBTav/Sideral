/// @description disparo_origen_lados(distance?,angle_offset?)
/// @arg distance?
/// @arg angle_offset?

//Input
if(argument_count>0)var distance = argument[0];
else var distance = sprite_width/3;

if(argument_count>1)var angle_offset = argument[1];
else var angle_offset = 25;

//Calculo
disparo_origen_x = x+lengthdir_x(distance,image_angle+(disparo_lado*angle_offset));
disparo_origen_y = y+lengthdir_y(distance,image_angle+(disparo_lado*angle_offset));

disparo_lado *=-1;//Cambiamos de donde será el próximo lado a disparar