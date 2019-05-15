///scr_itemPickUp(item,quantity);
/// @param item
/// @param quantity

var item = argument[0];

if(argument_count > 1)var quantity = argument[1]; 
else var quantity = 1; //Si no se introduce cantidad será de uno por defecto


obj_glados.materiales_array[item] += quantity;

#region Sistema inventario antiguo (No activo)
/*
for (i = 0;i < maxItems; i +=1){
	if (global.inventario[i] = argument[0]){
	        global.inventarioCantidad[i] += 1;
	        return(1); 
	}
}

for (i = 0;i < maxItems; i +=1){        
	if (global.inventario[i] == -1) // Busca un espacio vacio
	{
	    global.inventario[i] = argument[0];
	    return(1);   //Rerturn (x) termina la función devolviendo x    
	}
}
*/
#endregion

obj_datos.alpha_pickup = 1;
obj_datos.pickup_number += quantity;

return (0); //Devolvemos 0 para decir que no se ha podido coger el objeto


/* Explicación de return:

Si hacemos return(loquesea),entonces la función acaba directamente.
Además devuelve ese "loquesea" de vuelta de manera que si hacemos: "test = itempickup (x);"
Ese test luego valdrá "1" o "0" dependiendo de si ha podido ponerse el objeto o no,
es decir; del return que hayamos devuelto.
*/ 
