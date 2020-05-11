///@desc combate_encerrado
///@arg x/0
///@arg y
///@arg oleadas?
///@arg dificultad?

if(argument[0]==0)var xx=obj_camera.x;
else var xx=argument[0];

var yy = argument[1];

if(!instance_exists(obj_combate_cerrado))instance_create(xx,yy,obj_combate_cerrado);

if (instance_exists(obj_nave) and obj_nave.phy_position_y<yy and obj_combate_cerrado.activo=false){
	debug(ds_list_find_index(obj_combate_cerrado.lista,yy))
	if(ds_list_find_index(obj_combate_cerrado.lista,yy)=-1){
		with(obj_combate_cerrado){
			activo = true;
			ds_list_add(lista,yy);//Guardamos esta coordinada Y para saber que ya se ha hecho y no volver a llamar a este combate para esas coordenadas
			event_perform(ev_alarm,1);//Iniciar
			pausa(4,obj_camera.x,yy-400,1.4,obj_camera.x,yy);
		}
		return true;
	}
	else return false;
}
else return false; //False si la nave no ha activado el combate o si ya estaba activo