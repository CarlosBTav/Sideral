/// @description

if(!global.pause and point_in_rectangle(x,y,obj_camera.x -global.view_w/1.5,obj_camera.y -global.view_h/1.5,obj_camera.x +global.view_w/1.5,obj_camera.y +global.view_h/1.5)){
	active = true;	
}
else active = false;

if(active){
	if (instance_exists(planeta_padre)){
		if(planeta_padre != noone and spawn_padre.diplomacia = diplomacias.guerra) estado = states.ataque;
	}
	
	script_execute(states_array[estado]); //El estado se define en cada objeto
	npc_corregir_path();
}