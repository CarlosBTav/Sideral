/// @description Declarar variables que dependian del planeta una vez pasado un fotograma
angulo = point_direction (attached.x,attached.y,x,y);
offsetDist = random_range (1100,3800) * attached.image_xscale;
if (luna1 != 0){
    while(abs(offsetDist-luna1.offsetDist) < (sprite_width+luna1.sprite_width)){
            offsetDist += 10;
    }
}
vtraslacion = 10000/offsetDist;
image_blend = col;