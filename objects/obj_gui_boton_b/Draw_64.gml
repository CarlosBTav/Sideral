/// @description 

//Dibujar Circulo
draw_sprite_ext(spr_gui_boton_a,0,x,y,image_xscale,image_yscale,image_index,image_blend,image_alpha*global.alpha_gui*alfa_default);

//Dibujar simbolo interior(Disparo o interacción/tienda)
var tam=1;//Porción del botón que va a ocupar el símbolo
var escala = sprite_get_width(sprite_index)/(sprite_get_width(spr_gui_boton_a)*image_xscale)*tam;//Escala para que entre justo el símbolo dentro del botón.
draw_sprite_ext(sprite_index,0,x,y,escala,escala,image_index,image_blend,image_alpha*global.alpha_gui*alfa_default);
