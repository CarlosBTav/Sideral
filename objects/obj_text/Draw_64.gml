/// @description añadir letras con el tiempo
if (time < text_length){
time += spd;
print = string_copy(text,0,time);
}

//Alfa
draw_set_alpha(alpha);
if(active and alpha < 1) alpha = min(1,alpha+alpha_spd_in);
else if (!active and alpha > 0) alpha = max(0,alpha-alpha_spd_out);
if (alpha == 0 and !active)instance_destroy();

///Renderizar textbox & text
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_text_ext
(
    x + padding,
    y + padding,
    string_hash_to_newline(print),
    font_size+(font_size/2),
    maxlength
);
draw_set_alpha(1);
