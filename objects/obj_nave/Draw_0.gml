/// @description 

//tinte vida
scr_tinte_vida();
///Escudo
draw_set_alpha(.1)
//draw_circle_colour(x,y,70,c_blue,c_white,true)
draw_set_alpha(1)

//Escudo en planeta
draw_set_alpha(.2)
draw_circle_colour(x,y,70,c_blue,c_white,true)
draw_set_alpha(1)

/* */
///intento de glow
draw_set_blend_mode(bm_add)
draw_set_alpha(0.01)
draw_set_colour(c_aqua);
draw_circle(x,y,50,false)
draw_circle(x,y,70,false)
draw_circle(x,y,80,false)
draw_circle(x,y,90,false)
draw_set_alpha(1)
draw_set_blend_mode(bm_normal)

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