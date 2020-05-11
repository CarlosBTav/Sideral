/// @description variables inicio
can_spawn = true;
tiempoRespawn = 3;
alarm[0] = 2;
naves = 0;  //Naves en vuelo
navesmax = 5; //Numéro maximo de naves volando al mismo tiempo
hangar = 7; //Enemigos totales en el planeta

#region enum diplomacia
enum diplomacias{
	alianza,
	neutral,
	guerra
}
#endregion

diplomacia = diplomacias.neutral;
atacando = false;
escudo = false;

contando = false; //ver diplomacia en steps

tiempo_paz = 80; //En segundos

//Padre
planet_attached = instance_nearest(x, y, obj_planeta);
//Para no tener que estar consultando la varibale de escala del planeta padre
image_xscale = planet_attached.image_xscale;
image_yscale = planet_attached.image_yscale;

