/// @description usar dentro de landing
/// @param ángulo
var rebote_max = 250;
var damage_max = 20; //Solo por ángulo
var damage,rebote,px,py,porcentaje_desvio;
var angle_hit=abs(argument[0]);

cooldown_damage = 10; //Para no recibir varios golpes seguidos

if(argument_count>0){
	if(angle_hit>180)var angle_hit=360-argument[0];
	
	porcentaje_desvio = min(angle_hit,180)/180; //El rebote y daño aumenta desde 0 hasta 90(En cualquier sentido),a partir de 90 el daño es el mismo,por eso fijamos el ángulo a 90 como max.Este valor está entre 0 y 1 al dividirlo entre su máximo.
	rebote = rebote_max * porcentaje_desvio;
	damage = damage_max * porcentaje_desvio * phy_spd_before_update/8;
}
else {
	rebote = rebote_max; //Si no especificamos el ángulo aplicamos el rebote máximo
	damage = damage_max;	
}

px=lengthdir_x(rebote,point_direction(other.x,other.y,x,y))
py=lengthdir_y(rebote,point_direction(other.x,other.y,x,y));

physics_apply_impulse(other.x,other.y,px,py);
scr_hit(damage);

