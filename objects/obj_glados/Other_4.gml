/// @description Crear cámara
if(!instance_exists(obj_camera)) {
	var camera = instance_create_depth(x,y,-999,obj_camera); //*1
	camera.foco = global.controlling;
}

global.alpha_gui =0.5;
global.gameover = false;

//Notas:
//*1:Parece que la profundidad no afecta para que se dibuje por encima de los botones