///scr_indicador_planeta
if (instance_exists(obj_nave)){
disPlaneta = point_distance(x,y,obj_nave.x,obj_nave.y);
alcancev = 8000;

////////////////
if (disPlaneta < alcancev && indicadorExists = 0){
    indicador = instance_create(x,y,obj_indicador_planetas);
    indicador.image_alpha = .5;
    indicadorExists = 1;
    if (tipo_planeta = "enemigo") indicador.image_blend = c_red;
    else indicador.image_blend = c_white;
}
//eliminar indicador cuando se vea el planeta o cuando esté muy lejos
if ((x>=view_xview && x < view_xview+view_wview && y >= view_yview && y < view_yview+view_hview && indicadorExists) or (disPlaneta > alcancev && indicadorExists)){
       with (indicador)instance_destroy();
       indicadorExists = 0;
}
//pocisón indicador y tamaño
if (indicadorExists = 1){
    //tamaño
    if (disPlaneta>alcancev/2.5){    
        indicador.image_xscale = 2;
        indicador.image_yscale = 2;
    }
    else if (disPlaneta>alcancev/2){    
        indicador.image_xscale = 2.1;
        indicador.image_yscale = 2.1;
    }
    else {    
        indicador.image_xscale = 2.5;
        indicador.image_yscale = 2.5;
    }
    //Indicador Arriba/abajo
    if(x > view_xview && x < view_xview+view_wview){
        indicador.x=x;
        if (y < view_yview){
            indicador.y=view_yview+10;
            indicador.image_angle = 0;
        }    
        else {
            indicador.y=view_yview+view_hview-10;
            indicador.image_angle = 180;
        }
    }
    //Indicador Izq./derech.
    else if(y > view_yview && y < view_yview+view_hview){
        indicador.y=y;        
        if (x < view_xview){
            indicador.x=view_xview+10;
            indicador.image_angle = 90;
        }
        else {
            indicador.x=view_xview+view_wview-10;
            indicador.image_angle = -90;
        }
    }
    //indicador Esquina
    else{
        if (x<view_xview && y<view_yview) {
            indicador.x = view_xview + 10;
            indicador.y = view_yview + 10;
            indicador.image_angle = 45;
        }
        else if (x>view_xview && y<view_yview){
            indicador.x = view_xview + view_wview - 10;
            indicador.y = view_yview + 10;
            indicador.image_angle = -45;
        }
        else if (x<view_xview && y>view_yview){
            indicador.x = view_xview + 10;
            indicador.y = view_yview + view_hview - 10;
            indicador.image_angle = +135;
        }
        else{
            indicador.x = view_xview + view_wview - 10;
            indicador.y = view_yview + view_hview - 10;
            indicador.image_angle = -135;
        } 
        
    }
}
/////////////////
}
