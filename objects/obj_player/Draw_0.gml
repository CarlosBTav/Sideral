draw_self();
if (instance_exists(obj_mineral)){
    if (point_distance(x,y,nearest.x,nearest.y)< 800){
        if (keyboard_check(vk_space) and instance_exists(nearest)){
            xx = x + lengthdir_x(30,image_angle+90);
            yy = y + lengthdir_y(30,image_angle+90);
            xmine = nearest.x + lengthdir_x(20,image_angle+90);
            ymine = nearest.y + lengthdir_y(20,image_angle+90);
            
            draw_line_width_colour(xx,yy,xmine,ymine,5,c_orange,c_red);
        }
    }
}

