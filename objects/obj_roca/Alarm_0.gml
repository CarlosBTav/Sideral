/// @description Crear fixture acorde a asteroides
fix = physics_fixture_create()
physics_fixture_set_polygon_shape(fix)
physics_fixture_set_density(fix,0.6);
switch(image_index){

    case (0):
        physics_fixture_add_point(fix,pos_x(24),pos_y(8));
        physics_fixture_add_point(fix,pos_x(56),pos_y(8));
        physics_fixture_add_point(fix,pos_x(72),pos_y(16));
        physics_fixture_add_point(fix,pos_x(84),pos_y(44));
        physics_fixture_add_point(fix,pos_x(72),pos_y(76));
        physics_fixture_add_point(fix,pos_x(56),pos_y(76));
        physics_fixture_add_point(fix,pos_x(24),pos_y(64));
        physics_fixture_add_point(fix,pos_x(8),pos_y(32));
      break;
    
    case (1):
        physics_fixture_add_point(fix,pos_x(30),pos_y(10));
        physics_fixture_add_point(fix,pos_x(76),pos_y(10));
        physics_fixture_add_point(fix,pos_x(92),pos_y(40));
        physics_fixture_add_point(fix,pos_x(84),pos_y(56));
        physics_fixture_add_point(fix,pos_x(50),pos_y(76));
        physics_fixture_add_point(fix,pos_x(40),pos_y(76));
        physics_fixture_add_point(fix,pos_x(26),pos_y(70));
        physics_fixture_add_point(fix,pos_x(4),pos_y(32));    
      break;
    case (2):
        physics_fixture_add_point(fix,pos_x(8),pos_y(18));
        physics_fixture_add_point(fix,pos_x(24),pos_y(6));
        physics_fixture_add_point(fix,pos_x(64),pos_y(18));
        physics_fixture_add_point(fix,pos_x(70),pos_y(30));
        physics_fixture_add_point(fix,pos_x(24),pos_y(74));
        physics_fixture_add_point(fix,pos_x(8),pos_y(60)); 
      break;      
}
physics_fixture_bind(fix, id)
physics_fixture_delete(fix)

physic = true;

///Dar giro y velocidad
phy_angular_velocity = 80 * choose(+1,-1);
phy_speed_x = lengthdir_x (spd,dir);
phy_speed_y = lengthdir_y (spd,dir);