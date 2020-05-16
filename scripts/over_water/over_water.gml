/// @desc Comprobar si en un punto de un planeta líquido hay líquido(En ese ángulo)
/// @arg x/angle
/// @arg y?
/// @arg planeta

var planeta=argument[2];

if(planeta.planeta_liquido){
	if(argument[1]=0)var point_dir=argument[0]-planeta.image_angle;
	else var point_dir = point_direction(planeta.x,planeta.y,argument[0],argument[1])-planeta.image_angle;

	for (var i = 0;i < planeta.terrenos_elevados;i++){
		if (cycle(point_dir) > planeta.pos_angle[i] and cycle(point_dir) < planeta.pos_angle[i]+planeta.land_size[i]){
			return false;
		}
	}
	return true;
}
else return false;