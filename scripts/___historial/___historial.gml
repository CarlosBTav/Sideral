/// @description Historial
/* 
//**2018**
·1/10: 
    -Ahora los minerales se generan como objetos no físicos en vez de dibujarse desde un solo objeto.
·2/10: 
    -Mejorada la creacion de lista de planetas en obj_pausa.
    -En obj_glados eliminar las listas de obj_pausa solo si activado = 1; es decir; si no existian no intentar borrarlas para no dar error.
    -Trabajando en añadir torretas y crear un script para crear attacheds_phy
·3/10:
    -Now astroneer can only shoot minerals near them
    -Working on scripts for attached objects(create_attached and attached_step)
·4/10:
    -[Fix]obj_glados, step event1: Ya no se divide entre cam_suavidad si esta es 0 para que no de error.
    -[New]añadidos arbustos y arboles secos,cactus y dunas.
    -[Fix]Reparado aparición de volcanes.
    -[Mejora]El número de objetos por planeta se multiplica por la escala de este
    -[New]Añadidos terrenos elevados para agua: Problema: Demasiado costosos a nivel rendimiento
·8/10:
    -[Add]Automatizando la generación de terrenos elevados en los planetas de agua.Añadidos varios tipos de modelos de terrenos elevados entre los que elegir.
·9/10:
    -[Mejora]Añadido objeto "obj_planeta_fix_aux" para crear colision para los terrenos elevados.Espero cambiarlo en el futuro.En el objeto nave añadido colision con este obj tambien.
·10/10:
    -[Change]He borrado el objeto que creé ayer "obj_planeta_fix.." y ahora la fixture para terrenos elevados se crea en el planeta como parte de este
·11/10:
    -[Fix]Fixed script attached_step by passing "i" throug the script inside it y algun que otro toqueteo para que vaya bien.
·13/10:
    -[Fix]Arreglado humo que no paraba de emitirse (En el evento step de la nave de particulas solo se aplicaba si W=1,ese era el problema)
    -[Fix]Arreglado color suelo en planetas de lava->responsables eran las variables col_r/col_g/col_b en planetas ya que draw_back los cambiaba en los volcanes.
    -[change]Cambios en el codigo de "daño en contacto con agua"->Hay que arreglarlo
    -[Add]Ahora los escudos de los planetas enemigos te retienen y los misiles se estrellan con mas cosas
    -[Fixed]Bug al disparar y morir al mismo tiempo->Arreglado pasando las variables desde la nave a la bala.
    -[New]Antenas enemigas.
    -[Improve]spawn balas.
    -[improve]spawn de enemigos y escudos de planeta enemigo que solo aparece si está en guerra.
·23/10:
    -[Fix] Ya funciona el sistema que detecta si estás sobre líquido.
    -[Add] Añadidas particulas de salpicadura de agua junto al script "collision_line_circle_point"
    -[Fix]Bug con texto por oxigeno que se buegaba: El error venia de una variable mal escrita en la parte de consumir oxigeno del step en nave.
    -[Improve]Mejorado el sistema de posibilidades de aparicion de cada planeta en un porcentaje de 100 con variables.
    -[New]El mapa del menu se centra en la nave al abrirse.
·28/10:
    -*Desactivado temporalmente trail de naves enemigas por bajo rendimiento
    -[New]Nuevo icono de apk para android    
    -[Fix]Arreglado seguimiento de las torretas a la nave.
    -[Change]Disminuido el deslizamiento minimo para deslizar entre pestañas para que sea más comodo.
    -[New]Particulas de chispas de lava en los planetas de lava.
    -[fix]Pocision volcanes que estaban metidos dentro de la tierra.Ahora la distancia es de radioDist+100(Por alguna razon no vale con + 50)
    -[Fix]altura de astronauta en planetas liquidos
·23/11:
    -Añadido control joystick
·31/12:
    -[Improve]Quitadas algunas cosas como el limite de velocidad de scripts generales y los he puesto en un step de la nave.
	-[Improve]Empezado a implementar un nuevo sistema de botones NO basado en teclas virtuales que me permite mayor flexibilidad.
	-[Improve]Cambiado totalmente el sistema en el que se llama a los modos de control y estados usando enumeradores(Fuente del tutorial: https://www.youtube.com/watch?v=DYkJ91eg67Y )

//*2019*
·3/1:
	-[Fix]Referencia a hp en el daño de la bala enemiga en el objeto nave. La variable hp debia ser global.
	-[Fix]Ahora en el begin step se establece que impulsando y landed son falsos y luego se cambiaran en su respectivos lugares.Así evitamos falsos positivos y somos más precisos.
	-[Change]El nuevo sistema de botones se ha mudado al objeto glados y ahora usa unos objetos diferentes a los que se usan para el sistema antiguo de virtual keys que sigue funcionando igual.
	-[Fix]El rectangulo de tinte rojo que hacia el sol no giraba al girar la cámara.He pasado a dibujarlo en la GUI, así no hay que preocuparse por el movimiento de la cámara.
·4/1:
	-[Change]Eliminado los objetos de screenshake.Ahora funcionan mediante script que es mejor.
	-[Change]Ahora la cámara se controla a través del objeto cámara en vez de desde Glados.
	-[Add]Añadidos nuevos sonidos especiales
	-[Fix]Arreglado atmosferas que no se veian.Por lo visto el begin draw no se dibuja, probablemente porque el background lo cubre.
	-[fix]Arreglado tinte que volvia roja la nave porque la vida se pasaba de la vida máxima por no estar clampeada y eso arruinaba el calculo.
·5/1:
	-[Improve]Icono retocado para que sea más simétrico.
	-[Change]renovado objetos fade por 'obj_transition' en uno solo más compacto y que se llama desde el script 'transition()'
	-[New]Añadido control del viewport[1] desde el obj_camera como cámara secundaria de debug.
	-[change]Rediseñado el sistema de spawneo de rocas en el objeto spawneador.Ahora el cometa no se dirige a la nave sino al centro de la pantalla(Y así se evita un posible crash).
	-[change]Tinte sol pasado al objeto cámara(Y desactivado para el menú)
	-[new]Añadido a cámara control para cuando esté en la room menú
	-[change]Rediseñado el menú de inicio
	-[new]Añadida prevención de spawneo de planetas colisionando entre ellos en 'obj_inicio'
	-[new]Reorganizados scripts para generación de planetas
·8/1:
	-[new]Añadido portal de trancision entre niveles.
	-[change]Menu pausa ahora es creado por glados en el evento create.
	-[new]Efectos de feedback al botón de pulsar para empezar.
·9/1:
	-[change]Solo creamos a glados al principio del juego y es persistente(Antes habia uno por habitación y eso generaba conflicto)
	-[change]Ahora los botones los genera proporcionalmente a la GUI glados.
*/
