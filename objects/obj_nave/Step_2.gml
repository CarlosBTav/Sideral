/// @description Oxigeno update
//*1

///destruir nave si vida <= 0
if (global.hp <= 0) {
	instance_destroy();
}

///consumir oxigeno
if(landed==false)global.oxigeno -= 1/(room_speed * tiempo_consumo_oxigeno);

if (global.oxigeno < 1 and global.typ = false){
    texto[1] = "No..puedo....respirar."
    texto[2] = "Necesito oxígeno...No ruedo fensar clatament..." 
    texto[3] = "Me muero mamona"
    texto[4] = "Oxígeno agotándose!"
    scr_text(texto[irandom_range(1,4)],10,1280/2,35);
    alarm [3] = room_speed * 10;  //Borrar texto
}

if (global.oxigeno <= 0.5){
	transition(trans_mode.restart);
}
//else transition(trans_mode.off); //Esto desactivaria todo el rato las trancisiones

//if (global.oxigeno <= 0) instance_create(x,y,obj_GameOver);

/*
Notas:
-1:Lo añadimos aquí porque landed no se actualiza hasta que se llega al evento de colisión,
el cual se ejecuta tras el evento de step.
/*