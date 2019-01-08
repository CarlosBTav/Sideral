//draw_trail
image_blend = make_colour_rgb (200,50,50);

//draw_trail(50,25,c_red,-1,1,.5)
draw_self(); 

if (flash > 0){
	flash=max(0,flash-0.01);
	clamp(flash, -1, 1);
    shader_set(sh_saturation);
    shader_set_uniform_f(flash_q, flash);
    draw_self();
    shader_reset();
}