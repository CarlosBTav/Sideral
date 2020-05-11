  /// @description Crear fixture acorde atada al planeta
//Se llama desde el script de creación para no tener que esperar
var fix = physics_fixture_create()

physics_fixture_set_box_shape(fix,sprite_width/2,sprite_height/2);
physics_fixture_set_density(fix,1)
physics_fixture_set_kinematic(fix)

physics_fixture_bind(fix, id);
physics_fixture_delete(fix);

if(planeta_padre != noone)joint=physics_joint_revolute_create(id,planeta_padre,x,y,0,0,true,0,0,false,false);
