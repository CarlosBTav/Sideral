//Pantalla Game Over
if (instance_exists(obj_menu_pausa))with (obj_menu_pausa) instance_destroy(); //No se puede abrir el menu pausa una vez muerto

if (global.gameover and global.alpha_gui >0) global.alpha_gui -=0.01;