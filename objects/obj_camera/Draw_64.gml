/// @description Tinte sol

if (room != rm_menu){ //*1
	if (instance_exists(obj_sol)){
		var distancia_sol,alpha;
		near_sun = instance_nearest(x,y,obj_sol);
		distancia_sol = point_distance(x,y,near_sun.x,near_sun.y)
		if (distancia_sol < 5000){
		    alpha =min((1-(distancia_sol/ 5000)),0.5);
		    draw_set_color (c_red);
		    draw_set_alpha (alpha);
		    draw_rectangle(0,0,display_get_gui_width(),display_get_gui_height(),false);
		    draw_set_alpha(1);
		}
	}
}

draw_circle(x,y,100,false);
/*
Notas:
-1: No dibujamos el tinte en el menú