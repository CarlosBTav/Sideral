# Validación de la prealfa de Sideral

## Integridad de los recursos

En PowerShell, con Node.js 24 y sin instalar paquetes, ejecuta desde la raíz del proyecto

```powershell
Set-Location 'C:\Dev\_Personal\Sideral'
node tools/check-project.cjs
```

El comprobador lee el manifiesto y los metadatos de GameMaker. Contrasta los identificadores, las carpetas, el orden de scripts e instancias, los archivos de eventos, los códigos de creación y los recursos gráficos y de sonido. Comprueba la presencia de los archivos, sin compilar GML ni decodificar los medios.

La revisión del 12 de diciembre de 2026 contó 405 recursos, 108 scripts declarados, 288 eventos, 283 instancias y 133 fotogramas. Había **seis referencias GML sin archivo** en la copia original. Dos corresponden a salas, tres a instancias y una a un script. El comprobador imprime las rutas concretas. Falta confirmar en GameMaker si eran bloques vacíos o si se perdió código.

El modo normal admite esas ausencias conocidas y falla ante cualquier otra ausencia que comprueba. Con `node tools/check-project.cjs --strict` también falla por las conocidas. La copia revisada devuelve 0 en modo normal y 1 en modo estricto.

## Pruebas pendientes en GameMaker Studio 2

En una copia de trabajo, comprueba los avisos al importar antes de aceptar conversiones del formato histórico. Conserva los originales para comparar cualquier cambio del editor.

1. Empieza una partida. Abre y cierra la pausa dos veces. El fondo debe desplazarse y el minimapa debe conservar los planetas. El menú persistente obtiene las capas al entrar en la sala de pausa.
2. Completa un objetivo en el primer nivel y otro en el segundo. Cada notificación debe coincidir con la fila correspondiente del menú. El nivel activo determina la lista que consultan ambas vistas. En una sala sin objetivos, comprueba que el mensaje se centra sin errores de índice.
3. Durante el fin de partida intenta abrir la pausa. Debe quedar bloqueada hasta reiniciar el nivel y recuperar el control. Después debe funcionar de nuevo y mostrar los objetivos reiniciados.
4. En escritorio, usa la tecla `1` para avanzar por los niveles. Comprueba el mapa al llegar a cada uno y verifica que el atajo se detiene en el nivel procedural. Las listas del mapa se vacían y rellenan en la alarma de la nueva sala.

## Otros pendientes

- Antes de exportar, verificar el entorno de compilación en una copia. La configuración Android histórica declara SDK mínimo 16 y SDK de compilación y destino 28.
- El primer objetivo procedural conserva un texto provisional en `objects/obj_glados/Create_0.gml`. Falta decidir su contenido y la condición que lo completa.

## Objetivo de publicación · 14 de diciembre de 2026

Distribuir la prealfa por el canal de pruebas internas de Google Play, aun con contenido incompleto. Mantener producción cerrada. Registrar cada fallo con versión, modelo de móvil, versión de Android y pasos para reproducirlo.

1. Abrir una copia en GameMaker con exportación Android. Revisar los seis avisos del validador. Confirmar en el editor si falta lógica o si las referencias corresponden a eventos vacíos. Antes de convertir el formato, guardar una instantánea del proyecto.
2. Actualizar el entorno de compilación Android. El proyecto declara API 28. Preparar una exportación con API objetivo 36 o superior según los [requisitos de Google Play](https://developer.android.com/google/play/requirements/target-sdk). Verificar que la versión de GameMaker y sus extensiones admiten ese destino y que las bibliotecas nativas son compatibles con [páginas de memoria de 16 KB](https://developer.android.com/guide/practices/page-sizes).
3. Elegir un identificador de aplicación definitivo. Generar un Android App Bundle firmado de lanzamiento y conservar la clave de subida fuera del repositorio. Incrementar el código de versión en cada entrega.
4. En Play Console, crear el juego y abrir Pruebas internas. Añadir los correos de prueba, configurar Play App Signing, cargar el AAB y añadir notas con las limitaciones conocidas. Resolver los avisos que impidan el lanzamiento y publicar solo en el canal interno.
5. Compartir el enlace de participación con los testers. Comprobar instalación desde Google Play, controles, pausa, reinicio, cambio de nivel y reanudación después de bloquear el móvil. Repetir con una actualización sin desinstalar.
6. Antes de ampliar la distribución, revisar licencias de recursos, permisos, privacidad, seguridad de datos, clasificación y requisitos de la cuenta. Consultar la [guía de pruebas](https://support.google.com/googleplay/android-developer/answer/9845334).
