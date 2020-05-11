/// @description attach_to_planet(parent_attached,phy,pos_ang,dist);
/// @param parent_attached
/// @param is_physics?
/// @param pos_ang
/// @param dist
//run inside the object wich is attached to the planet

var dist,attach,pos_ang,phy;

attach = argument[0];
if(argument[1] = true)phy = true;
else phy = false;
pos_ang = argument[2];
if (argument_count>3)dist = argument[3]
else dist = attach.radioDist;

if(attach.planeta_liquido)dist +=50;

if(phy){
	phy_position_x = attach.x + lengthdir_x(dist,pos_ang+attach.image_angle);
	phy_position_y = attach.y + lengthdir_y(dist,pos_ang+attach.image_angle);
	angle = point_direction (x,y,attach.x,attach.y);
	phy_rotation = -angle -90;
}
else{
	x = attach.x + lengthdir_x(dist,pos_ang+attach.image_angle);
	y = attach.y + lengthdir_y(dist,pos_ang+attach.image_angle);
	angle = point_direction (x,y,attach.x,attach.y);
	image_angle = -angle +90;
}

