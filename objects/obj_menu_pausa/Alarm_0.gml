/// @description activado = 1
activado = true;

///minimap listas
/*
Guardar datos de pocision planetas
Lo que hacemos es guardar una lista con las coordenadas y escalas de los planetas
para poder dibujarlos luego en el menú de pausa usando la lista.
*/

ds_list_clear(global.lista_planetas);
ds_list_clear(global.lista_lunas);
ds_list_clear(global.lista_soles);

instance_activate_all();  //Importante activar todo antes de usar el codigo

with (obj_planeta)ds_list_add(global.lista_planetas,id);
for (i = 0; i < ds_list_size(global.lista_planetas); i++){
    planeta_x[i] = ds_list_find_value(global.lista_planetas,i).x;
    planeta_y[i] = ds_list_find_value(global.lista_planetas,i).y;
    planeta_w[i] = ds_list_find_value(global.lista_planetas,i).sprite_width;  
    planeta_col[i] = ds_list_find_value(global.lista_planetas,i).col;  
}

with (obj_luna)ds_list_add(global.lista_lunas,id);
for (i = 0; i < ds_list_size(global.lista_lunas); i++){
    luna_x[i] = ds_list_find_value(global.lista_lunas,i).x;
    luna_y[i] = ds_list_find_value(global.lista_lunas,i).y;
    luna_w[i] = ds_list_find_value(global.lista_lunas,i).sprite_width;  
    luna_col[i] = ds_list_find_value(global.lista_lunas,i).col;  
}


with (obj_sol)ds_list_add(global.lista_soles,id);
for (i = 0; i < ds_list_size(global.lista_soles); i++){
    sol_x[i] = ds_list_find_value(global.lista_soles,i).x;
    sol_y[i] = ds_list_find_value(global.lista_soles,i).y;
    sol_w[i] = ds_list_find_value(global.lista_soles,i).sprite_width;
}