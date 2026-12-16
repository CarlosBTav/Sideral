/// @description room_transition
// El atajo solo puede entrar en niveles, nunca en la pausa o la tienda.
var destino = room_next(room);
if (destino == rm_nivel_1 or destino == rm_nivel_2 or destino == rm_procedural){
    with (obj_nave){
        //destruir emisores
        part_emitter_destroy_all(ps_humo)
        part_emitter_destroy_all(ps_fuego)
        
        //limpiar las particulas porque a veces parecia que se transladaban a la siguiente room aunque desapareciesen al momento por no tener emiter
        part_particles_clear (ps_fuego)
        part_particles_clear (ps_humo)
    }
    
    // Room Start rearma la alarma que vacía y rellena las listas persistentes.
    new_room = true;
    room_goto_next();
}

