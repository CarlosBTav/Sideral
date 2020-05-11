/// @description 
image_xscale *=1.008;
image_yscale = image_xscale;

alpha *=0.95;

if (alpha < 0.05)instance_destroy();