/// @arg enum_mejora

if(argument[0]<escudos.ultimo){
	global.shield=argument[0];
	debug("Cambiado Escudo")
}
else if(argument[0]<armas.ultimo and argument[0]!=escudos.ultimo){
	global.arma=argument[0];
	debug("Cambiada Arma")
}
else if(argument[0]<mods.ultimo and argument[0]!=armas.ultimo and argument[0]!=escudos.ultimo){
	var pos_libre= array_length_1d(global.array_active_mods);//No hace falta sumarle uno porque ya empieza en cero.
	global.array_active_mods[pos_libre]=mejoras_matriz[argument[0],3];
	debug("Añadido Mod" + string(mejoras_matriz[argument[0],0]))
}
else debug("Número mejora fuera de rango");
