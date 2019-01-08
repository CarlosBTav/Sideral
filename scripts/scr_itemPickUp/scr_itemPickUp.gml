//scr_itemPickUp(item);
for (i = 0;i < maxItems; i +=1){
    if (global.inventario[i] = argument0){
         global.inventarioCantidad[i] += 1;
         return(1); 
    }
}

for (i = 0;i < maxItems; i +=1){        
    if (global.inventario[i] == -1) // Busca un espacio vacio
    {
        global.inventario[i] = argument0;
        return(1);   //Rerturn (x) termina la función devolviendo x    
    }
}

return (0); //devolvemos 0 para decir que no se ha podido coger el objeto


/* Explicación de return:

Si hacemos return(loquesea),entonces la función acaba directamente.
Además devuelve ese "loquesea" de vuelta de manera que si hacemos:

       test = itempickup (2);
       
Ese test luego valdrá "1" o "0" dependiendo de si ha podido ponerse el objeto o no,
es decir; del return que hayamos devuelto.
*/ 
