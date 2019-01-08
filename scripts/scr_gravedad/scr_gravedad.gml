/// @description scr_gravedad
//argumento 0 es el objeto al que se le aplica la gravedad
var gx,gy; // it's necessary to make these temp vars because GM code remembers them in the scope even if you go into "with" for other objects.
if (instance_exists(argument0)){
dis = point_distance(x, y, argument0.x, argument0.y);  

if (dis < 5000 and dis != 0) {   //Solo calcular dentro de un rango  

  //g = 9.8*masa/sqr(dis) -> No queda bien
   g = 5000*masa/power(dis,1.85); //Esta se disipa más lento y queda mejor
   gdir = point_direction(x,y, argument0.x, argument0.y); 

    gx = lengthdir_x(g,gdir); 
    gy = lengthdir_y(g,gdir); 
    
    with (argument0){
       physics_apply_force(x,y,-gx,-gy);
    }

}
}
