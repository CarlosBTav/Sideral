/// @description crear mini rocas
//Solo las creamos si les disparamos nosotros
for (i=0;i < random_range(3,10);i++){
    roca = instance_create (x,y,obj_roca_pickup);
    roca.hspeed = random (50);
    roca.vspeed = random (50);
}

