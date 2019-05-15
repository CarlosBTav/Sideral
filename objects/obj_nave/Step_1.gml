/// @description Inicializar variables

//Landed
if(!physics_test_overlap(x, y, phy_rotation, obj_planeta))landed = false; //Si no está tocando ningún planeta actualizar landed a falso

//Estas variables se cambiarán a positivo más adelante en cada step si procede.
impulsando = false;
phy_linear_damping = 0;