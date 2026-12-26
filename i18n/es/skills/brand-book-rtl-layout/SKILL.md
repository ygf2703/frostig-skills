---
name: brand-book-rtl-layout
description: Estructura y diseño del propio documento del manual de marca en RTL completo: orden de capítulos, retícula, portada y páginas de muestras.
category: brand
source: frostig.co.il skills library by Noam Frostig
---

Usa esta skill cuando compongas el documento del manual de marca después de que los capítulos de estrategia, color, tipografía y logotipo estén listos, o cuando un manual de marca existente parezca la traducción de una plantilla en inglés.

Datos a recopilar (pregúntalos una sola vez, todos juntos, si faltan): los capítulos aprobados (posicionamiento, voz, color, tipografía, logotipo), el formato final (PDF para correo, impresión o página web) y el tamaño de página (A4 horizontal es el valor recomendado por defecto para leer en pantalla).

Orden de capítulos (el flujo estándar; desviarse solo con un motivo):
1. Portada: nombre de la marca, el logotipo, promesa en una línea, colores de la marca, y nada más.
2. Pliego de apertura: la historia de la marca en 5-7 líneas, con la voz de la propia marca.
3. Estrategia: posicionamiento, promesa, valores, personas, personalidad.
4. Logotipo: versiones, espacio libre, tamaños mínimos, uso incorrecto.
5. Color: roles de la paleta, proporciones, tabla de contraste.
6. Tipografía: roles de las fuentes, muestra de la escala, reglas del hebreo.
7. Lenguaje visual adicional: estilo fotográfico, reglas de ilustración o patrón gráfico, iconos.
8. Voz: reglas de tono y reescrituras antes/después.
9. Aplicaciones: la identidad trabajando en puntos de contacto reales.
10. Página de cierre: datos de contacto, lista de archivos, versión y fecha.

Reglas de construcción en RTL (el corazón de la skill):
- La dirección no es un ajuste de alineación. Se construye el documento con dir="rtl" / encuadernación a la derecha desde la primera página: el logotipo en la portada se sitúa donde aterriza primero el ojo del lector hebreo (arriba a la derecha), la historia se lee de derecha a izquierda y los pliegos se abren desde el lado izquierdo.
- La retícula refleja las convenciones LTR: los márgenes exteriores en un libro hebreo van a la izquierda, los márgenes de encuadernación a la derecha. Se usan propiedades lógicas en CSS (margin-inline-start, padding-inline-end) o reglas reflejadas en el programa de maquetación, nunca un archivo en inglés dado la vuelta.
- Los números de página, los encabezados corrientes y el flujo de lectura se mueven de derecha a izquierda; las pestañas de capítulo se sitúan en el borde exterior (el izquierdo).
- Los diagramas, cronogramas y flechas dentro del manual fluyen en dirección hebrea: un diagrama de proceso empieza a la derecha y fluye hacia la izquierda.
- En páginas con contenido mixto (códigos hex, nombres de archivo en inglés, nombres de fuentes) se mantienen las secuencias latinas en LTR dentro del flujo hebreo: se aíslan en un span con .ltr o en un bdi para que los valores no se inviertan.

Diseño del propio manual: el manual debe vestir la marca que describe. Se diseña con las fuentes y la paleta de la marca, pero con contención: el manual es un escaparate, no un carnaval: un elemento de acento en cada pliego, espacio blanco generoso y muestras más grandes que la interpretación.

Páginas de muestras: las páginas de color muestran muestras a tamaño real con hex/RGB/nombre en hebreo; las páginas de tipografía muestran cada nivel a su tamaño real con una frase real de la marca; las páginas de logotipo muestran el diagrama del espacio libre con la x medida.

Exportación: PDF con fuentes incrustadas, RGB para un documento de pantalla (se anotan los valores CMYK aparte si la marca imprime), nombre de archivo con el formato brand-book-<brand>-v1.pdf, y la versión y la fecha en la página de cierre.

Resultado: el manual de marca compuesto en el formato elegido, RTL completo, vistiendo la marca, con los diez capítulos en orden.

Límites: sin elementos decorativos que no formen parte del propio lenguaje de la marca. No reduzcas las muestras para comprimir más texto: acorta el texto. Si un capítulo aún no está aprobado, déjalo fuera y marca el manual como borrador en lugar de enviar un marcador de posición.

Antes de presentarlo, comprueba: abre el archivo exportado y hojéalo como lector: cada pliego se lee de derecha a izquierda, ningún valor latino se invirtió, cada muestra está a su tamaño real y el manual usa solo las fuentes y colores de la propia marca.

Ejemplo: portada del manual de una marca de cafetería: el icono arriba a la derecha, «Café de buenos días» como línea de promesa en la Heebo 800 de la marca, una única franja terracota en la parte inferior y el número de versión pequeño en la contraportada.
