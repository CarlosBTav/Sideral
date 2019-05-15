/// @description Variables
orbitando = true;  //Mientras la nave no toque a la luna está estará orbitando
angulo = 0; //provisional hasta que se inicie la alarma 0
alarm[0] = 1;
ss = random_range(1,2);
image_xscale = ss;
image_yscale = ss;
vrotacion = random_range (5,20);
luna1 = 0; //Si luna1 deja de ser 0 será porque estamos en la luna 2 y usaremos este dato para comprobar que no colisionan las lunas
inercia_aplicada = false; //Para aplicarle la inercia de velocidad a la luna una sola vez cuando deje de orbitar
spd_x = 0;
spd_y = 0;



fix = physics_fixture_create()
physics_fixture_set_circle_shape(fix, sprite_width/2)
physics_fixture_set_density(fix, 0.5)
physics_fixture_bind(fix, id)
physics_fixture_delete(fix)

