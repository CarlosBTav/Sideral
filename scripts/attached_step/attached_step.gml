/// @description attached_step(obj_attach,colored_bool,distance);
/// @param obj_attach
/// @param colored_bool
/// @param distance
//run inside planet for attached obj_attachects
//Si no se está pasando la "i" al script es que hay algún "var i" por el codigo del objeto
//Es por eso que he cambiado la "i" por "quant", que solo lo voy a usar para este codigo

var colored,distance;

//Input
    obj_attach = ds_list_find_value(lista[argument[0]],quant);
    
    if (argument_count > 1) colored = argument[1];
    else colored = false;
    
    if (argument_count > 2) distance = argument[2];
    else distance = offsetDist;
	
	if(planeta_liquido)distance +=50;

//step
if (instance_exists(obj_attach) and obj_attach != undefined){
    obj_attach.x = x + lengthdir_x(distance,obj_attach.pos_angular + image_angle);
    obj_attach.y = y + lengthdir_y(distance,obj_attach.pos_angular + image_angle);
    angle = point_direction (x,y,obj_attach.x,obj_attach.y);
    obj_attach.image_angle = angle + angulo;
    if (colored = true)obj_attach.image_blend = col;
	
	//Control in_bg
	if(phy_active = false)obj_attach.depth = 805;
	else obj_attach.depth = depth+4;
   
   #region Otro método pero que no funciona
   /*
    if (instance_exists(obj_attach)){
        x = father.x + lengthdir_x(father.radioDist,pos_angular+image_angle);
        y = father.y + lengthdir_y(father.radioDist,pos_angular+image_angle);
        angle = point_direction (father.x,father.y,x,y);
        image_angle = angle + father.angulo;
        if (colored = true)obj_attach.image_blend = col;
    }
    */
	#endregion
}
