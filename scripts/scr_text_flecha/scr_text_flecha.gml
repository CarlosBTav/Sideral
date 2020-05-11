/// @description scr_text("Text",speed,x,y,duration);
/// @param "Text"
/// @param speed
/// @param x
/// @param y
/// @param duration-sec
/// @param textbox
/// @param centered
/// @param font

#region Parámetros
txt = instance_create(argument[2],argument[3],obj_text);
if (argument[2] == 0) argument[2] = 1280/2;
if (argument[3] == 0) argument[3] = 35;

if(argument_count> 5)var v_textbox = argument[5];else v_textbox = false;
if(argument_count> 6)var v_centered = argument[6]; else v_centered = true;
if(argument_count> 7)var v_font = argument[6];else var v_font = fnt_pixel;
#endregion

with (txt)
{
    padding = 16;
    maxlength = display_get_gui_width()/2;
    text = argument[0];
    spd = argument[1] / room_speed;  //Se divide entre la velocidad de la room para que esta no influya en la velocidad
    font = v_font;
	centered = v_centered;
    
    text_length = string_length(text);
    font_size = font_get_size(font);
    
    draw_set_font(font);
    
    text_width = string_width_ext(text,font_size+(font_size/2), maxlength);
    text_height = string_height_ext(string_hash_to_newline(text),font_size+(font_size/2), maxlength);
    
    boxwidth = text_width + (padding*2);
    boxheight = text_height + (padding*2);
	
	if(argument_count>4 and argument[4]!=0)alarm[0] = room_speed * argument[4];//duracion con antes de fade out
	
	if(v_textbox)textbox = true;
};

//Crédito del código: https://www.youtube.com/watch?v=HdJ0ZUIs-AI
