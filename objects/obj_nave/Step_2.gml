/// @description Oxigeno update y Muerte
/// @description Oxigeno update y Muerte
//*1

///destruir nave si vida <= 0
if (global.hp <= 0)instance_destroy();

#region Clamp O2 y combustible
global.combustible=clamp(global.combustible,0,global.combustible_max);
global.oxigeno=clamp(global.oxigeno,-1,global.oxigeno_max);
#endregion

#region Óxigeno(Consumir y asfixia)
if(landed==false)global.oxigeno -= 1/(room_speed * tiempo_consumo_oxigeno);

if (global.oxigeno < .5 and !instance_exists(obj_text)){
    texto[1] = "No..puedo....respirar."
    texto[2] = "Necesito oxígeno...No puedo pensar clarament..." 
    texto[3] = "Me asfixio.."
    texto[4] = "Oxígeno agotándose!"
    scr_text(texto[irandom_range(1,4)],4);
}

if(landed and global.oxigeno<0)global.oxigeno=0.1;

if (global.oxigeno <= -0.5){
	transition(trans_mode.restart);
	fading_por_asfixia = true
}

else if(global.oxigeno > 0 and fading_por_asfixia){
	transition(trans_mode.off); //Esto desactivaria todo el rato las trancisiones
	fading_por_asfixia = false;
	//obj_transition.alpha =1;
}
#endregion

/*
Notas:
-1:Lo añadimos aquí porque landed no se actualiza hasta que se llega al evento de colisión,
el cual se ejecuta tras el evento de step.
/*