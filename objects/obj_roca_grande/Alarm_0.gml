/// @description Crear fixture acorde a asteroides
fix = physics_fixture_create()
physics_fixture_set_polygon_shape(fix)
physics_fixture_set_density(fix,0.6);
switch(image_index){

    case (0):
        physics_fixture_add_point(fix,pos_x(12),pos_y(56));
        physics_fixture_add_point(fix,pos_x(54),pos_y(14));
        physics_fixture_add_point(fix,pos_x(120),pos_y(16));
        physics_fixture_add_point(fix,pos_x(188),pos_y(76));
        physics_fixture_add_point(fix,pos_x(188),pos_y(128));
        physics_fixture_add_point(fix,pos_x(128),pos_y(176));
        physics_fixture_add_point(fix,pos_x(76),pos_y(176));
        physics_fixture_add_point(fix,pos_x(16),pos_y(112));
      break;
    
    case (1):
        physics_fixture_add_point(fix,pos_x(120),pos_y(24));
        physics_fixture_add_point(fix,pos_x(176),pos_y(64));
        physics_fixture_add_point(fix,pos_x(184),pos_y(112));
        physics_fixture_add_point(fix,pos_x(128),pos_y(168));
        physics_fixture_add_point(fix,pos_x(40),pos_y(160));
        physics_fixture_add_point(fix,pos_x(24),pos_y(128));
        physics_fixture_add_point(fix,pos_x(28),pos_y(72));
        physics_fixture_add_point(fix,pos_x(46),pos_y(38));    
      break;

    case (2):
        physics_fixture_add_point(fix,pos_x(96),pos_y(16));
        physics_fixture_add_point(fix,pos_x(164),pos_y(40));
        physics_fixture_add_point(fix,pos_x(176),pos_y(96));
        physics_fixture_add_point(fix,pos_x(164),pos_y(144));
        physics_fixture_add_point(fix,pos_x(128),pos_y(172));
        physics_fixture_add_point(fix,pos_x(60),pos_y(164));
        physics_fixture_add_point(fix,pos_x(16),pos_y(116));
        physics_fixture_add_point(fix,pos_x(44),pos_y(52));    
      break;      
}
physics_fixture_bind(fix, id)
physics_fixture_delete(fix)

physic = true;

///Dar giro
phy_angular_velocity = random_range(5,30) * choose(+1,-1);
phy_speed_x = lengthdir_x (spd,dir);
phy_speed_y = lengthdir_y (spd,dir);

