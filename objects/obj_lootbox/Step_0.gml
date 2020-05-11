/// @description

image_angle ++;

if (instance_exists(obj_nave)){
    if (picked){
	    var dir = point_direction(x,y, obj_nave.x, obj_nave.y);
		var mov = point_distance(x,y, obj_nave.x, obj_nave.y)/spd;
		
	    x += lengthdir_x(mov,dir); 
	    y += lengthdir_y(mov,dir); 
		
	    if(spd > 1)spd-=0.5;
		
		//Destruir
		image_xscale *= 0.95;
		image_yscale *= 0.95;
		if(abs(image_xscale) < 0.01)instance_destroy();
    }
	
    else if (collision_circle(x,y,1000,obj_nave, false,true) and !picked){
		picked = true;
		coins(15)
		global.combustible ++;
		global.oxigeno ++;
    }
}