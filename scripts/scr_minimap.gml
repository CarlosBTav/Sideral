///scr_minimap (x,y,escala,obj_x,obj_y,obj_w,obj_col)

var _x, _y, scale;
_x = argument0
_y = argument1
scale = argument2
obj_x = argument3
obj_y = argument4
obj_w = argument5
obj_col = argument6

//draw_circle_colour(_x+obj_x[i]/scale,_y+obj_y[i]/scale,obj_w[i]/(1.8*scale),make_colour_rgb(obj_col[i]-20,obj_col[i]-20,obj_col[i]-20),obj_col[i],false);
draw_sprite_ext(spr_luna,0,_x+obj_x[i]/scale,_y+obj_y[i]/scale,obj_w[i]/70/scale,obj_w[i]/70/scale,0,obj_col[i],1);