/// @description Elegir botón b
event_inherited()

if(global.nave_exists and obj_nave.landed>1)sprite_index= spr_gui_boton_tienda;
else sprite_index= spr_gui_boton_b;