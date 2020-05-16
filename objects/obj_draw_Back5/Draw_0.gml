/// @description Dibujar atmosfera,liquidos y montes background
draw_set_blend_mode(bm_add);
draw_set_alpha(alpha);

draw_circle_colour(x,y,(1500+liq_offset)*attached.image_xscale,make_colour_rgb((255 - (255-col_r)*.5)*alpha1,(255 - (255-col_g)*.5)*alpha1,(255 - (255-col_b)*.5)*alpha1),c_black,false);
draw_circle_colour(x,y,(1200+liq_offset)*attached.image_xscale,make_colour_rgb((255 - (255-col_r)*.7)*alpha2,(255 - (255-col_g)*.5)*alpha2,(255 - (255-col_b)*.5)*alpha2),c_black,false);
draw_circle_colour(x,y,(1120+liq_offset)*attached.image_xscale,make_colour_rgb((255 - (255-col_r)*.65)*alpha3,(255 - (255-col_g)*.4)*alpha3,(255 - (255-col_b)*.4)*alpha3),c_black,false);

draw_circle_colour(x,y,(665+liq_offset)*attached.image_xscale,make_colour_rgb(255 - (255-col_r)*.3,255 - (255-col_g)*.3,255 - (255-col_b)*.3),c_black,false);
draw_circle_colour(x,y,(665+liq_offset)*attached.image_xscale,make_colour_rgb(255 - (255-col_r)*.2,255 - (255-col_g)*.2,255 - (255-col_b)*.2),c_black,false);
draw_set_alpha(1);
draw_set_blend_mode(bm_normal);

//Draw agua
if (attached.planeta_liquido){
	draw_circle_colour(x,y,attached.radio_water,attached.col1,attached.col2,false); //Dibujamos el mar de fondo y por arriba el semitransparente para evitar que se vea el fondo de estrellas y no sea del todo transparente el agua
}


#region Draw montes background
if (montes != 0 and activado = true){
    for (i=0; i < montes;i+=1){
        draw_in_planet(spr_mountains,monte_img[i],pos_angular[i],scale[i])
     
        offset = point_distance(-((sprite_get_width(spr_mountains))*esc_x)/2,-attached.offsetDist -(sprite_get_height(spr_mountains)*esc_y),0,0)
        angle2 = radtodeg(arcsin(((sprite_get_width(spr_mountains)*esc_x/2)/offset)))
              
        //Dibujar sombra degradada en modo substract
        draw_set_blend_mode(bm_subtract);
        draw_sprite_general(spr_mountains,monte_img[i] ,0, 0, sprite_get_width(spr_mountains), sprite_get_height(spr_mountains),attached.x + lengthdir_x(offset,pos_angular[i]+attached.image_angle+angle2),attached.y + lengthdir_y(offset,pos_angular[i]+attached.image_angle+angle2), esc_x,esc_y, angle+attached.angulo, c_black, c_black, make_colour_rgb(100,100,100), make_colour_rgb(100,100,100), 1); 
        draw_set_blend_mode(bm_normal);
    }
}
#endregion
