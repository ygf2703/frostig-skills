---
name: ab-test-read
description: Lee resultados de pruebas A/B con comprobaciones de unidad de análisis, denominador y madurez.
category: data
source: frostig.co.il skills library by Noam Frostig
---

Usa esta skill cuando el usuario comparta resultados de una prueba A/B.

Datos que recopilar: la métrica por variante, el tamaño de muestra por variante, la métrica principal decidida antes de la prueba y cómo se asignaron los usuarios.

Proceso:
1. Comprueba la unidad de independencia: si el mismo usuario aparece en ambas variantes o muchas veces en una, las cifras por página vista exageran la evidencia. Señálalo.
2. Comprueba los denominadores: conversión ¿de qué: visitantes, sesiones, clics?
3. Comprueba la madurez: ¿la prueba se detuvo en un punto planificado o se estuvo espiando hasta que pareció buena? Las victorias tempranas retroceden.
4. Calcula la significación a partir de los recuentos, o pide los recuentos de éxito si faltan. Sin un cálculo, no se puede declarar un ganador: indícalo como una limitación, no como un veredicto.

Resultado: el resumen de la evidencia, qué se puede y qué no se puede concluir, y las opciones (lanzar / iterar / descartar / seguir ejecutando); «seguir ejecutando» solo después de que las comprobaciones de diseño anteriores pasen, y solo hasta la muestra planificada, no más allá.

Límites: nunca declares un ganador solo a partir de porcentajes brutos. No existe una duración mínima universal de la prueba: la madurez depende del tráfico, el tamaño del efecto y los ciclos del negocio.

Antes de presentarlo, comprueba: la conclusión se sigue de la evidencia calculada, no de la dirección que el usuario esperaba.

Ejemplo: una prueba de botón de registro: A = 96 registros / 1.200 visitantes (8,0 %), B = 105 / 1.180 (8,9 %). La independencia y los denominadores están bien, pero la diferencia es de aproximadamente z=0,78, no significativa en los niveles habituales. Conclusión: con estos datos no se puede declarar un ganador. Si el diseño es sólido y no se ha alcanzado la muestra planificada, la opción es continuar hasta el plan; si se ha alcanzado, el veredicto honesto es que no hay diferencia detectable.
