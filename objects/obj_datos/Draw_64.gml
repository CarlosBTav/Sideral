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
    draw_text_transformed(10,35,string_hash_to_newline("Fuel"),0.65,.65,0);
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
    draw_text_transformed(150,35,string_hash_to_newline("Oxygen"),0.65,0.65,0);

//resetear halign
draw_set_halign(fa_center);

#region pickups
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);
 
if (alpha_pickup > 0.9)alpha_pickup = alpha_pickup/1.003;
else alpha_pickup = alpha_pickup/1.07;
draw_set_alpha(alpha_pickup);
draw_sprite_ext(spr_materiales,materiales.coin,30,78,.1,.1,0,c_white,alpha_pickup);
draw_text_transformed(50,78,pickup_number,.75,.75,0);

//Marco rectangular
//draw_set_alpha(alpha_pickup/10)
//draw_rectangle(10,50,150,90,false);
//draw_set_alpha(1)
#endregion