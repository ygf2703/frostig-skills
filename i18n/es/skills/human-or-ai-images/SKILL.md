---
name: human-or-ai-images
description: Úsala al construir un paquete de imágenes para un juego de adivinar humano o IA: mitad fotos reales de fuentes con licencia libre, con crédito y licencia registrados, mitad imágenes de IA superrrealistas sobre los mismos temas, explicación honesta por imagen, compresión para el tamaño de la aplicación. Se activa con imágenes de humano o IA, paquete real frente a IA, stock gratuito con licencia, fotos realistas generadas por IA para un juego.
category: media
---
# Paquete de imágenes humano o IA

## Cuándo se usa
- Al construir o ampliar un banco de imágenes para el juego de adivinar «¿Humano o IA?»: el jugador adivina si una imagen se fotografió o se generó.
- Cuando hace falta un equilibrio justo: mitad reales, mitad IA, en los mismos temas y con un nivel de dificultad similar.
- No para imágenes promocionales de personas identificadas: para eso están real-asset-promo-media y las reglas de parecido.

## Pasos
1. Define temas y niveles de dificultad de antemano: por ejemplo retrato, animal, paisaje, comida, calle/ciudad, objeto de cerca. Para cada tema se planifican parejas, real e IA sobre el mismo tema, para que la adivinación no se decida por el tema en sí.
2. Mitad reales solo de fuente libre: bancos de imágenes con licencia libre para uso comercial en una aplicación. Para cada imagen se registran fuente, autor/crédito según se requiera, tipo de licencia y enlace a la licencia o a la página de la imagen.
3. No se toma una imagen real sin licencia clara, aunque se haya encontrado en una búsqueda de imágenes. Duda sobre la licencia: se salta a otra imagen, no se adivina.
4. No se usan rostros de personas identificadas o famosas en las imágenes reales, ni imágenes con logotipos o marcas destacados que delaten el origen o creen un problema de marca registrada.
5. Mitad IA superrrealistas en los mismos temas: prompts orientados a una foto real —luz natural, imperfecciones leves, profundidad de campo fotográfica— sin señales de IA exageradas que hagan la adivinación demasiado fácil, y sin perfección plástica.
6. Revisa cada imagen de IA a tamaño completo: manos/dedos, texto y letreros, reflejos, simetría. Defecto demasiado visible: se genera de nuevo o se clasifica deliberadamente como nivel de dificultad fácil, no por error.
7. Equilibrio de dificultad: se mezclan fáciles, medias y difíciles en ambas mitades. Si todas las de IA son fáciles y todas las reales difíciles, el juego enseña lo contrario de la intención.
8. Explicación honesta para cada imagen: para cada elemento se escribe la respuesta (real/IA) y una explicación breve y honesta: qué lo delata o por qué es difícil saberlo. La explicación debe ser cierta para la imagen en la práctica, no una plantilla genérica.
9. No se inventa una señal que no esté en la imagen. Si una imagen de IA está totalmente limpia, la explicación lo dice con honestidad e indica qué se podría haber comprobado aun así.
10. Metadatos ordenados para cada elemento: identificador, tema, nivel de dificultad, respuesta, explicación y, en las reales, también crédito + licencia + fuente. Sin esto, el paquete no se puede mantener ni auditar para la tienda.
11. Nombres de archivo neutros que no delaten la respuesta al jugador o al desarrollador sin querer, por ejemplo img_001.jpg, con la respuesta solo en los metadatos.
12. Compresión: se reduce a las dimensiones que la aplicación muestra de verdad y se comprime a un formato y calidad que mantengan el realismo sin inflar el paquete. Se revisa una imagen comprimida a tamaño de visualización: una compresión que crea defectos puede delatar o confundir.
13. Uniformidad de visualización: relación de aspecto, recorte y brillo similares entre reales e IA, para que el formato no se convierta en pista. Se eliminan los metadatos de archivo (EXIF y similares) que puedan delatar el origen.
14. Prueba de principio a fin: se recorre todo el paquete como un juego: se adivina sin ver las respuestas, se comprueba que las explicaciones encajen, que el equilibrio sea mitad y mitad y que no haya duplicidad de tema o imagen.
15. Recuento y verificación final: número de reales = número de IA (o diferencia deliberada y documentada), cada real con crédito/licencia, cada elemento con explicación. Si falta uno, el paquete no está terminado.
16. Entrega con informe de cierre: cuántas imágenes, distribución, fuentes y licencias, tamaño tras la compresión, qué no se incluyó y por qué, y cómo se verificó. No se sube a la tienda ni se publica sin aprobación puntual.

## Reglas de oro
- Licencia libre documentada para cada imagen real; sin licencia clara no se usa.
- Explicación honesta para cada imagen, cierta para la imagen en la práctica. Nada de inventar señales de IA que no existan.
- Equilibrio justo: mismos temas, dificultad similar, formato uniforme; la adivinación es sobre la imagen, no sobre las pistas de alrededor.
- Sin rojo en los diseños de marco o interfaz alrededor del paquete (las imágenes en sí tal como son); limpio y sencillo.
- Prueba de principio a fin como juego antes de entregar; aprobación puntual antes de publicar o subir a la tienda.

## Qué se considera terminado (verificación)
- Mitad reales con crédito, licencia y fuente registrados, mitad IA en los mismos temas.
- Cada elemento con respuesta y explicación honesta revisada frente a la imagen a tamaño completo.
- Los nombres de archivo y el formato no delatan la respuesta; los metadatos que delatan se eliminaron.
- Compresión a dimensiones de visualización sin dañar el realismo; tamaño del paquete informado.
- Recorrido completo del juego sin respuestas superado; recuento verificado; informe de cierre entregado.

## Trampas
- Imagen «gratuita» de una búsqueda sin licencia documentada: riesgo para la tienda y para el juego.
- IA con manos o texto defectuosos en cada imagen: el juego es demasiado fácil y enseña una sola pista.
- Explicación de plantilla idéntica para todas las imágenes, que no es cierta para algunas.
- Nombre de archivo como ai_cat.jpg que delata la respuesta.
- Compresión agresiva que crea bloques solo en una mitad del paquete: pista de formato.
- Temas totalmente distintos entre las mitades, de modo que el tema en sí adivina en lugar del jugador.

## Lista de control de entrega
- [ ] El brief y los hechos se cerraron desde la fuente, sin datos adivinados.
- [ ] Los recursos reales adjuntos aparecen tal como son.
- [ ] Sin rojo en el diseño, salvo el logotipo de un cliente tal como es.
- [ ] Glifos, fotogramas/tamaño completo y legibilidad en el móvil revisados.
- [ ] Prueba de principio a fin realizada sobre el propio archivo final.
- [ ] No se envió ni se publicó nada sin aprobación puntual de Noam.
- [ ] Informe de cierre: qué se hizo, qué no se envió, cómo se verificó.
- [ ] Debilidades conocidas y lo que está pendiente indicados por su nombre, sin inventar.
