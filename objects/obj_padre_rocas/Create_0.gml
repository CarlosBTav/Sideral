//no colisionar con jugador
//scale = random_range (0.4,2.3);
scale = 1;
phy_angular_velocity = random_range(50,150) * choose(+1,-1);
image_xscale = scale * choose (1,-1);
image_yscale = scale * choose (1,-1);
image_index = 0
image_speed = 0;
//physics_apply_impulse (x,y,random_range(1000,1700),random_range(2000,2500));
