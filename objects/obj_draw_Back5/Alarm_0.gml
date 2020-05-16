/// @description montes background y declaracion variables
for (i=0; i < montes; i += 1){
    pos_angular[i]= random(360);
    for (u=0; u < i;u++){
        while (abs(pos_angular[i]-pos_angular[u]) < 20) pos_angular[i] ++;
    }
    monte_img[i]=irandom(5);
    scale[i] = random_range(0.8,1.2);
    orientation[i] = choose (1,-1);
}

if (attached.tipo_planeta = "lava"){
    col_r = 255
    col_g = 89
    col_b = 10
}

else {
    col_r = attached.col_r;
    col_g = attached.col_g;
    col_b = attached.col_b;
}

radio_water=attached.radioDist+38;
srf_water = surface_create(radio_water*2,radio_water*2);
srf_water_buffer = surface_create(radio_water*2+20,radio_water*2+20);
srf_water_final = surface_create(radio_water*2+20,radio_water*2+20);

activado = true; 
/*
Tenemos que usar una alarma porque los datos de las variables no le llegan al
objeto hasta un frame más tarde y no estarian a tiempo para ponerlos en el 
evento create.
*/

/* */
/*  */
