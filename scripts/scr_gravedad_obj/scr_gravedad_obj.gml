/// @description scr_gravedad(planeta)
//argumento 0 es el planeta que atrae.
//Este script funciona igual que el de gravedad pero se ejecuta en el objeto que es atraido.

var gx,gy;
var planet = argument0;
var mass = planet.masa;

var dis = point_distance(x, y, planet.x, planet.y);  
if (dis < 5000 and dis != 0 and !planet.in_bg) {   //Solo calcular dentro de un rango  
	g = mass*phy_mass*800/power(dis,1.85);
	gdir = point_direction(x,y, planet.x, planet.y); 

	gx = lengthdir_x(g,gdir); 
	gy = lengthdir_y(g,gdir); 
    
	physics_apply_force(x,y,gx,gy);
}