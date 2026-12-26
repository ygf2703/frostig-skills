---
name: publish-google-play
description: Publica un juego Frostig en Google Play Console con fichas de tienda en español e inglés, gráficos, declaraciones, clasificación de contenido, envío a revisión, publicación automática y comprobaciones diarias de estado. Úsala al subir una aplicación nueva o una actualización, completar la presencia en la tienda o seguir una revisión.
category: games
---
# Publicación en Google Play

## Cuándo se usa
- Cuando un paquete AAB firmado está listo y Noam aprobó subirlo a la tienda.
- Cuando se publica una actualización de una versión existente o se cambia la ficha de la tienda.
- Cuando se sigue una revisión y se informa solo si algo cambió.

## Antes de empezar
- El paquete pasó la skill de empaquetado: firmado, `versionCode` creciente, clave respaldada.
- La política de privacidad está en vivo en una dirección pública y actualizada para las funciones de esta versión.
- Todas las declaraciones se conocen de antemano: anuncios, público objetivo, contenido, recopilación de datos.
- Si falta un recurso, un texto o una aprobación, se para y se dice de antemano. No se inventa.

## Pasos
1. Crea o abre la aplicación en la consola y elige el nombre exacto que fijó Noam.
2. Sube el AAB al canal de distribución adecuado y comprueba que no hay errores bloqueantes.
3. Rellena la ficha de la tienda en español: nombre, descripción corta, descripción completa en lenguaje de jugador, no de desarrollador.
4. Añade la traducción al inglés con la misma calidad; no traducción automática en bruto.
5. Sube los gráficos: icono, imagen de cabecera y capturas de pantalla reales del propio juego.
6. Las capturas muestran juego real, no un mockup generado. Nada de rojo en el diseño, salvo logotipos de clientes.
7. Si los recursos gráficos se crearon con ayuda de IA, decláralo como se exige en la ficha de la tienda.
8. Elige categoría, datos de contacto públicos y países de distribución como se aprobó.
9. Rellena el cuestionario de clasificación de contenido (IARC) con honestidad según el contenido real del juego.
10. Fija público objetivo y edad; un juego con anuncios no se dirige a niños sin una comprobación especial.
11. Declara los anuncios y la recopilación de datos conforme a la política de privacidad.
12. Escribe notas de versión cortas en español e inglés: qué hay de nuevo, sin promesas innecesarias.
13. Recorre la lista de tareas de la consola hasta que no quede ningún elemento bloqueante abierto.
14. Envía a revisión solo tras la aprobación puntual de Noam, y elige publicación automática tras la aprobación si así se decidió.
15. Registra fecha de envío, versión y canal, y fija una comprobación diaria de estado por la mañana.

## Seguimiento de la revisión
- Se comprueba el estado cada mañana y se informa a Noam solo si algo cambió.
- Aprobación: se verifica que la ficha está en vivo, el enlace funciona y la versión correcta está disponible.
- Rechazo: se lee el motivo exacto, se corrige la raíz, no se reenvía a ciegas.
- Tras publicar se vincula la aplicación de AdMob a la ficha de la tienda y se actualizan los enlaces en los materiales de difusión.
- El vídeo de difusión y las publicaciones salen solo tras aprobación puntual, con un enlace real a la tienda.

## Reglas de oro
- Envío a revisión y publicación: solo tras la aprobación puntual de Noam, en cada versión.
- Prueba de principio a fin antes de la entrega: cada campo de la consola se comprueba, no se adivina.
- Nada de inventar en las declaraciones: lo declarado debe coincidir con lo que la aplicación hace de verdad.
- Un recurso real adjunto es el material mismo; capturas de pantalla reales del juego.
- Después de las 17:00, lo no urgente se pospone a mañana; un rechazo urgente de revisión se informa de inmediato.
- Informe de cierre: qué se hizo, qué no se envió, cómo se verificó.

## Qué cuenta como terminado (verificación)
- La aplicación se envió a revisión o se publicó, y el estado se ve en la consola, no solo «pulsé enviar».
- Ficha de la tienda en español e inglés completa, con gráficos y capturas reales.
- Las declaraciones, la clasificación y el público objetivo coinciden con el juego y la política de privacidad.
- Se fijó una comprobación diaria de estado, y el informe incluye lo que aún espera.

## Trampas
- Descripción de tienda que promete una función que aún no está en la versión: motivo de rechazo y decepción.
- Capturas de pantalla que no son del juego real o con texto engañoso.
- Declaración de «sin anuncios» cuando hay un SDK de anuncios en el paquete.
- Público objetivo demasiado joven que activa requisitos estrictos sobre anuncios y datos.
- Publicación manual olvidada tras la aprobación, cuando la intención era publicación automática, o al revés.
- Cambio del nombre de la aplicación sin aprobación; un nombre exacto que fijó Noam se queda como está.
