/// @description 
if(dinero_shake>0){
	dinero_offset = wave(-3,+3,0.12,0)
	dinero_shake-=0.5;
}

if(mouse_check_button_released(mb_left))alarm[1]=.8*room_speed;