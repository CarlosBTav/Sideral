/// @description orbitar planeta
if (orbitando = true){
phy_position_x = attached.x + lengthdir_x(offsetDist,angulo + attached.image_angle*vtraslacion);
phy_position_y = attached.y + lengthdir_y(offsetDist,angulo + attached.image_angle*vtraslacion);
image_angle += vrotacion;
}


