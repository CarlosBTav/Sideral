/// @description 
//Esperamos al evento alarma para que nos llegue los datos de attached

srf_water = surface_create(attached.radio_water*2,attached.radio_water*2);
srf_water_buffer = surface_create(attached.radio_water*2+20,attached.radio_water*2+20);
srf_water_final = surface_create(attached.radio_water*2+20,attached.radio_water*2+20);
