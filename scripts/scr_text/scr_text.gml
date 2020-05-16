/// @description scr_text("Text",speed,x,y,duration);
/// @param "Text"
/// @param duration-sec?
/// @param speed?
/// @param x?
/// @param y?
/// @param textbox?
/// @param centered?
/// @param font?

debug("crea txt") //Para saber que objeto crea el txt.

#region Parámetros
if (argument_count> 1)var tiempo= argument[1];else var tiempo = 2;
if (argument_count> 2)var v_spd = argument[2];else var v_spd = 45;
if (argument_count> 3)var xx = argument[3];else var xx = 1280/2;
if (argument_count> 4)var yy = argument[4];else var yy = 50;

if(argument_count> 5)var v_textbox = argument[5];else v_textbox = false;
if(argument_count> 6)var v_centered = argument[6]; else v_centered = true;
if(argument_count> 7)var v_font = argument[7];else var v_font = fnt_Gasalt;
#endregion

var txt = instance_create(xx,yy,obj_text);
with (txt)
{
    padding = 16;
    maxlength = display_get_gui_width()/2;
    text = argument[0];
    spd = v_spd / room_speed;  //Se divide entre la velocidad de la room para que esta no influya en la velocidad
    font = v_font;
	centered = v_centered;
    
    text_length = string_length(text);
    font_size = font_get_size(font);
    
    draw_set_font(font);
    
    text_width = string_width_ext(text,font_size+(font_size/2), maxlength);
    text_height = string_height_ext(string_hash_to_newline(text),font_size+(font_size/2), maxlength);
    
    boxwidth = text_width + (padding*2);
    boxheight = text_height + (padding*2);
	
	alarm[0] = room_speed * tiempo;//duracion con antes de fade out
	
	if(v_textbox)textbox = true;
};

//Crédito del código: https://www.youtube.com/watch?v=HdJ0ZUIs-AI
