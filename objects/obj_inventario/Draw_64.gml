/// @description Dibujar inventario

/*
Objetos inventario:
0 - piedra
1 - pato
2 -
3 -
*/
  
  if (showInv){   
     var x1,x2,y1,y2;
    x1 = 50;
    x2 = 380;
    y1= 150;
    y2 = 390;
    
    draw_set_color(c_black);
    draw_set_alpha(0.8);
    draw_rectangle(x1,y1,x2,y2,0);
    draw_set_alpha(1);
    
    for (i = 0;i < maxItems; i +=1){
        if (i < 4) {
            columna = 223;
            z =0;
            }
        else {
            columna = 320;
            z = 4;
            }
        draw_sprite(spr_inventario_fondo,0,x1+60+((i-z) * 70),columna);
        
     
        if (global.inventario[i] != -1){          //Si hay algo en la casilla,dibujarlo:
            draw_sprite(spr_inventario_iconos,global.inventario[i],x1+60+((i-z) * 70),columna);
            draw_set_color(c_white);
            draw_text(x1+60+((i-z) * 70) + 22,columna - 40,string_hash_to_newline(string(global.inventarioCantidad[i])));
        }
    }   
}

/* */
/*  */
