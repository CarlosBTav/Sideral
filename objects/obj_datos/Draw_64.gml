//Recordatorio: Vista GUI = 960 x 540 (tamaño inicial de la vista)

draw_set_color (c_white);
draw_set_font(fnt_barras);
draw_set_alpha(global.alpha_gui);

//Combustible
    //set color and state of the bar
    if (global.combustible <1)image_blend = make_colour_rgb(255,100,100);
    else if (global.combustible <2)image_blend = make_colour_rgb(255,200,180);
    else if (global.combustible <3)image_blend = make_colour_rgb(255,220,200);
    
    if (global.combustible > (5/6)*global.combustible_max)barra_comb=5;
    else if (global.combustible > (4/6)*global.combustible_max)barra_comb=4;
    else if (global.combustible > (3/6)*global.combustible_max)barra_comb=3;
    else if (global.combustible > (2/6)*global.combustible_max)barra_comb=2;
	else if (global.combustible > (1/6)*global.combustible_max)barra_comb=1;
	else barra_comb=0;
    
    //draw barra combustible 
    draw_set_halign(fa_left);
    draw_sprite_ext(spr_barra,barra_comb,10,10,image_xscale,image_yscale,0,image_blend,global.alpha_gui);
    draw_text_transformed(10,35,string_hash_to_newline("Combustible"),0.65,.65,0);
    image_blend = c_white;

//Oxigeno
    //set color and state of the bar
    if (global.oxigeno <1)image_blend = make_colour_rgb(255,100,100);
    else if (global.oxigeno <2)image_blend = make_colour_rgb(255,200,180);
    else if (global.oxigeno <3)image_blend = make_colour_rgb(255,220,200);
     
    if (global.oxigeno > (5/6)*global.oxigeno_max)barra_oxi=5;
    else if (global.oxigeno > (4/6)*global.oxigeno_max)barra_oxi=4;
    else if (global.oxigeno > (3/6)*global.oxigeno_max)barra_oxi=3;
    else if (global.oxigeno > (2/6)*global.oxigeno_max)barra_oxi=2;
    else if (global.oxigeno > (1/6)*global.oxigeno_max)barra_oxi=1;
	else barra_oxi=0;
    
    //draw barra oxigeno
    draw_sprite_ext(spr_barra,barra_oxi,150,10,image_xscale,image_yscale,0,image_blend,global.alpha_gui);
    draw_text_transformed(150,35,string_hash_to_newline("Oxígeno"),0.65,0.65,0);

//resetear halign
draw_set_halign(fa_center);

//draw_text_transformed(150,150,obj_glados.cam_suavidad,0.65,0.65,0);

///pickups
if (instance_exists (obj_nave)){
draw_set_color(c_white);
draw_set_halign(fa_left);
 
if (obj_nave.alpha_pickup > 0.9)obj_nave.alpha_pickup = obj_nave.alpha_pickup/1.003;
else obj_nave.alpha_pickup = obj_nave.alpha_pickup/1.07;
draw_set_alpha(obj_nave.alpha_pickup)
draw_text_transformed(30,78,string_hash_to_newline("Rocas x" + string(obj_nave.pickup_number)),.75,.75,0);

draw_set_alpha(obj_nave.alpha_pickup/10)
draw_rectangle(20,80,180,105,false);
}
draw_set_alpha(1)