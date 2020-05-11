/// @desc transition(mode, targetroom?)
/// @arg Mode Elige un modo entre next, restart y goto.
/// @arg targetRoom? Establece targetroom cuando se usa el modo goto.

//Si usamos el modo flash recuerda que no tienes activado que diga que es "new room" para glado

with (obj_transition){
	if(argument[0]=trans_mode.flash){
		if (argument_count > 1)room_goto(argument[1]);//Cambiamos aquí porque el flash se da después de pasar
		paso_in = .008
		alpha = .18;
	}
	else {
		paso_in = paso_in_default;
	}
	
	mode = argument[0];
	if (argument_count > 1) target = argument[1];
}