---
name: website-preview-qa
description: Audita una vista previa de un sitio web antes de presentarla para juicio o reemplazo. Úsala para QA sistemático de clics en ordenador y móvil, enlaces rotos, botones muertos, revelados por hover/toque, formularios, descargas e informe de defectos.
category: web
---
# Revisión de vista previa de sitio web (QA antes del juicio)

## Cuándo se usa
- Antes de presentar una vista previa de un sitio a Noam para juicio, para compararla con otra versión o para aprobar el reemplazo de un sitio en vivo.
- Después de construir una página nueva, cambiar la navegación o añadir botones y enlaces.
- Cuando Noam dice "revisa cada botón y enlace antes de que yo juzgue": esta es la skill.
- Una vista previa que parece terminada pero tiene botones muertos desperdicia el juicio que se pidió. Se revisa antes, no después.

## Pasos
1. Mapea todos los elementos interactivos de cada página del alcance: navegación, botones, tarjetas, logotipos, imágenes que funcionan como enlace, filtros, menús, formularios, descargas, reproductores multimedia y revelados por hover/clic.
2. Haz clic de verdad en cada elemento en la vista previa renderizada, en ancho de ordenador y en ancho de teléfono. Leer solo el código no demuestra que un botón funcione: capas, scripts y maquetación responsive rompen un enlace que parece correcto.
3. Verifica que cada botón llega al destino que promete su etiqueta: páginas internas y anclas, sitios externos, páginas de producto, documentos, vídeos y acciones de contacto (correo, teléfono, mensaje).
4. Los formularios y enlaces de contacto se revisan por destino, no enviando. Solo se envía con datos de prueba que Noam aprobó para ese destino. Un formulario no enviado cuenta como "solo destino revisado", no como "entrega revisada".
5. Revisa números y titulares frente al contenido: un titular que promete un número de elementos, etapas o productos debe coincidir con lo que se muestra.
6. Revisa los revelados por hover en ordenador y su equivalente de toque en móvil. El contenido que solo aparece con hover debe ser accesible con toque, y un toque no debe activar por accidente el enlace de debajo.
7. Mientras haces clic, marca todo lo cortado, solapado, desconectado o visualmente roto en cualquiera de los anchos. Un defecto visual encontrado en la revisión es parte del resultado, no una tarea separada.
8. Corrige cada fallo dentro del alcance aprobado y después vuelve a hacer clic en los botones corregidos. Los elementos que Noam marcó como intocables (logotipos de terceros y sus colores) no se cambian: se informa de un fallo ahí en lugar de corregirlo.
9. Si la vista previa debe reemplazar un sitio en vivo, compara botón por botón con el sitio en vivo. Un botón que funcionaba en vivo y se rompió en la vista previa es una regresión, aunque el diseño sea mejor.
10. Verifica que la vía de acción principal de la página se ve y se puede clicar desde cada sección, no solo desde el titular.

## Reglas de oro
- Revisión de principio a fin antes de la entrega. No se entrega una vista previa a la revisión de Noam antes de haberla revisado nosotros mismos.
- Nada de inventar: no se afirma "todo funciona" a partir de una revisión parcial. Se indican páginas, anchos o botones no revisados y por qué.
- Trabajo solo sobre una copia/vista previa; no se toca el sitio en vivo sin aprobación específica.
- Enviar un formulario, mensaje o correo como parte de una revisión: solo con aprobación específica y con datos de prueba.

## Qué cuenta como terminado (verificación)
- Informe en números en los que se puede confiar: cuántos botones se clicaron, cuántos fallaron, qué se corrigió y se volvió a revisar, qué sigue fallando o no se pudo revisar.
- Cada botón revisado en ambos anchos, o indicado explícitamente dónde no.
- Enlaces rotos, destinos equivocados y revelados por hover/clic documentados y corregidos o informados como abiertos.
- Informe de cierre: qué se hizo, qué no se envió y cómo se verificó.

## Trampas
- Conformarse con leer el HTML y declarar que los enlaces están bien.
- Revisar solo en ordenador y perder un menú, un hover o un desbordamiento de tabla en móvil.
- Enviar un formulario real a un cliente como "prueba".
- Corregir el logotipo de un cliente o su color de marca para "alinear" el diseño.
- Informar "revisado" de una página que no se abrió, o contar un botón que se vio pero no se clicó.
- Olvidar descargas y archivos: un botón de descarga clicado sin error no demuestra que el archivo es correcto: se abre.

## Lista de verificación de clics
- [ ] Menú principal: cada elemento, incluidos submenús, en ordenador y en móvil.
- [ ] Botones de acción: cada botón en cada sección llega al destino que promete la etiqueta.
- [ ] Tarjetas e imágenes-enlace: clic en toda la superficie de la tarjeta, no solo en el texto.
- [ ] Logotipos: hover en ordenador, toque en móvil, sin activar el enlace de debajo.
- [ ] Filtros y búsqueda: cada opción devuelve contenido o un estado vacío claro.
- [ ] Formularios: destino revisado, campos obligatorios marcados, error claro en español.
- [ ] Descargas: el archivo se descarga, se abre y es el archivo que promete la etiqueta.
- [ ] Enlaces de correo, teléfono y mensaje: destino correcto, sin envío real.
- [ ] Anclas internas: desplazamiento a la sección correcta, sin ocultación bajo un encabezado fijo.
- [ ] Enlaces externos: se abren en el destino correcto y no en una página de error.
- [ ] Los números de los titulares coinciden con el número de elementos mostrados.
- [ ] Sin texto cortado, solapamiento ni desplazamiento horizontal en móvil.
- [ ] Comparación con el sitio en vivo cuando la vista previa debe reemplazarlo.

## Plantilla de informe
- Revisados: X botones y enlaces, en Y páginas, en ordenador y en móvil.
- Fallaron: Z, detalle breve de cada uno.
- Corregido y vuelto a revisar: detalle.
- Aún abierto o no se pudo revisar: detalle y motivo.
- No enviado: formularios y mensajes que no se enviaron como parte de la revisión.
