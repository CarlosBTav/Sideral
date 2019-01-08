/// @description Circulo de campo protector enemigo
if (escudo = true){
    draw_circle_colour(x,y,700 * image_xscale + 2000,c_red,c_red,true);  
}
/*
///textos debug
draw_set_colour(c_blue)
draw_text_transformed(x,y,string_hash_to_newline("naves= "+string(naves)),3,3,0)
draw_text_transformed(x,y-300,string_hash_to_newline("navesmax= "+string(navesmax)),3,3,0)
draw_text_transformed(x,y-150,string_hash_to_newline("hangar= "+string(hangar)),3,3,0)

