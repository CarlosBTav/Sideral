/// @description scr_landing
//(si queremos usarlo para otras naves en el futuro bastaria añadirle la vida y vida máxima como argumentos)
tinte_max = 100;
tinte = tinte_max-((global.hp / global.hp_max)* tinte_max);
image_blend = make_colour_rgb(255,255-tinte,255-tinte*1.15);