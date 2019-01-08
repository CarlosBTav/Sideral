/// @description Destruir fuera de vista
//if(instance_exists(obj_nave))if (distance_to_object(obj_nave)>2000) instance_destroy();

if(instance_exists(obj_nave))if (distance_to_object(obj_nave)>5000) instance_destroy();

///orientación bala
phy_rotation = -point_direction(0, 0, phy_speed_x, phy_speed_y) +90; 

