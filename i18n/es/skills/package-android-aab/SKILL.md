---
name: package-android-aab
description: Empaqueta un juego HTML5 de un solo archivo como Android App Bundle (AAB) firmado con un envoltorio WebView ligero, targetSdk/minSdk correctos, un keystore de subida separado por aplicación y versionCode creciente. Úsala al preparar un juego Frostig para subirlo a Google Play o al recompilarlo para una actualización.
category: games
---
# Empaquetado de AAB para Android

## Cuándo se usa
- Cuando el juego se aprobó en la vista en vivo y Noam aprobó empaquetarlo para la tienda.
- Cuando se publica una versión de actualización de un juego ya publicado.
- Cuando hay que comprobar que el paquete está firmado, es válido y está listo para subir a Play Console.

## Enfoque
- Envoltorio WebView local y ligero alrededor del archivo del juego, sin capas innecesarias.
- El juego en sí sigue siendo un único archivo dentro de los recursos de la aplicación (`assets`).
- Si una herramienta externa de empaquetado está bloqueada (descargas, red, versiones), se pasa a un envoltorio local y no se atasca.
- No se modifica el juego durante el empaquetado; una corrección de contenido vuelve a la skill de construcción y a una nueva prueba.

## Pasos
1. Verifica que el juego pasó la prueba headless y el feedback de Noam antes de tocar el empaquetado.
2. Fija un identificador de paquete estable y único para la aplicación. Tras publicar no se puede cambiar.
3. Fija un `minSdk` conservador que cubra dispositivos comunes, y un `targetSdk` actualizado según el requisito de la tienda.
4. Define un nombre de versión legible para humanos (`versionName`) y un número de versión entero (`versionCode`).
5. En cada subida nueva se sube el `versionCode`, aunque solo hayas cambiado texto o icono.
6. Construye el envoltorio WebView: carga del archivo local, JavaScript activado, pantalla completa.
7. Conecta solo puentes mínimos: anuncios, vibración, guardado; cada puente documentado y cercado.
8. Icono, nombre de aplicación y pantalla de apertura de la marca real, sin rojo en el diseño.
9. Crea una clave de firma (upload keystore) separada para cada aplicación. No se comparte clave entre juegos.
10. Construye un AAB firmado en modo release, no debug, y revisa su contenido antes de subir.
11. Instala o ejecuta el paquete en la medida en que el entorno lo permita, y juega una ronda completa.
12. Empaqueta la entrega: AAB, gráficos de tienda, textos y archivo de notas de versión.

## Clave de firma: el manejo más sensible
- La clave es separada por aplicación, con una contraseña fuerte que no se escribe en el código ni en el repositorio.
- Se respalda el archivo de la clave en dos lugares separados nada más crearla, antes de la primera subida.
- No se envía clave ni contraseña por chat, correo ni dentro de un paquete que se distribuye.
- Las actualizaciones deben firmarse con la misma clave; perder la clave puede bloquear las actualizaciones.
- En el informe solo se indica que la clave se creó y se respaldó, sin rutas sensibles ni contraseñas.

## Comprobaciones del paquete
- El paquete está firmado con la clave correcta y en modo release, y la firma se comprobó con una herramienta oficial.
- El `versionCode` es mayor que el de la última versión subida, y el `versionName` coincide con las notas.
- El juego carga desde los recursos locales también sin red, y todas las pantallas funcionan.
- El botón atrás de Android se comporta con lógica y no cierra el juego a mitad de nivel.
- Girar la pantalla, pasar a segundo plano y volver no reinicia el progreso.
- El tamaño del paquete es razonable; los recursos pesados se comprimen o se retiran si no se usan.

## Reglas de oro
- Prueba de principio a fin antes de la entrega: un paquete que no se ejecutó no se entrega como «listo».
- Nada de inventar: si la compilación falla o falta una herramienta, se dice de antemano y se propone una alternativa.
- Subir a la tienda es publicar: solo tras la aprobación puntual de Noam.
- Un recurso real adjunto es el material mismo; no se sustituye un logotipo o música por gráficos generados.
- Después de las 17:00, lo no urgente se pospone a mañana.
- Informe de cierre: qué se hizo, qué no se envió, cómo se verificó.

## Qué cuenta como terminado (verificación)
- Existe un archivo AAB firmado, con versión y `versionCode` documentados en el informe.
- La clave está respaldada en dos lugares, y eso se verificó, no solo se planificó.
- El juego se jugó desde el paquete o el envoltorio, y el resultado quedó registrado.
- Lo que no se verificó en un dispositivo real se indica explícitamente como no verificado.

## Trampas
- Reutilizar el `versionCode`: la tienda rechaza la subida.
- `targetSdk` más antiguo que el requisito actual: la subida se bloquea en el último momento.
- Una clave para todos los juegos, o una clave sin respaldo: riesgo innecesario para todo el catálogo.
- Permisos innecesarios en el manifiesto que despiertan preguntas en la revisión y en Data safety.
- WebView que carga desde la red en lugar de los recursos, y se rompe con un jugador sin conexión.
- Cambiar el identificador de paquete tras publicar pensando que «es solo un nombre»: es una aplicación nueva.
