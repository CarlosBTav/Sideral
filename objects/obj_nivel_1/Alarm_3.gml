/// @description Texto combustible y O2

texto="Presta atención al combustible y el O2"
obj_datos.image_alpha = 1;
scr_text(texto,4);

destacar(160,40)
obj_nave.tiempo_consumo_oxigeno = 80/global.combustible_max; //Más tiempo de oxígeno en el primer nivel