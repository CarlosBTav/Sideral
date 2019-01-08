/// @desc transition(mode, targetroom)
/// @arg Mode Elige un modo entre next, restart y goto.
/// @arg targetRoom Establece targetroom cuando se usa el modo goto.

with (obj_transition){
	mode = argument[0];
	if (argument_count > 1) target = argument[1];
}