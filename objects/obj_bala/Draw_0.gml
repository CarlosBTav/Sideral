//draw_set_alpha(.2);
draw_set_blend_mode(bm_add)
draw_sprite_ext(sprite_index,1,x,y,4,4,image_angle,c_white,0.2)
draw_set_blend_mode(bm_normal)
draw_self();

