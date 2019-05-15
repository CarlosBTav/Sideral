/// @description attacheds pocisionamiento
var i;

for (i=0; i < montesf;i+=1){
    attached_step_phy(montef[i],pos_angularf[i],true);
}
for (i=0; i < volcanes;i+=1){
    attached_step_phy(montef[i],pos_angularf[i],false,offsetDist);
}
for (i=0; i < edificios;i+=1){
    attached_step_phy(edificio[i],edificio_pos_angular[i],false);
    edificio[i].image_blend = make_colour_rgb (250,110,110);
}

///indicador planetas
scr_indicador_planeta();

#region gravedad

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

if (instance_exists(obj_nave)){
	scr_gravedad(obj_nave);
}

if (tipo_planeta = planetas.enemigo and escudo = true)masa = 500; //escudo funciona en el spawner por lo cual no se puede acceder desde aqui.Arreglar
#endregion

///Invisible si fuera de vista (Hacer en cámara)
//Solo se dibujan los planetas dentro de la vista + margen seguridad.
d = 1000;
if (collision_rectangle(__view_get( e__VW.XView, 0 )-d, __view_get( e__VW.YView, 0 )-d, __view_get( e__VW.XView, 0 ) + __view_get( e__VW.WView, 0 )+d, __view_get( e__VW.YView, 0 ) + __view_get( e__VW.HView, 0 ) +d,id,false,false))visible = true;
else visible = false;


///sparkles particles
if(tipo_planeta=planetas.lava){
    repeat(3){
    var angle = random(360);
    var xx,yy;
    
    xx = x+lengthdir_x(radioDist+35,angle);
    yy = y+lengthdir_y(radioDist+35,angle);
    
    part_type_direction(part_lava_sparkles,angle,angle,0,20);
    part_emitter_region(part_sys_lava_sparkles,part_emit_lava_sparkles,xx,xx,yy,yy,ps_shape_ellipse,ps_distr_linear);
    part_emitter_burst(part_sys_lava_sparkles,part_emit_lava_sparkles,part_lava_sparkles,1)
    }
}

