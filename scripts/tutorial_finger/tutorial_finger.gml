/// tutorial_finger(x,y,time);
/// @param x
/// @param y
/// @param time

var time = argument[2];

var finger = instance_create(argument[0],argument[1],obj_gui_finger);

with (finger){
	alarm[0] = room_speed * time;	
}
