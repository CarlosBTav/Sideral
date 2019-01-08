/// @description Spawn cometa
//Volver a llamar alarma
if (global.modoHardcore = "ON") alarm[0] = room_speed * (tiempo_spawn_cometa-random(10))/2;
else alarm[0] = room_speed * (tiempo_spawn_cometa-random(10));

//actualizar variables
view_w = camera_get_view_width(cam);
view_h = camera_get_view_height(cam);
view_x = camera_get_view_x(cam);
view_y = camera_get_view_y(cam);

//Crear oportunidad de que el cometa spawnee
if (random(100) <= spawn_chance_comet) instance_create(view_x -dis_cometa +random(view_w+(dis*2)),view_y-dis_cometa,obj_cometa);