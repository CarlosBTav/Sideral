/// @description scr_indicador_planeta
if (instance_exists(obj_nave) and global.controlling = obj_nave and instance_exists(obj_camera)){
    var disPlaneta = point_distance(x,y,obj_nave.x,obj_nave.y);
    var alcancev = 8000;

	var view_w = global.view_w;
	var view_h = global.view_h;
	var view_x = obj_camera.x - view_w*obj_camera.cam_x_set;
	var view_y = obj_camera.y - view_h*obj_camera.cam_y_set;

    ////////////////
    if (disPlaneta < alcancev && indicadorExists = 0){
        indicador = instance_create_depth(x,y,-100,obj_indicador_planetas);
        indicador.image_alpha = .5;
        indicadorExists = 1;
        if (tipo_planeta = planetas.enemigo) indicador.image_blend = c_red;
        else indicador.image_blend = c_white;
    }
    //eliminar indicador cuando se vea el planeta o cuando esté muy lejos
    //if ((x>=__view_get( e__VW.XView, 0 ) && x < __view_get( e__VW.XView, 0 )+__view_get( e__VW.WView, 0 ) && y >= __view_get( e__VW.YView, 0 ) && y < __view_get( e__VW.YView, 0 )+__view_get( e__VW.HView, 0 ) && indicadorExists) or (disPlaneta > alcancev && indicadorExists)){
    if (indicadorExists){
		if (collision_rectangle(view_x,view_y,view_x+view_w,view_y+view_h,id,false,false) or disPlaneta > alcancev){
			with (indicador)instance_destroy();
	        indicadorExists = 0;
	    }
	}
    //pocisón indicador y tamaño
    if (indicadorExists = 1){
        indicador.image_alpha = .5;
        //tamaño
		indicador.image_xscale = 0.2+(1-(disPlaneta/alcancev))*3; //Minimo será 0.2, máximo 3
		indicador.image_yscale = indicador.image_xscale;
		
        //Indicador Arriba/abajo
        if(x > view_x && x < (view_x + view_w)){
            indicador.x=x;
            if (y < view_y){
                indicador.y=view_y+10;
                indicador.image_angle = 0;
            }    
            else {
                indicador.y= view_y + view_h -10;
                indicador.image_angle = 180;
            }
        }
        //Indicador Izq./derech.
        else if(y > __view_get( e__VW.YView, 0 ) && y < __view_get( e__VW.YView, 0 )+__view_get( e__VW.HView, 0 )){
            indicador.y=y;        
            if (x < __view_get( e__VW.XView, 0 )){
                indicador.x=__view_get( e__VW.XView, 0 )+10;
                indicador.image_angle = 90;
            }
            else {
                indicador.x=__view_get( e__VW.XView, 0 )+__view_get( e__VW.WView, 0 )-10;
                indicador.image_angle = -90;
            }
        }
        //indicador Esquina
        else{
            if (x<__view_get( e__VW.XView, 0 ) && y<__view_get( e__VW.YView, 0 )) {
                indicador.x = __view_get( e__VW.XView, 0 ) + 10;
                indicador.y = __view_get( e__VW.YView, 0 ) + 10;
                indicador.image_angle = 45;
            }
            else if (x>__view_get( e__VW.XView, 0 ) && y<__view_get( e__VW.YView, 0 )){
                indicador.x = __view_get( e__VW.XView, 0 ) + __view_get( e__VW.WView, 0 ) - 10;
                indicador.y = __view_get( e__VW.YView, 0 ) + 10;
                indicador.image_angle = -45;
            }
            else if (x<__view_get( e__VW.XView, 0 ) && y>__view_get( e__VW.YView, 0 )){
                indicador.x = __view_get( e__VW.XView, 0 ) + 10;
                indicador.y = __view_get( e__VW.YView, 0 ) + __view_get( e__VW.HView, 0 ) - 10;
                indicador.image_angle = +135;
            }
            else{
                indicador.x = __view_get( e__VW.XView, 0 ) + __view_get( e__VW.WView, 0 ) - 10;
                indicador.y = __view_get( e__VW.YView, 0 ) + __view_get( e__VW.HView, 0 ) - 10;
                indicador.image_angle = -135;
            } 
            
        }
    }
}
else if (instance_exists (obj_indicador_planetas)){ 
    with (obj_indicador_planetas) image_alpha = 0;
}
