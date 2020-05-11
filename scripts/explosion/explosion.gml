/// @description explosion(size?,x?,y?)
/// @arg size?(1-10)
/// @arg x?
/// @arg y?

if(argument_count>0)var size = argument[0];
else var size = 1;

if(argument_count>1){
	var x_ = argument[1];
	var y_ = argument[2];
}
else{
	if(phy_active){
		var x_ = phy_position_x;
		var y_ = phy_position_y;	
	}
	else{
		var x_ = x;
		var y_ = y	
	}
}

if(!instance_exists(obj_explosion))instance_create_layer(0,0,"explosiones",obj_explosion);


//Creamos la primera explosión
_explosion(x_,y_,size)


//Creamos segunda explosión un poco después
with(instance_create_layer(0,0,"explosiones",obj_explosion_control)){
	alarm[0]=random_range(3,7);
	//if(size>5)alarm[1]=random_range(60,80);
	xx = x_;
	yy = y_;
}