//room_transition();
if (room_next(room) != 5){ //No avanzar de room más allá de los niveles
    with (obj_nave){
        //destruir emisores
        part_emitter_destroy_all(part_sys_chispas)
        part_emitter_destroy_all(partPower_sys)
        part_emitter_destroy_all(fuego_sys)
        
        //limpiar las particulas porque a veces parecia que se transladaban a la siguiente room aunque desapareciesen al momento por no tener emiter
        part_particles_clear (fuego_sys)
        part_particles_clear (partPower_sys)
        part_particles_clear (part_sys_chispas)
    }
    
    room_goto_next();
    with (obj_menu_pausa){
        if (activado = 1){
            ds_list_destroy(global.lista_planetas) 
            ds_list_destroy(global.lista_soles)
            ds_list_destroy(global.lista_lunas)
        }
        activado = 0;
        alarm [0] = room_speed//Activar la room y crear listas
    }
}

