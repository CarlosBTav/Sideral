/// @description 

if(global.shield!=escudos.basic)instance_destroy();
if(instance_exists(obj_nave)){
	x=obj_nave.phy_position_x;
	y=obj_nave.phy_position_y;

	//recargar
	if (obj_nave.landed)global.escudo_health += 5;

	global.escudo_health = clamp(global.escudo_health,0,100)

	//Acción Escudo
	if(escudo_health <= 0){
		var colliding = collision_circle(x,y,escudo_radio,obj_padre_rocas,true,true);
		if(colliding !=noone){
			with(colliding)instance_destroy();
			scr_hit_escudo(0.5);
		}
	
		colliding = collision_circle(x,y,escudo_radio,obj_bala_enemiga,true,true);
		if(colliding){
			with(colliding)instance_destroy();
			scr_hit_escudo(0.5);
		}
	}
}