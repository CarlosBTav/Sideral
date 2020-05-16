/// @description 
draw_self();

#region shader negro (profundidad)
if(tipo_planeta = planetas.enemigo){
	shader_set(sh_saturation);
	shader_set_uniform_f(flash_q, flash);
	draw_self();
	shader_reset();
}
#endregion

#region Circulo de objetivo
if (instance_exists(obj_nave)){
    var nave = instance_nearest(x, y, obj_nave);
    if (distance_to_point(nave.x,nave.y) < 1300 * image_xscale and alpha > 0){
        time += 1;
        if (time = 1 or time = 3 or (time > 5 and time <9) or time > 12){
            if (time > room_speed * 1.4)alpha -= 0.06;
            draw_set_alpha(alpha)
            draw_circle_colour(x,y,1300 * image_xscale,c_white,c_white,true);
            draw_set_alpha(1);  
        }
    }
}
#endregion

#region attacheds step
//ATENCION! Si usamos VAR i en cualquier parte del codigo de este objecto la "i" no se pasará al script!!
for (quant=0; quant<torretas; quant+=1){
    attached_step(obj_torreta,false,offsetDist+50*image_xscale)
}
for (quant=0; quant<minerales; quant+=1){
    attached_step(obj_mineral);
}
for (quant=0; quant<dunas; quant+=1){
    attached_step(obj_duna,true);
}
for (quant=0; quant<cactus; quant+=1){
    attached_step(obj_cactus,false,650*image_xscale);
}
for (quant=0; quant<arboles_secos; quant+=1){
    attached_step(obj_arbol_seco,false,650*image_xscale);
}
for (quant=0; quant<arbustos_secos; quant+=1){
    attached_step(obj_arbusto_seco,false,650*image_xscale);
}
for (quant=0; quant<enem_antenas; quant+=1){
    attached_step(obj_enem_antena);
}
#endregion

#region draw terreno elevado
var col,angle,xx,yy,i;

col = make_color_rgb(col_r,col_g,col_b)
draw_set_color(col);

for(i=0;i<terrenos_elevados;i++){
	draw_set_alpha(1)
    draw_circle_curve(x,y,radioDist+20,100,(pos_angle[i]+image_angle),land_size[i],60);
    xx = x + lengthdir_x(altura_elevado,pos_angle[i]+image_angle);
    yy = y + lengthdir_y(altura_elevado,pos_angle[i]+image_angle);
    angle = point_direction(x,y,xx,yy)-90;
    draw_sprite_ext(spr_rampa,0,xx,yy,1,1,angle,col,1)
    
    xx = x + lengthdir_x(altura_elevado,pos_angle[i]+land_size[i]+image_angle);
    yy = y + lengthdir_y(altura_elevado,pos_angle[i]+land_size[i]+image_angle);
    angle = point_direction(x,y,xx,yy)-90;
    draw_sprite_ext(spr_rampa2,0,xx,yy,1,1,angle,col,1)
}
#endregion

#region debug
//draw_circle_colour(x,y,radioDist+1200,c_white,c_white,true);
//draw_circle(x,y,radioDist+2000,true)
#endregion