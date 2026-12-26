---
name: hebrew-brand-typography
description: Construye un sistema tipográfico hebreo para un manual de marca: funciones de Heebo y Assistant, escala, pesos y reglas para combinar con texto latino.
category: brand
source: frostig.co.il skills library by Noam Frostig
---

Usa esta skill para el capítulo de tipografía de un manual de marca hebreo, o cada vez que los materiales de una marca mezclen fuentes, tamaños y pesos sin sistema.

Datos a reunir (pídelos una vez, todos juntos, si faltan): dónde aparece principalmente la marca (web, imprenta, presentaciones, redes sociales), si hay textos largos de lectura (artículos, informes), y cualquier fuente que el propietario ame u odie.

Funciones de las fuentes (sistema por defecto: se cambia solo con justificación documentada):
- Heebo es la fuente de titulares y display: pesos 700-900 para titulares, 500 para subtítulos. Es geométrica, estable y se lee con autoridad en tamaños grandes.
- Assistant es la fuente de texto: 400 para el cuerpo, 600 para énfasis, 300 solo para texto grande y tranquilo. Sus formas ligeras y humanistas se mantienen legibles en párrafos largos y tamaños pequeños.
- Ambas fuentes cubren hebreo y latín, así que una frase bilingüe se asienta en la misma familia sin una costura visible. El latín se mantiene en la misma familia, salvo que el manual de marca fije un emparejamiento latino deliberado.
- Ambas se cargan desde Google Fonts con subset hebreo; en CSS se definen reservas: font-family:'Heebo',Arial,sans-serif.

Escala de tamaños: una sola proporción para toda la marca. Por defecto: escala modular de 1.25 desde un cuerpo de 18px: pie auxiliar 14px, cuerpo 18px, H4 de 22px, H3 de 28px, H2 de 35px, H1 de 44px, display de 55px en adelante. La escala elegida se documenta en el manual con un ejemplo vivo para cada nivel, con palabras reales de la marca, nunca lorem ipsum.

Reglas específicas del hebreo (aquí es donde la mayoría de las marcas hebreas se rompen):
- Altura de línea: 1.6-1.75 para texto corrido, 1.15-1.25 para titulares. Las letras hebreas son densas y compactas; las líneas pegadas en texto corrido se convierten en franjas.
- Nunca se espacian las letras en hebreo (letter-spacing). Un espaciado que parece refinado en latín rompe las formas de las palabras en hebreo. ¿Hace falta aire? Se aumenta el tamaño o el peso.
- La negrita existe: se usa Heebo 700/900 o Assistant 600/700. Nunca se simula la negrita con contorno o doble impresión.
- Los números y las secuencias latinas dentro de texto hebreo se quedan LTR: se envuelven en un span con la clase .ltr (direction:ltr; unicode-bidi:embed) o en bdi, para que «מבצע 50% עד 30.11» no se invierta.
- La puntuación pertenece a la frase hebrea: el punto al final de la frase se asienta en el extremo izquierdo de la línea en RTL, comillas al estilo hebreo, y el guion entre números: se decide y se documenta en el manual.
- Alineación: el texto hebreo se alinea a la derecha o se centra, nunca justificado con grandes huecos entre palabras, y nunca texto corrido alineado a la izquierda en una página RTL.

Proceso:
1. Asigna las funciones de las fuentes y documéntalas en una tabla: nivel / fuente / peso / tamaño / altura de línea.
2. Construye la muestra de la escala con frases reales de la marca.
3. Escribe las reglas específicas del hebreo como lista de haz/no hagas de la marca, con un pequeño ejemplo visual para cada regla.
4. Añade los ejemplos de texto mezclado que la marca necesita de verdad: precios, fechas, números de teléfono, nombres de producto en inglés.

Resultado: el capítulo de tipografía: tabla de funciones, muestra completa de la escala, reglas del hebreo con ejemplos y un fragmento CSS que implementa el sistema (dir="rtl", propiedades lógicas como margin-inline-start y la clase .ltr).

Límites: como máximo dos familias de fuentes en el sistema. Cada tamaño del manual debe venir de la escala documentada, sin tamaños únicos. Si un medio de verdad no puede usar Heebo o Assistant (cliente de correo, plataforma cerrada), la reserva (Arial Hebrew o sans del sistema) se define en el manual en lugar de dejar que derive.

Antes de presentar, comprueba: cada nivel de la tabla aparece en la muestra, ningún texto hebreo tiene las letras espaciadas, y al menos una línea de ejemplo mezcla hebreo con números y una palabra en inglés sin romper la dirección.

Ejemplo: una marca de consultoría financiera: H1 «הכסף שלך, בסדר» en Heebo 800 de 44px y altura de línea 1.2, cuerpo en Assistant 400 de 18px y altura de línea 1.7, y el número «12.4%» envuelto en .ltr dentro de la frase hebrea.
