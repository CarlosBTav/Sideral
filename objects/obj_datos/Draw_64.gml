//Recordatorio: Vista GUI = 960 x 540 (tamaño inicial de la vista)
draw_set_color (c_white);
draw_set_font(fnt_barras);
draw_set_alpha(image_alpha*global.alpha_gui*alfa_default);
draw_set_valign(fa_top);

#region Combustible
//set color and state of the bar
if (global.combustible <1)image_blend = make_colour_rgb(255,100,100);
else if (global.combustible <2)image_blend = make_colour_rgb(255,200,180);
else if (global.combustible <3)image_blend = make_colour_rgb(255,220,200);
else image_blend = c_white;
    
if (global.combustible > (5/6)*global.combustible_max)barra_comb=5;
else if (global.combustible > (4/6)*global.combustible_max)barra_comb=4;
else if (global.combustible > (3/6)*global.combustible_max)barra_comb=3;
else if (global.combustible > (2/6)*global.combustible_max)barra_comb=2;
else if (global.combustible > (1/6)*global.combustible_max)barra_comb=1;
else barra_comb=0;

//draw barra combustible 
draw_set_halign(fa_left);
draw_sprite_ext(spr_barra,barra_comb,10,10,image_xscale,image_yscale,0,image_blend,image_alpha*global.alpha_gui*alfa_default);
draw_text_transformed(10,30,string_hash_to_newline("Fuel"),0.65,.65,0);
image_blend = c_white;
#endregion  
    
#region Oxigeno
//set color and state of the bar
if (global.oxigeno <1)image_blend = make_colour_rgb(255,100,100);
else if (global.oxigeno <2)image_blend = make_colour_rgb(255,200,180);
else if (global.oxigeno <3)image_blend = make_colour_rgb(255,220,200);
else image_blend = c_white;
     
if (global.oxigeno > (5/6)*global.oxigeno_max)barra_oxi=5;
else if (global.oxigeno > (4/6)*global.oxigeno_max)barra_oxi=4;
else if (global.oxigeno > (3/6)*global.oxigeno_max)barra_oxi=3;
else if (global.oxigeno > (2/6)*global.oxigeno_max)barra_oxi=2;
else if (global.oxigeno > (1/6)*global.oxigeno_max)barra_oxi=1;
else barra_oxi=0;

//draw barra oxigeno
draw_sprite_ext(spr_barra,barra_oxi,150,10,image_xscale,image_yscale,0,image_blend,image_alpha*global.alpha_gui*alfa_default);
draw_text_transformed(150,30,string_hash_to_newline("Oxygen"),0.65,0.65,0);
#endregion	

#region monedas cogidas
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);


if (alpha_pickup > 0.9)alpha_pickup = alpha_pickup/1.003;
else alpha_pickup = alpha_pickup/1.07;
draw_set_alpha(alpha_pickup-0.2);
draw_sprite_ext(spr_dinero,0,view_wport[0]-105,90,.1,.1,0,c_white,alpha_pickup);
draw_text_transformed(view_wport[0]-85,90,global.dinero,.75,.75,0);
draw_set_color(c_white);

//Marco rectangular
//draw_set_alpha(alpha_pickup/10)
//draw_rectangle(10,50,150,90,false);
//draw_set_alpha(1)
#endregion

#region Barra Escudo
draw_set_alpha(image_alpha*global.alpha_gui);
//Background barra oscuro
draw_rectangle_color(gui_half-barra_escudo_w,gui_height-barra_offset_h-barra_escudo_h,gui_half+barra_escudo_w,gui_height-barra_offset_h,c_navy,c_navy,c_navy,c_navy,false)
//Barra azul
draw_rectangle_color(gui_half-barra_escudo_w,gui_height-barra_offset_h-barra_escudo_h,(gui_half-barra_escudo_w)+(barra_escudo_w*2)*global.escudo_health/100,gui_height-barra_offset_h,c_blue,c_blue,c_blue,c_blue,false)

#endregion