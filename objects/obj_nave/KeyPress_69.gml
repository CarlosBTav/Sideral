/// @description Poner bandera
if (obj_boton_colonizar.image_alpha > 0.2){  //Si no se ve el botón no se puede activar
if (attached.colonizado = false and distance_to_object(attached) < 1){
    bandera = instance_create(x,y,obj_bandera);
    attached.colonizado = true;

    texto = "Planeta Colonizado";
    scr_text(texto,30,1280/2,35);
    alarm [3] = room_speed * 5;  //Borrar texto
    
}
}
/*
///poner jugador
//if (obj_boton_colonizar.image_alpha > 0.2){
if (!instance_exists(obj_player) and instance_exists(obj_planeta)){
    obj_glados.foco = obj_player;
    obj_glados.cam_angle_suavidad = 10;
    obj_glados.cam_suavidad = 15;
    instance_create(x,y,obj_player);
}
else {
    obj_glados.foco = obj_nave;
    obj_glados.cam_angle_suavidad = 10;
    obj_glados.cam_suavidad = 15;
    with(obj_player)instance_destroy();
}
//}
*/
flash+=3;