draw_set_colour (c_white);
draw_set_font(fnt_barras);

if (foto = 0){
    draw_sprite_ext (spr_foto_tutorial,0,110,60,.8,.8,0,c_white,1);
    draw_text(room_width/3,100,string_hash_to_newline(@"Si me quedo sin oxígeno o combustible moriré.
Debo posarme en planetas para repostar."));
    }
else if (foto = 1){
    draw_sprite_ext (spr_foto_tutorial,1,110,60,.8,.8,0,c_white,1);
    draw_text(room_width/3,100,string_hash_to_newline(@"Cuidado al aterrizar en planetas,
los choques quitan vida!"));
    }
else {
    draw_sprite_ext (spr_foto_tutorial,2,110,60,.8,.8,0,c_white,1);
        draw_text(room_width/3,90,string_hash_to_newline(@"Los indicadores en el borde de
la pantalla apuntan a planetas cercanos."));
        draw_text(room_width/1.5,180,string_hash_to_newline("Puedo colonizar planetas y explorar el espacio"));
    }
draw_set_halign (fa_center);   
draw_sprite_ext (spr_puntos_tutorial,foto,room_width/2,room_height/1.08,.7,.7,0,c_white,1);
draw_text(room_width/2,room_height/30,string_hash_to_newline("Tutorial"));    


