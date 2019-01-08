/// @description crear variables
/*
Objetos inventario:
0 -
1 -Pato
2 -
3 -
*/

showInv = false;
globalvar maxItems;  //Espacios totales
maxItems = 8;


//crear variables inventario
for (i = 0; i < maxItems; i += 1){
    global.inventario[i] = -1;
}
//crear variables cantidad de objetos por casilla de inventario
for (i = 0; i < maxItems; i += 1){
    global.inventarioCantidad[i] = 1;
}