/// @description Aparece en los alrededores de la nave

if (instance_exists(obj_nave)){

    x += xx;
    y += yy;


    if (distance_to_object (obj_nave) > 1000) {
        x = obj_nave.x - random_range(500,700);
        y = obj_nave.y - random_range(500,700);
        xx = random_range (1.5,4);
        yy = random_range (0.5,2);
    }
}

