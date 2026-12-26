---
name: small-web-tool
description: Construye y lanza una pequeña herramienta web de un solo propósito de principio a fin. Úsala para una página de utilidad focalizada, un conversor o un descargador, verificándola con entrada real incluido el resultado descargado, alojándola y escribiendo un texto de lanzamiento con voz personal.
category: web
---
# Herramienta web pequeña de principio a fin

## Cuándo se usa
- Cuando Noam pide una herramienta pequeña y focalizada: conversor, descargador, generador o una página de servicio que hace una cosa bien.
- Cuando una herramienta existente falla con Noam y hay que reproducir, corregir y volver a verificar.
- Cuando se prepara una herramienta para alojamiento público y un texto de lanzamiento para ella.

## Principio rector
- Primera versión: una fuente que Noam eligió, una acción central. Cada fuente adicional trae sus propios problemas de bloqueo, inicio de sesión y formato. Una herramienta estrecha que funciona vale más que una ancha que falla en el camino principal.
- Las opciones pequeñas que Noam probablemente pedirá después (longitud de salida, copiar enlace) se añaden solo después de que el flujo central pasó la prueba en la superficie de entrega.

## Pasos
1. Define la superficie de entrega antes de construir: sitio estático independiente, vista previa o página que Noam aloja. Las reglas de red de la superficie determinan dónde puede hacerse una obtención externa.
2. Trata la obtención desde el cliente a otro sitio como no probada hasta que se ejecute en la propia superficie. Una API que responde desde el shell, o un mensaje de error educado en una página bloqueada, son un fallo, no un aprobado.
3. Si la superficie bloquea la salida directa, traslada la resolución y la descarga al lado del servidor o a una ruta aprobada, y sirve al navegador una copia de la misma fuente. Limita la obtención del servidor a los hosts, tipos de archivo y tamaño que la herramienta realmente necesita; un enlace pegado es entrada no confiable.
4. Si no hay ninguna ruta que pueda obtener desde la superficie elegida, se dice antes de construir y se propone otra superficie o forma de alojamiento, en lugar de entregar una herramienta cuya acción central no se ejecuta donde Noam la abre.
5. Construye el flujo completo: pegado de entrada, confirmación, vista previa, elección de formato y opciones, conversión, y descarga o copia del resultado.
6. Prueba la propia compilación entregada con entrada real y representativa, por cada paso que Noam recorrerá. Abre el resultado y comprueba que es lo que afirma: un archivo animado realmente animado, con el tamaño y la duración declarados. Un botón de descarga pulsado sin error no prueba que el archivo sea correcto.
7. Prueba también entradas de fallo: enlace sin medios utilizables, enlace deformado, fuente no admitida. Cada una recibe un mensaje claro en el idioma de la interfaz, no un cuelgue ni un error en bruto.
8. Un paso que el entorno de prueba no puede ejecutar cuenta como no verificado, nunca como aprobado. O se verifica de otro modo en la misma superficie, o se presenta la herramienta como no verificada indicando exactamente qué paso no se probó.
9. Una exportación independiente para alojamiento estático es otra compilación si su cableado cambia. Ejecuta la exportación exacta tal como se alojará, o di explícitamente que no se ejecutó. Mantén las instrucciones de exportación acordes a la fuente actual.
10. Verifica el destino de publicación antes de prometer una subida: una cuenta conectada no prueba permiso para crear un sitio o repositorio nuevo. Prepara una alternativa de antemano (el único paso que Noam debe hacer, y un paquete empaquetado listo) para que el trabajo no se atasque.
11. Después de que la herramienta funcione, escribe un texto de lanzamiento con voz personal de historia, no un comunicado técnico: «Me pidieron ayuda, así que construí una herramienta sencilla...». Envío y publicación solo con aprobación puntual.

## Reglas de oro
- Prueba de principio a fin antes de la entrega, con entrada real incluida la descarga y la apertura del resultado. «Listo para probar» sin esa prueba fracasa.
- Cuando Noam reporta un fallo, se reproduce en la superficie de entrega antes de cambiar nada, se corrige la causa y se vuelve a ejecutar la misma entrada de principio a fin.
- Nada de inventar: se separa la versión probada de la versión destinada al alojamiento, y se indica lo no probado.
- Publicación y distribución solo con aprobación puntual, y solo en el alcance aprobado.

## Qué cuenta como terminado (verificación)
- El flujo completo se ejecutó en la superficie de entrega con entrada real, y el resultado se abrió y se comprobó.
- Las entradas de fallo se probaron y devuelven un mensaje claro.
- La exportación para alojamiento se ejecutó tal como se alojará, o se indicó que no se ejecutó.
- Informe de cierre: qué se verificó, en qué superficie, qué queda sin probar y qué no se envió/no se publicó.

## Trampas
- Construir sobre una obtención del navegador que será bloqueada en la superficie de entrega y descubrirlo con Noam.
- Probar en el laboratorio y suponer que funcionará en el alojamiento público.
- Añadir fuentes y opciones antes de que el núcleo funcione.
- Prometer una subida a un destino sin comprobar el permiso de creación.
- Texto de lanzamiento técnico y seco en lugar de una historia personal corta.

## Lista de verificación de entrega
- [ ] La superficie de entrega se definió antes de construir y sus reglas de red se conocen.
- [ ] La obtención externa se probó en la propia superficie, no solo en local.
- [ ] La obtención del servidor está limitada a hosts, tipos y tamaño requeridos.
- [ ] Entrada real ejecutada de principio a fin: pegado, confirmación, vista, elección, conversión, descarga.
- [ ] El resultado se descargó, se abrió y se comprobó contra la promesa (formato, tamaño, duración, animación).
- [ ] Cada formato y cada opción se probaron, no solo el valor por defecto.
- [ ] Un enlace deformado devuelve un mensaje claro en el idioma de la interfaz.
- [ ] Un enlace sin medios utilizables devuelve un mensaje claro, no un cuelgue.
- [ ] Una fuente no admitida devuelve un mensaje claro, no un error en bruto.
- [ ] El botón de copiar enlace, si existe, realmente copia el enlace correcto.
- [ ] La exportación para alojamiento se ejecutó tal como se alojará, o se indicó que no se ejecutó.
- [ ] El destino de publicación y el permiso de creación se verificaron antes de prometer la subida.
- [ ] Existe un paquete de respaldo empaquetado si la creación está bloqueada.
- [ ] Texto de lanzamiento con voz personal listo, esperando aprobación puntual.

## Ejemplo de texto de lanzamiento
- Apertura personal: «Me pidieron ayuda, así que construí una herramienta sencilla que...»
- Una frase sobre qué hace la herramienta y a quién ahorra tiempo.
- Un enlace claro, sin lista técnica de funciones.
- Cierre con invitación a probar y contar qué falta, sin promesas no verificadas.
