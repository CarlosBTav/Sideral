/// @description 
image_alpha *= 0.95;
radio*=0.9;

if(image_alpha<0 or radio<0)instance_destroy();

draw_set_blend_mode(bm_add);
draw_set_alpha(image_alpha)
draw_circle_color(xx,yy,radio,color,c_black,false);
draw_circle_color(xx,yy,radio,color,c_black,false);
draw_set_blend_mode(bm_normal);