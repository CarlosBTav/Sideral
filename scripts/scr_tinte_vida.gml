tinte_max = 100; //255 - **155** = 100
tinte = hp * tinte_max / hp_max;
tinte -= tinte_max;
image_blend = make_colour_rgb(255,255+tinte,255+tinte*1.15);