/// Devuelve false si no hay enemigos en pantalla o en los margenes.

var buffer = 1000; //Distancia extra a comprobar fuera de cámara

if(instance_exists(obj_npc_padre)){
	var nearest_npc = instance_nearest(obj_camera.x,obj_camera.y,obj_npc_padre);
	if(!point_in_rectangle(nearest_npc.x,nearest_npc.y,global.cam_x-buffer,global.cam_y-buffer,global.cam_x+global.view_w+buffer,global.cam_y+global.view_h+buffer)){ //añadimos una distancia extra de seguridad
		return false;	
	}
	else return true;
}
else return false;