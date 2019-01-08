/// @description Textos Debug

/*
if (instance_exists(obj_sol)){
ori = point_direction (x,y,x+vx,y+vy);
vpn = point_direction(obj_planeta.x,obj_planeta.y,x,y)
attached = instance_nearest(x, y, obj_sol);
sew = point_distance(attached.x,attached.y,x,y)
ss = distance_to_point(attached.x,attached.y);
draw_text_transformed(x, y -180,"surmergido=" + string(sumergido),3,3,0);
}
*/


//draw_text_transformed(x, y -100,string_hash_to_newline("oxig->"+string(global.oxigeno)),3,3,0); 
//draw_text_transformed(x, y -200,"landed->"+string(landed),3,3,0);
//if(instance_exists(obj_draw_Back5))draw_text_transformed(x, y-400,"existe->"+string("si"),3,3,0);
//draw_circle_colour(x,y,4,c_red,c_red,false)//centro sprite

/* */
//tinte vida
scr_tinte_vida();
///Escudo
draw_set_alpha(.2)
draw_circle_colour(x,y,70,c_blue,c_white,true)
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