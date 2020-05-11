/// @description
alpha -= 0.1;
if(alpha < 0)instance_destroy();
draw_set_alpha(alpha);
draw_circle_color(x,y,radio,col,col,false);