---
name: build-html5-game
description: Construir un juego HTML5 en hebreo RTL en un solo archivo, con senda de niveles, capítulos, modos, logros, monedas y verificación headless. Úsala al crear o ampliar un juego Frostig para navegador o móvil, al prototipar un bucle de juego o al preparar un juego para empaquetarlo en WebView.
category: games
---
# Construir un juego HTML5 en un solo archivo

## Cuándo se usa
- Cuando Noam pide un juego nuevo, niveles nuevos, un modo de juego o una mejora de un juego existente.
- Cuando hace falta una vista previa en vivo para recibir comentarios antes de empaquetar para la tienda: primero se juega, luego se empaqueta.
- Cuando el juego está destinado a envolverse en WebView en Android y, por tanto, debe funcionar sin servidor y sin dependencias de red.

## Principio de estructura
- Un solo archivo `index.html`: HTML, CSS y JavaScript en el mismo archivo.
- Sin librerías externas y sin llamadas de red para el núcleo del juego.
- Los recursos reales adjuntos (música, logotipo, imágenes) son el material en sí: no se sustituyen por gráfica generada.
- Si un recurso falta o es débil, se dice de antemano y se pide material mejor. Nada de inventar un sustituto.
- Hebreo completo, `dir="rtl"`, fuente del sistema legible, números y temporizadores en LTR puntual cuando haga falta.

## Pasos
1. Define el bucle en una frase: qué hace el jugador, qué gana, qué pierde, qué recibe.
2. Dibuja la estructura de progresión: senda de niveles serpenteante, capítulos/mundos, un jefe cada ciertos niveles.
3. Fija de antemano una curva de dificultad numérica (tiempo de reacción, duración de la ronda, cantidad de elementos), de lo fácil a lo difícil.
4. Construye las pantallas: inicio, senda, juego, resultado, logros, ajustes. Una navegación clara, sin callejones sin salida.
5. Añade modos complementarios solo después de que el núcleo funcione: partida rápida, desafío diario, duelo.
6. Guarda el progreso en `localStorage` con una clave de versión, para que una actualización no borre a los jugadores.
7. Monedas: se ganan en el juego, se gastan en pista, continuación o cosmética. Sin economía que empuje a los anuncios.
8. Logros: 10–15, medibles, unos tempranos para animar y otros raros. Un aviso breve, que no bloquee el juego.
9. Sonido y vibración: WebAudio procedural y `navigator.vibrate`, con botón de silencio que se guarda.
10. Móvil primero: toque grande, `viewport` correcto, prevención de desplazamiento y zoom durante el juego, prueba en ancho estrecho.
11. Diseño limpio y sencillo, el mensaje en el centro. Sin rojo en los diseños, salvo los logotipos de clientes tal como son.
12. Prepara ganchos (hooks) para anuncios y tabla de resultados, pero el juego debe funcionar completo sin ellos.

## Contenido y dificultad
- Cada nivel se comprueba que sea resoluble en el tiempo asignado, no solo que «parezca razonable».
- Un temporizador demasiado corto mata la diversión: calibra contra un jugador real, no contra el desarrollador.
- El contenido repetido se marca y se recicla con inteligencia; si el banco es pequeño, se dice explícitamente.
- El nombre, el logotipo y la música del artista o la marca se quedan como Noam los fijó, sin «mejoras» por cuenta propia.

## Prueba headless antes de entregar
- Ejecuta pruebas automáticas (por ejemplo Playwright) sobre el archivo en sí, no sobre una copia.
- Cubre: carga sin errores de consola, inicio de nivel, victoria, derrota, guardado del progreso.
- Cubre: abrir un nivel bloqueado está prohibido, un logro se abre una sola vez, las monedas no bajan de cero.
- Cubre: el desafío diario cambia según la fecha, y el modo rápido no modifica el progreso de la senda.
- Captura pantallas en ancho móvil y revisa a ojo: solapamientos, texto cortado, botones fuera de pantalla.
- Lo que no se probó en un dispositivo real (sensación de ritmo, sonido, vibración) se indica como no verificado en el informe.

## Reglas de oro
- Prueba de principio a fin antes de entregar: no se entrega «listo para probar» sin haber jugado uno mismo.
- Nada de inventar: si algo no funciona o falta, se dice de antemano y se pide lo que falta.
- Publicar una vista previa en vivo o enviar fuera, solo tras aprobación puntual de Noam.
- Después de las 17:00, lo no urgente se aplaza a mañana.
- Informe de cierre: qué se hizo, qué no se envió, cómo se verificó.

## Qué se considera terminado (verificación)
- El archivo carga limpio, todas las pantallas son accesibles y se puede completar un nivel de principio a fin.
- El progreso, las monedas y los logros sobreviven a recargar la página.
- Todas las pruebas headless pasan, y el resultado se adjunta al informe con números.
- Noam jugó en la vista previa y dio comentarios, o se indica explícitamente que los comentarios aún están pendientes.

## Trampas
- Senda de niveles bonita pero ilegible: el jugador no entiende qué está abierto y qué bloqueado.
- Dificultad que salta bruscamente en mitad de un capítulo y provoca abandono.
- Guardado sin versión: una actualización de estructura rompe el progreso de los jugadores existentes.
- Dependencia de red o de una fuente externa que se rompe dentro de WebView sin conexión.
- Animaciones pesadas que ralentizan dispositivos débiles: comprueba el rendimiento, no solo la belleza.
- Añadir modos antes de que el bucle central sea divertido; un modo más no salva un núcleo aburrido.
