/// @description rotación y destruir si fuera de vista

phy_rotation = -point_direction(0, 0, phy_speed_x, phy_speed_y);

if (outside_view(5000)) {
  //  instance_destroy();
}

///particula x and y
part_type_orientation(part, 0, 359, 0, 20, 1);
part_emitter_region(part_cometa,cometa_emitter, x - 25, x + 25, y - 25, y + 25, ps_shape_ellipse, ps_distr_linear) 

