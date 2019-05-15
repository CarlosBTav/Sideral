/// @description Planeta padre
if(attached != noone){
	planeta_padre = attached;
	dir = point_direction(attached.x,attached.y,x,y) //Las naves salen del planeta perpendicular a la superficie
}
alarm[2] = 20;
