/// @function scr_hit_escudo
/// @description usar dentro de landing
/// @param damage

if(argument_count>0)var escudo_damage = argument[0];
else escudo_damage = 10;

escudo_alpha +=0.5;
global.escudo_health -= escudo_damage;