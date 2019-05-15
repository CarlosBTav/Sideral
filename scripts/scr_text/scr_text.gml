/// @description scr_text("Text",speed,x,y,duration);
/// @param "Text"
/// @param speed
/// @param x
/// @param y
/// @param duration-sec

txt = instance_create(argument[2],argument[3],obj_text);
if (argument[2] == 0) argument[2] = 1280/2;
if (argument[3] == 0) argument[3] = 35;
with (txt)
{
    padding = 16;
    maxlength = __view_get( e__VW.WView, 0 ) - x;
    text = argument[0];
    spd = argument[1] / room_speed;  //Se divide entre la velocidad de la room para que esta no influya en la velocidad
    font = fnt_pixel;
    
    text_length = string_length(text);
    font_size = font_get_size(font);
    
    draw_set_font(font);
    
    text_width = string_width_ext(string_hash_to_newline(text),font_size+(font_size/2), maxlength);
    text_height = string_height_ext(string_hash_to_newline(text),font_size+(font_size/2), maxlength);
    
    boxwidth = text_width + (padding*2);
    boxheight = text_height + (padding*2);
	
	if(argument_count>4)alarm[0] = room_speed * argument[4];//duracion con antes de fade out
};

//Crédito del código: https://www.youtube.com/watch?v=HdJ0ZUIs-AI
