/// @description Crear fixture acorde al volcan
var fix2 = physics_fixture_create()
physics_fixture_set_polygon_shape(fix2)
switch(image_index){
    case (0):
        physics_fixture_add_point(fix2,pos_x(128),pos_y(16));
        physics_fixture_add_point(fix2,pos_x(176),pos_y(16));
        physics_fixture_add_point(fix2,pos_x(224),pos_y(160));
        physics_fixture_add_point(fix2,pos_x(24),pos_y(160));
        break;
    case (1):
        physics_fixture_add_point(fix2,pos_x(140),pos_y(104));
        physics_fixture_add_point(fix2,pos_x(184),pos_y(160));
        physics_fixture_add_point(fix2,pos_x(88),pos_y(160));
        break;
    
}
physics_fixture_set_friction(fix2,5) //No sirve porque la friccion no funciona porque estamos moviendo el monte mediante x e y no mediante un mov. continuo,por lo que no detecta movimiento de roce los obj fisicos
physics_fixture_bind(fix2, id)
physics_fixture_delete(fix2)

