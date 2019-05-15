image_index = irandom (2);
image_speed = 0;
alarm[0] = 1;

image_xscale = random_range(0.5,2.3)
image_yscale = image_xscale;

if (image_index = 2){
    image_xscale = random_range(0.5,1)
    image_yscale = image_xscale;
}

physic = false;
dir = 0;
spd = 6.5;
hp = 3;

event_inherited(); //Para las particulas