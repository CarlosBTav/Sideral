//draw_trail
draw_trail(20,25,image_blend,-1,1,.5);
draw_self(); 

if (flash > 0){
	flash=max(0,flash-0.01);
	clamp(flash, -1, 1);
    shader_set(sh_saturation);
    shader_set_uniform_f(flash_q, flash);
    draw_self();
    shader_reset();
}

//Añadir image blend en cada npc


#region Debug
//draw_set_color(c_white)
//draw_text_transformed(x,y-150,estado,3,3,0)
//draw_text_transformed(x,y+150,"angle:" + string(angle),3,3,0)
//draw_text_transformed(x,y+200,"dif:" + string(dif),3,3,0)
#endregion
