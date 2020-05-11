if(planeta.mejoras ==0){
	planeta.mejoras=irandom_range(3,6);
	
	for(var i=0;i<planeta.mejoras;i++){
		#region Generar Mejora aleatoria no repetida
		do{
			var no_repetidos=true;
		
			//Asignar mejora aleatoria
			do{var mejora_random = irandom(mods.ultimo-1);}until(mejora_random!=escudos.ultimo and mejora_random!=armas.ultimo);
			
			if(mejora_random = global.arma or mejora_random=global.shield)no_repetidos=false;
			else {
				//Comprobar que no se repiten
				for(var z=i-1;z>=0;z--){
					if(mejora_random=planeta.mejora[z])no_repetidos=false;
				}
				with(planeta)mejora[i]=mejora_random;
			}
		}until(no_repetidos=true);
		#endregion
	}
}

for(var i=0;i<planeta.mejoras;i++){
	mejora_boton[i]=planeta.mejora[i] //El 3 lo descartamos porque es el tutorial.
}
