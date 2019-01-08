/// @description scr_propiedades_planeta(tipo_planeta)
/// @param tipo_planeta
var i,j,z,m,fixtures;

//variables fijas
masa = ((4*pi* power(image_xscale,2))/3)*4000;
indicadorExists = 0;
phy_angular_velocity = random_range(1.8,4) * choose(+1,-1);
 
//variables que pueden modificarse con el script
colonizado = false;
tipo_planeta = planetas.normal;

if (argument_count > 0){
    tipo_planeta = argument[0];
}
else {
    num = irandom (100);
    if (num < 8) tipo_planeta = planetas.lava;
    else if (num < 8+10) tipo_planeta = planetas.acuatico;
    else if (num < 8+10+10) tipo_planeta = planetas.seco;
    else if (num <8+10+10+8) tipo_planeta = planetas.desierto;
    else if (num < 36+20) tipo_planeta = planetas.enemigo;
    else tipo_planeta = planetas.normal;
}


// para dibujar el circulo alrededor del planeta
    time = 0
    alpha = 0;
    draw_set_circle_precision(128);


//color base (Que puede ser cambiado luego según el tipo de planeta)
col_r = random(220)
col_g = random(220)
col_b = random(220)
col = make_colour_rgb (col_r,col_g,col_b);


//Tipo de Planeta:
if (tipo_planeta = planetas.enemigo){
    instance_create (x,y,obj_npc_spawner);
    colonizado = true;
    col_r = 150
    col_g = 10
    col_b = 10
    col = make_colour_rgb (col_r,col_g,col_b);    
}
else if (tipo_planeta = planetas.lava){
    col_r = 70
    col_g = 70
    col_b = 70
    col = make_colour_rgb (col_r,col_g,col_b);    
}
else if (tipo_planeta = planetas.desierto){
    col_r = 255
    col_g = 204
    col_b = 153
    col = make_colour_rgb (col_r,col_g,col_b);    
}
else if (tipo_planeta = planetas.seco){
    col_r = 85
    col_g = 138
    col_b = 90 
    col = make_colour_rgb (col_r,col_g,col_b);    
}

image_blend = col;

//Lunas:
numluna = irandom (5);       //Se pueden crear cero,una o dos lunas por planeta
if (numluna > 1) {
    luna1 = instance_create(x,y,obj_luna);
    luna1.col = col;
    luna1.attached = id;
    numluna = irandom (2);   
    if (numluna = 2) {
        luna2 = instance_create(x,y,obj_luna);
        luna2.attached = id;
        luna2.luna1 = luna1  //Le pasamos la id de la primera luna para que haga los calculos para no colisionar con ella
        luna2.col = col;
    }
}