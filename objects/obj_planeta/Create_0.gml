/// @description Ponemos todo a 0 para que no de error mientras se transfieren las variables.
//El planeta y sus propiedades se definen con los scripts de creación de planeta llamado desde obj_inicio o desde el codigo de creación de cada objeto en la room para los planetas que queremos definir/colocar manualmente

masa =0;
colonizado = false;
enemigo = false;
indicadorExists = 0;
planeta_liquido = false;
planeta_lava = false;
montes = 0;
montesf = 0;
edificios = 0;
volcanes = 0;
minerales = 0;
terrenos_elevados = 0;
tipo_planeta = planetas.normal;
planeta_liquido = false;
escudo = false;
atacando = false;
in_bg = false;
mejoras=0; //Establece las mejoras que tiene el planeta y se declara en el menu tienda

offsetDist = 640 * image_xscale;  //radio para poner cosas (Un poco dentro del planeta)
radioDist = 660 * image_xscale; // Para crear la fixture
dist_atmosfera = 1200*image_xscale; //Para los asteroides que se ponen rojos y para saber en general cuando estamos dentro del rango del planeta
angulo = -90; //para poner los objetos en "attached objects"
radio_water=radioDist+38;

//Shader para poner negro el planeta cuando esté al fondo(DESUSO)
flash = -.5;
flash_q = shader_get_uniform(sh_saturation, "Position");


#region partciulas lava
//Particle System
part_sys_lava_sparkles = part_system_create();
part_system_depth(part_sys_lava_sparkles,-11);

//Particle
part_lava_sparkles = part_type_create();

//part_type_sprite(partPower,spr_humo,false,false,false);
part_type_shape(part_lava_sparkles,pt_shape_disk);
//part_type_scale(part_lava_sparkles,0.5,0.5);
part_type_size(part_lava_sparkles,0.05,.13,-0,0);
part_type_alpha3(part_lava_sparkles,1,.8,0);
part_type_colour2(part_lava_sparkles,c_yellow,c_red);
part_type_life(part_lava_sparkles,room_speed*3,room_speed*6);
part_type_blend(part_lava_sparkles,false);
part_type_direction(part_lava_sparkles,0,360,0,200);
part_type_speed(part_lava_sparkles,1,1.5,0,1);

part_emit_lava_sparkles = part_emitter_create(part_sys_lava_sparkles)
part_emitter_region(part_sys_lava_sparkles,part_emit_lava_sparkles,x,x,y,y,ps_shape_ellipse,ps_distr_linear);
#endregion