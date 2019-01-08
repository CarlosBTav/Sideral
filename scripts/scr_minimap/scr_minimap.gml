/// @description scr_minimap (x,y,escala,obj_x,obj_y,obj_w,obj_col)
/// @param x
/// @param y
/// @param escala
/// @param obj_x
/// @param obj_y
/// @param obj_w
/// @param obj_col

var _x, _y, scale;
_x = argument0
_y = argument1
scale = argument2
obj_x = argument3
obj_y = argument4
obj_w = argument5
obj_col = argument6

//if (attached.planeta_liquido or attached.planeta_lava)draw_circle_colour (x,y,720*attached.image_xscale,attached.col1,attached.col2,false);
draw_sprite_ext(spr_luna,0,_x+obj_x[i]/scale,_y+obj_y[i]/scale,obj_w[i]/70/scale,obj_w[i]/70/scale,0,obj_col[i],1);