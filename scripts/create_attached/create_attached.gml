/// @description create_attached(obj,cantidad,scale);
/// Crea un objeto no físico atado al planeta mediante una lista.
/// @param obj
/// @param cantidad
/// @param scale
var obj,cantidad,i,obj_attached,img,scale,orientation,pos_angular;

obj = argument[0];
cantidad = argument[1];
if(argument_count > 2)scale = argument[2];
else scale = 1;

lista[obj] = ds_list_create();

for (i=0; i < cantidad; i = i+1){
    obj_attached[i] = instance_create_depth(x,y,next_layer,obj);
    ds_list_add(lista[obj],obj_attached[i]);
    with(obj_attached[i]){
        img=irandom(5);
        orientation = choose (1,-1);
        do{
			pos_angular = random(360);             //no funciona =?=? no transmite nada al objeto, pero lo definimos aquí para pasarlo luego fuera del with
		}until(!over_water(pos_angular,0,other));
		image_index = img;
        image_xscale = scale;              //sin embargo esto si se transmite
        image_yscale = scale;
        image_speed = 0;
        attached = other.id;
    }
    obj_attached[i].pos_angular = pos_angular; //si funciona
}
