/// @description Crear fixture acorde a la montaña
var fix2 = physics_fixture_create()
physics_fixture_set_polygon_shape(fix2)
switch(image_index){

    case (0):
        physics_fixture_add_point(fix2,0,-sprite_height);
        physics_fixture_add_point(fix2,(-abs(sprite_width)/2) + (abs(sprite_width)/1.17),0);
        physics_fixture_add_point(fix2,(-abs(sprite_width)/2) + (abs(sprite_width)/9.125),0);
        break;

    case(1): 
        physics_fixture_add_point(fix2,0,-sprite_height);
        physics_fixture_add_point(fix2,+abs(sprite_width)/2,0);
        physics_fixture_add_point(fix2,-abs(sprite_width)/2,0);
        break;
        
    case(2):
        physics_fixture_add_point(fix2,(-abs(sprite_width)/2) + (abs(sprite_width)/2.28),-sprite_height+sprite_height/3.214);
        physics_fixture_add_point(fix2,(-abs(sprite_width)/2) + (abs(sprite_width)/1.4),0);
        physics_fixture_add_point(fix2,(-abs(sprite_width)/2) + (abs(sprite_width)/4.3),0);
        break;
        
    case(3):
        physics_fixture_add_point(fix2,(-abs(sprite_width)/2) + (abs(sprite_width)/4),-sprite_height+sprite_height/2.5);
        physics_fixture_add_point(fix2,(-abs(sprite_width)/2) + (abs(sprite_width)/1.4),-sprite_height+sprite_height/2.5);
        physics_fixture_add_point(fix2,+abs(sprite_width)/2,0);
        physics_fixture_add_point(fix2,-abs(sprite_width)/2.2,0);
        break;
}
physics_fixture_bind(fix2, id)
physics_fixture_delete(fix2)

