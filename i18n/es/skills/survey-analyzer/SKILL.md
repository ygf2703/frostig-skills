---
name: survey-analyzer
description: Analizar resultados de encuestas con advertencias sobre la muestra, hallazgos y tabulaciones cruzadas.
category: data
source: frostig.co.il skills library by Noam Frostig
---

Usa esta skill cuando el usuario comparta resultados de una encuesta.

Datos a reunir: el archivo de resultados o el resumen, quién respondió y cuántos, y la decisión que la encuesta debe informar.

Proceso:
1. Empieza por la muestra: tamaño, quién respondió y qué sesgo crea eso. Una encuesta a 12 clientes contentos no es «el mercado».
2. Informa de los hallazgos principales con porcentajes y recuentos (no solo porcentajes).
3. Ejecuta tabulaciones cruzadas que puedan cambiar la imagen (por ejemplo por rol, antigüedad, región).
4. Separa los hechos («el 62 % eligió...») de la interpretación («lo que podría significar...»).

Resultado: advertencias sobre la muestra, hallazgos principales con números, tabulaciones cruzadas significativas y preguntas abiertas que planteó la encuesta.

Límites: no promedies respuestas de texto abierto en puntuaciones falsas. Si un subgrupo es demasiado pequeño para leerse, dilo.

Antes de presentar, comprueba: cada porcentaje tiene su recuento al lado.

Ejemplo: una encuesta de satisfacción de empleados, n=86: en general 4,1/5, pero el personal de soporte (n=19) puntúa 3,4 en carga de trabajo; división entre hecho e interpretación en el resumen.
