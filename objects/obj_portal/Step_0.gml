/// @description ?

if (active){
	if(instance_exists(obj_nave))scr_gravedad(obj_nave);
	
	if(rot_spd > 1)rot_spd -=0.3;
	image_angle -= rot_spd;
		
	if(image_xscale >= 1)estado = portal_estados.static;
	
	if(image_alpha<1)image_alpha +=0.08;

	//trancision
	if(instance_exists(obj_nave)and point_distance(x,y,obj_nave.phy_position_x,obj_nave.phy_position_y)<100){
		estado = portal_estados.closing;
		
		//Pasar de nivel
		if(room_next(room)!=rm_pause)transition(trans_mode.next); //Si es la última habitación repítela(Si es la procedural será distinta)
		else transition(trans_mode.restart);
	
		obj_camera.foco = other;
		global.hasControl = false;
		screenshake(10,1);
	
		//aumentar la gravedad y disminuir alpha poco a poco
		masa = 20000;
		obj_nave.image_alpha-=0.03;
	}
	
	image_xscale += 0.025*(estado-1);
	image_xscale = clamp(image_xscale,0,1);
	image_yscale = image_xscale;
	if(image_xscale != 0 and image_xscale != 1)rot_spd = 15;

	#region gravedad para rocas
	var ls_gravedad = ds_list_create();
	var _num = collision_circle_list(x,y,2000,obj_padre_rocas,false,true,ls_gravedad,false)
	if _num > 0
	    {
	    for (var i = 0; i < _num; ++i;)
	        {
	        if((ls_gravedad[| i]).physic)scr_gravedad(ls_gravedad[| i]);
			if(point_distance(x,y,ls_gravedad[| i].x,ls_gravedad[| i].y)<100)with((ls_gravedad[| i]))instance_destroy();
	        }
	    }
	ds_list_destroy(ls_gravedad);
	#endregion
}