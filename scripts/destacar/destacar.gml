/// @description destacar()
/// @arg x/obj
/// @arg y?
/// @arg GUI?default_true
/// @arg radio?
/// @arg radio_target?
/// @arg suavidad_reduccion_radio?
/// @arg acelerar?


var xx;
var yy;

#region Registrar coordenadas según el tipo de input
if(argument_count >1 and argument[1]!=0){
	xx = argument[0];
	yy = argument[1];
}
//Si solo introducimos un argumento entendemos que se trata de un objeto.
else {
	if(instance_exists(argument[0])){	
		if(argument[0].phy_active){
			xx = argument[0].phy_position_x;
			yy = argument[0].phy_position_y;
		}
		else{
			xx = argument[0].x;
			yy = argument[0].y;
		}
	}
	else {
		debug("!No se encuentra el objeto a destacar")
		return 0; //Para el script
	}
}
#endregion

with(instance_create(1,1,obj_efecto_destacar)){
	foco_x=xx;
	foco_y=yy;
	
	if(argument_count>2)gui=argument[2];
	else gui = true;
	
	if(argument_count>3)radio=argument[3];
	if(argument_count>4)radio_target=argument[4];
	if(argument_count>5)suavidad_reduccion_radio=argument[5];
	if(argument_count>6)acelerar=7;
	alfa_reduccion = 0.00001
}