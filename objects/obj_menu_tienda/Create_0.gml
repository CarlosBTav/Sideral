/// @description
gui_width = display_get_gui_width();
gui_height = display_get_gui_height();

dinero_shake=0;
dinero_offset=0;
dinero_offset=0;

icon_selected=1;
icon[0,0]=0;
icon[1,0]=0;

#region particulas mejora
//crear sistema particulas
ps_mejora = part_system_create()
part_system_depth(ps_mejora,layer_get_depth(layer));

//crear particula
pt_mejora = part_type_create()
part_type_shape(pt_mejora,pt_shape_flare);
part_type_alpha2(pt_mejora,.75,0);
part_type_blend(pt_mejora,bm_add)
part_type_size(pt_mejora,0.2,0.4,-0.005,0)
part_type_life(pt_mejora,60,70)
part_type_speed(pt_mejora,11,16,-.3,0)
part_type_direction(pt_mejora,0,360,0,0)
#endregion

#region Descripcion objetos tienda
//Inicializamos los enums de tal manera que cada uno tenga un número diferente para poder
//asignarlo luego al icon.
enum escudos{
	tutorial=0,
	basic,
	reflect,
	ultimo //Solo para contar y comprobaciones
}
enum armas{
	basic=escudos.ultimo+1,
	triple,
	ultimo
}

enum mods{
	more_life=armas.ultimo+1,
	more_spd,
	fuego_rapido,
	ultimo
}

//Matriz Mejoras [Mejora,Dato]
enum mejoras_datos{
	nombre =0,
	descripcion,
	sprite,
	script
}

#region NOMBRES(0)
mejoras_matriz[escudos.tutorial,0] = "Defensa Inerte";
mejoras_matriz[escudos.basic,0] = "Estandar";
mejoras_matriz[escudos.reflect,0] = "Reflector";

mejoras_matriz[armas.basic,0] = "Standard Shot";
mejoras_matriz[armas.triple,0] = "Triple Shot";

mejoras_matriz[mods.more_life,0] = "Boost de defensa";
mejoras_matriz[mods.more_spd,0] = "Turbo Speed";
mejoras_matriz[mods.fuego_rapido,0] = "Fuego Rápido";
#endregion

#region DESCRIPCIONES(1)
mejoras_matriz[escudos.tutorial,1] = "Esto apenas es un escudo. Defensa básica de la nave. Solo está activa mientras la nave esté en tierra.";
mejoras_matriz[escudos.basic,1] = "El escudo básico: Detén disparos que se dirijan a tu nave pero ojo con la energia del escudo: Parar proyectiles la agotará.";
mejoras_matriz[escudos.reflect,1] = "Devuelve los proyectiles enemigos.Obivamente los tuyos no te los va a devolver..Duh";

mejoras_matriz[armas.basic,1] = "Dispara dos proyectiles frontalmente.";
mejoras_matriz[armas.triple,1] = "Dispara tres poryectiles dispersados.Mayor cobertura pero menor daño.";

mejoras_matriz[mods.more_life,1] = "Aumenta la defensa de tu nave.";
mejoras_matriz[mods.more_spd,1] = "Añade un boost e incrementa la velocidad máxima de la nave.";
mejoras_matriz[mods.fuego_rapido,1] = "+90% tasa de disparo.\nRidiculamente OP,cosas del alfa.";
#endregion

#region Sprites(2)
mejoras_matriz[escudos.tutorial,2] = spr_icon_shield_basic;
mejoras_matriz[escudos.basic,2] = spr_icon_shield_basic;
mejoras_matriz[escudos.reflect,2] = spr_icon_shield_reflect;

mejoras_matriz[armas.basic,2] = spr_icon_gun_basic;
mejoras_matriz[armas.triple,2] = spr_icon_gun_triple;

mejoras_matriz[mods.more_life,2] = spr_icon_mod_more_life;
mejoras_matriz[mods.more_spd,2] = spr_icon_mod_more_spd;
mejoras_matriz[mods.fuego_rapido,2] = spr_icon_mod_fuego_rapido;
#endregion


#region objetos/scripts(3)
mejoras_matriz[escudos.tutorial,3] = obj_shield_tutorial;
mejoras_matriz[escudos.basic,3] = obj_shield_basic;
mejoras_matriz[escudos.reflect,3] = obj_shield_reflect;

mejoras_matriz[armas.basic,3] = scr_arma_basic;
mejoras_matriz[armas.triple,3] = scr_arma_split;

mejoras_matriz[mods.more_life,3] = mod_vida;
mejoras_matriz[mods.more_spd,3] = mod_max_speed;
mejoras_matriz[mods.fuego_rapido,3] = mod_fuego_rapido;
#endregion

#endregion