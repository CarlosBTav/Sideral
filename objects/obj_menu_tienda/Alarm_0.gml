/// @description Efecto mejora
//Lo hacemos aquí porque mientras estamos en la tienda no podemos acceder a las coordenadas de la nave

plataforma.desaparecer = true;

destacar(obj_nave,0,false,200,5,11,true)
destacar(obj_nave,0,false,150,5,11,true)
destacar(obj_nave,0,false,100,5,11,true)
audio_play_sound(snd_mejora,1,0)

repeat(60)
part_particles_create(ps_mejora,obj_nave.phy_position_x+random_range(-30,30),obj_nave.phy_position_y+random_range(-30,30),pt_mejora,1)