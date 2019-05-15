if(instance_exists(obj_nave))scr_gravedad(obj_nave);

//gravedad rocas
var ls_gravedad = ds_list_create();
var _num = collision_circle_list(x,y,5000,obj_padre_rocas,false,true,ls_gravedad,false)
if _num > 0
    {
    for (var i = 0; i < _num; ++i;)
        {
        if((ls_gravedad[| i]).physic)scr_gravedad(ls_gravedad[| i]);
        }
    }
ds_list_destroy(ls_gravedad);

var roca= collision_circle(x,y,radioDist*.90,obj_padre_rocas,false,true);
if(roca){
	instance_destroy(roca);
}