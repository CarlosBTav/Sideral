/// @description collision_line_circle_point()
//tecnica point in circle  
    
var dist = point_distance(x,y,attached.x,attached.y);
var incertidumbre = dist/2;
xx = x-lengthdir_x(dist,image_angle);
yy = y-lengthdir_y(dist,image_angle);

var colisionando = true;
while (!point_in_circle(xx,yy,attached.x,attached.y,attached.radioDist+50*attached.planeta_liquido)){ //Si el planeta es líquido el terreno está 50m por encima. Si no, al multiplicarse por cero se ignora ese offset.
    if (dist > 0)dist -= 10;
    else {
        colisionando = false;
        break;
    }
    xx = x-lengthdir_x(dist,image_angle);
    yy = y-lengthdir_y(dist,image_angle);
}

if(colisionando){
    repeat(10){  //He calculado que con 10 repeticiones ya es suficiente para acercarnos hasta 2 pixeles de precision desde una distancia inicial de 2000.
        xx = x-lengthdir_x(dist,image_angle);
        yy = y-lengthdir_y(dist,image_angle);
        if(point_in_circle(xx,yy,attached.x,attached.y,attached.radioDist+50*attached.planeta_liquido))dist -= incertidumbre;
        else dist += incertidumbre; 
        incertidumbre /= 2;
    }    
}

//return
var r;
r[0] = colisionando;
r[1] = xx;
r[2] = yy;
return r;
