/// @description scr_gravedad
//argumento 0 es el objeto al que se le aplica la gravedad
var gx,gy; // it's necessary to make these temp vars because GM code remembers them in the scope even if you go into "with" for other objects.
var obj = argument0;
var mass = obj.phy_mass;

dis = point_distance(x, y, obj.x, obj.y);  
//if(mass > 0){
if (dis < 5000 and dis != 0) {   //Solo calcular dentro de un rango  

	//g = 5000*masa/sqr(dis) -> No queda bien
	g = mass*masa*800/power(dis,1.85); //Esta se disipa más lento y queda mejor
	gdir = point_direction(x,y, obj.x, obj.y); 

	gx = lengthdir_x(g,gdir); 
	gy = lengthdir_y(g,gdir); 
    
	with (obj){
	    physics_apply_force(x,y,-gx,-gy);
	}

}
//}