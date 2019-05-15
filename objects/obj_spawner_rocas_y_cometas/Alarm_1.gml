/// @description Spawn asteroides

alarm[1] = room_speed * tiempo_spawn_asteroides;

//update variables
view_w = camera_get_view_width(cam);
view_h = camera_get_view_height(cam);
view_x = camera_get_view_x(cam);
view_y = camera_get_view_y(cam);

//Elegir zona de spawneo
dir = -angle_size + random (angle_size*2);

switch(irandom(3)){
	case 0: //vertical izq
	    xx =  view_x - dis;
	    yy =  view_y - dis + random(view_h+(dis*2));
	    //Aquí la dirección se queda igual
		break;
	case 1: //vertical der
	    xx = view_x + view_w + dis;
	    yy = view_y - dis + random(view_h+(dis*2));
	    dir += 180;
		break;
	case 2: //horizontal arriba
	    xx = view_x - dis + random(view_w+(dis*2));
	    yy = view_y - dis;
	    dir += -90;
		break;
	case 3: //horizontal abajo
		xx = view_x - dis + random(view_w+(dis*2));
	    yy = view_y + view_h + dis;
	    dir = +90;
		break;
}

rocas = obj_roca;
if (irandom(8) = 5) rocas = obj_roca_grande;

spd = random_range(4,10);

for (var i = 0; i < irandom_range(6,12);i++){
	asteroide = instance_create_layer(xx + (random(radio_area_spawn)*choose(1,-1)),yy + (random(radio_area_spawn)*choose(1,-1)),"rocas",rocas);
	asteroide.dir = dir;
	asteroide.spd = spd;
}