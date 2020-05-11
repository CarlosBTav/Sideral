/// @description 

#region Mirilla dirección
var xx = lengthdir_x(120,image_angle);
var yy = lengthdir_y(120,image_angle);

draw_set_alpha(.1);
draw_set_blend_mode(bm_add);
draw_line_width_color(x,y,x+xx,y+yy,5,c_black,c_white);
draw_line_width_color(x+xx,y+yy,x+xx*3,y+yy*3,5,c_white,c_black);
draw_set_blend_mode(bm_normal);
#endregion

//tinte vida
scr_tinte_vida();

#region intento de glow
draw_set_blend_mode(bm_add)
draw_set_alpha(0.01)
draw_set_colour(c_aqua);
draw_circle(x,y,50,false)
draw_circle(x,y,70,false)
draw_circle(x,y,80,false)
draw_circle(x,y,90,false)
draw_set_alpha(1)
draw_set_blend_mode(bm_normal)
#endregion

draw_set_colour(c_white);

draw_self();


//Shaderflash
if (flash > 0){
	flash--;
    shader_set(sh_saturation);
    shader_set_uniform_f(flash_q, flash);
    draw_self();
    shader_reset();
}