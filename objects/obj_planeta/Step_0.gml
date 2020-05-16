// @description attacheds pocisionamiento
  
#region Deactivate physics if in bg

if(tipo_planeta = planetas.enemigo and spawner.diplomacia = diplomacias.guerra)in_bg = true;	
else in_bg = false;

if(in_bg){
	phy_active = false;
	
	depth = approach(depth,800,20); //Atrás de las nebulosas
	
	with(instance_nearest(x,y,obj_draw_Back5)){
		alpha = approach(alpha,.2,0.2);
		depth = approach(depth,805,10);
	}
}
else {
	phy_active = true;
	depth = approach(depth,layer_get_depth("planetas"),15);
	
	with(instance_nearest(x,y,obj_draw_Back5)){
		alpha = approach(alpha,1,0.2);
		depth = approach(depth,layer_get_depth("bg_planetas"),10);
	}
}
#endregion  
  
#region Update Attacheds
var i;

#region montes
for (i=0; i < montesf;i+=1){
    attached_step_phy(montef[i],pos_angularf[i],true);
}
#endregion
#region volcanes
for (i=0; i < volcanes;i+=1){
    attached_step_phy(montef[i],pos_angularf[i],false,offsetDist);
}
#endregion
#region edificios
for (i=0; i < edificios;i+=1){
    attached_step_phy(edificio[i],edificio_pos_angular[i],false);
    edificio[i].image_blend = make_colour_rgb (250,110,110);
	if(in_bg){
		edificio[i].depth = 805;
		edificio[i].phy_active= false;
	}
	else{
		edificio[i].depth = depth+5;
		edificio[i].phy_active= true;	
	}
}
#endregion

for (i=0; i < montesf;i+=1){
    attached_step_phy(montef[i],pos_angularf[i],true);
}

#endregion

#region gravedad
//La gravedad es aplicada individualmente a cada objeto. Hacemos una lista para cada tipo de objeto atraido.
if(phy_active == true){
	var ls_gravedad = ds_list_create();
	var _num = collision_circle_list(x,y,radioDist+2000,obj_padre_rocas,false,true,ls_gravedad,false)
	if _num > 0
	    {
	    for (var i = 0; i < _num; ++i;)
	        {
	        if((ls_gravedad[| i]).physic)scr_gravedad(ls_gravedad[| i]);
	        }
	    }
	ds_list_destroy(ls_gravedad);

	var ls_gravedad = ds_list_create();
	var _num = collision_circle_list(x,y,radioDist+2000,obj_luna,false,true,ls_gravedad,false)
	if _num > 0
	    {
	    for (var i = 0; i < _num; ++i;)
	        {
	        if((ls_gravedad[| i]).orbitando = false)scr_gravedad(ls_gravedad[| i]);
	        }
	    }
	ds_list_destroy(ls_gravedad);

	if (tipo_planeta = planetas.enemigo and escudo = true)masa = 500; //escudo funciona en el spawner por lo cual no se puede acceder desde aqui.Arreglar
}
#endregion

scr_indicador_planeta(); //indicador planetas

///Invisible si fuera de vista (Cambiar a cámara)
//Solo se dibujan los planetas dentro de la vista + margen seguridad.
d = 1000;
if (collision_rectangle(__view_get( e__VW.XView, 0 )-d, __view_get( e__VW.YView, 0 )-d, __view_get( e__VW.XView, 0 ) + __view_get( e__VW.WView, 0 )+d, __view_get( e__VW.YView, 0 ) + __view_get( e__VW.HView, 0 ) +d,id,false,false))visible = true;
else visible = false;


#region particles sparkles lava
if(tipo_planeta=planetas.lava){
    repeat(3){
    do{
		var angle = random(360);
	}until(over_water(angle,0,id));
	var xx,yy;
    
    xx = x+lengthdir_x(radioDist+35,angle);
    yy = y+lengthdir_y(radioDist+35,angle);
    
    part_type_direction(part_lava_sparkles,angle,angle,0,20);
    part_emitter_region(part_sys_lava_sparkles,part_emit_lava_sparkles,xx,xx,yy,yy,ps_shape_ellipse,ps_distr_linear);
    part_emitter_burst(part_sys_lava_sparkles,part_emit_lava_sparkles,part_lava_sparkles,1)
    }
}
#endregion
