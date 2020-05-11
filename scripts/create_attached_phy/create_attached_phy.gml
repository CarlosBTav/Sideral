/// @description create_attached_phy(obj,cantidad,scale);
/// Crea un objeto atado al planeta mediante una lista.
/// @param obj
/// @param cantidad
/// @param scale?
var scale;

//variables
var obj = argument[0];
var cantidad = argument[1];
if(argument_count > 2)scale = argument[2];
else scale = 1;


//Calculamos la pocision antes para crear el objeto en su pocision definitiva y luego atarlo con un joint al planeta.
var v_dist=offsetDist;
if(planeta_liquido)v_dist +=50;
var pos_angle =random(360);
var xx = x + lengthdir_x(v_dist+30,pos_angle+image_angle); //El offset que sumamos deberia depender de cada objeto pero no lo puedo acceder antes de crearlo.
var yy = y + lengthdir_y(v_dist+30,pos_angle+image_angle);

repeat(cantidad){
	with(instance_create_depth(xx,yy,depth+1,obj)){
		planeta_padre=other.id;
		planeta_x=other.x;
		planeta_y=other.y;
		
		image_xscale=3;
		image_yscale=2;
		
	    var angle = point_direction (xx,yy,planeta_padre.x,planeta_padre.y);
	    image_angle = angle+90;
		
		event_perform(ev_alarm,0)
	}
}