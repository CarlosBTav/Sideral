/// @description 
if(activo and !npc_onscreen() and alarm_get(0)<0)alarm[0]=2;
if(activo)loopear_nave();