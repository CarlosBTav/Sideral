/// @description 

if(planeta_padre.in_bg){
	phy_active=false;
	depth = approach(depth,805,20); //Atrás de las nebulosas
}
else {
	depth = approach(depth,layer_get_depth("planetas")+5,15);
	phy_active=true;
}

if(desaparecer){
	physics_joint_delete(joint); //Eliminamos la unión al planeta
	if(point_distance(phy_position_x,phy_position_y,planeta_padre.x,planeta_padre.y)<100)instance_destroy();
	phy_position_x = approach(phy_position_x,planeta_padre.x,3);
	phy_position_y = approach(phy_position_y,planeta_padre.y,3);
}