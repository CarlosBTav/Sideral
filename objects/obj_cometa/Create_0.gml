var scale = 1.5;
var impulso = 120000;
image_xscale = scale;
image_yscale = scale;

var cam = view_camera[0];
var view_x = camera_get_view_x(cam);
var view_y = camera_get_view_y(cam);
var view_w = camera_get_view_width(cam);
var view_h = camera_get_view_height(cam);

dir = point_direction(x,y,view_x+view_w/2+((random(view_w/10)*choose(1,-1))),view_y+view_h/2-random(view_h/4));
physics_apply_impulse(x,y,lengthdir_x(impulso,dir),lengthdir_y(impulso,dir));

///particulas
//crear sistema particulas
part_cometa = part_system_create()
part_system_depth(part_cometa,-60);

//crear particula cometa
part = part_type_create()
part_type_shape(part,pt_shape_disk);
part_type_blend(part,0);
part_type_alpha3(part,0.25,0.8,0);
part_type_colour2(part,c_white,c_blue);
part_type_life(part,30,130);
part_type_size(part,.3,.4, -0.005, 0.05);

//llamar particulas en emisor
cometa_emitter = part_emitter_create(part_cometa)
part_emitter_stream(part_cometa,cometa_emitter,part,1);

