/// @description coger mineral
var size;

if (instance_exists(obj_mineral)){
    if (point_distance(x,y,nearest.x,nearest.y)< 800){
        with (nearest){
            hp -=0.1;
            mining = true;
        }
    }
}

