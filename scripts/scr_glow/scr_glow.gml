/// scr_glow(obj);
/// @param obj

var obj = argument[0];
if(!instance_exists(obj_efecto_glow)){
	with (instance_create(obj.x,obj.y,obj_efecto_glow)){
		sprite_index = obj.sprite_index;
		image_xscale = obj.image_xscale;
		image_yscale = obj.image_yscale;
	}
}
