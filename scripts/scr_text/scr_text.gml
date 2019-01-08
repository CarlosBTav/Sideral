/// @description scr_text("Text",speed,x,y);
/// @param "Text"
/// @param speed
/// @param x
/// @param y

txt = instance_create(argument2,argument3,obj_text);
if (argument2 = 0) argument2 = 1280/2;
if (argument3 = 0) argument3 = 35;
with (txt)
{
    padding = 16;
    maxlength = __view_get( e__VW.WView, 0 ) - x;
    text = argument0;
    spd = argument1 / room_speed;  //Se divide entre la velocidad de la room para que esta no influya en la velocidad
    font = fnt_pixel;
    
    text_length = string_length(text);
    font_size = font_get_size(font);
    
    draw_set_font(font);
    
    text_width = string_width_ext(string_hash_to_newline(text),font_size+(font_size/2), maxlength);
    text_height = string_height_ext(string_hash_to_newline(text),font_size+(font_size/2), maxlength);
    
    boxwidth = text_width + (padding*2);
    boxheight = text_height + (padding*2);
};

//Crédito del código: https://www.youtube.com/watch?v=HdJ0ZUIs-AI
