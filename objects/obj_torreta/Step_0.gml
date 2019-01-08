/// @description Crear disparo
if (attached.atacando = true){
    if (cooldown < 0){ 
        instance_create(x,y,obj_misil);
        cooldown = room_speed * 2;
    }
}
if (cooldown > 0)cooldown --;

