/// dif_angulo(x1,y1,x2,y2)
/// @param x1
/// @param y1
/// @param x2
/// @param y2

var vector,diferencia;

vector = point_direction(argument[0],argument[1],argument[2],argument[3])
diferencia = angle_difference(image_angle,vector)
return diferencia; //Positivo es sentido contrareloj y negativo sentido reloj

/*
Este script es distinto al de angle difference en que lo agiliza un poco simplemente
*/