/// @description attached_step_phy(obj,pos_ang,col_bool,dist);
/// @param obj
/// @param pos_ang
/// @param col_bool
/// @param dist
//run inside planet for attached objects
var dist,attach,pos_ang,colored;

attach = argument[0];
pos_ang = argument[1];
colored = argument[2];
if (argument_count>3)dist = argument[3]
else dist = offsetDist;

if(planeta_liquido)dist +=50;

if (instance_exists(attach)){ 
    attach.phy_position_x = x + lengthdir_x(dist,pos_ang+image_angle);
    attach.phy_position_y = y + lengthdir_y(dist,pos_ang+image_angle);
    angle = point_direction (x,y,attach.x,attach.y);
    attach.phy_rotation = -angle - angulo;
    if (colored = true)attach.image_blend = col;
}
