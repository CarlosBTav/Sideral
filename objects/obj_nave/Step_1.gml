/// @description Inicializar variables y mods

//Landed(Para comprobar si estamos fijados a un planeta)
if(!physics_test_overlap(x, y, phy_rotation, obj_planeta))landed = false; //Si no está tocando ningún planeta actualizar landed a falso
//if(!physics_test_overlap(x, y, phy_rotation, obj_platform))global.menu_tienda = false; //Lo mismo.Ambos casos se activaran si procede más adelante comprobando que estén bien aterrizados con el script landed

#region Añadir mods
global.hp_max=global.hp_max_ship;//Primero la igualamos a la vida máxima de la nave y luego los mods lo cambian.
cooldown_time= cooldown_time_base;
for(var i=0;i<array_length_1d(global.array_active_mods);i++){
	script_execute(global.array_active_mods[i])
}
#endregion

//Estas variables se cambiarán a positivo más adelante en cada step si procede.
impulsando = false;
phy_linear_damping = 0;

cooldown_damage--;

phy_spd_before_update = phy_speed; //Se usa para comprobar la velocidad de choque en una colisión, ya que en la colisión ya se ha alterado la velocidad al ejecutarse el código.De momento se usa en el script de rebote dentro del script de aterrizar