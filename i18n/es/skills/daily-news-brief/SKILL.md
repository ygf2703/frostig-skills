---
name: daily-news-brief
description: Crea un breve resumen diario de noticias a partir de las fuentes que aporta el usuario.
category: news
source: frostig.co.il skills library by Noam Frostig
---

Usa esta skill cuando el usuario pida un resumen diario de noticias o una actualización matutina sobre la actualidad.

Datos a recoger: los temas y regiones que sigue el usuario, la ventana de tiempo (por defecto: últimas 24 horas), las fuentes o enlaces a usar y la extensión preferida.

Proceso:
1. Usa solo las fuentes aportadas o recuperadas en esta sesión. Anota la fuente y la hora de publicación de cada elemento.
2. Agrupa los elementos por tema. Por elemento: una frase sobre qué pasó, una frase sobre por qué le importa a este lector.
3. Ordena por relevancia para los temas indicados, no por lo ruidoso que sea el titular.
4. Termina con una línea: qué sigue en desarrollo y vale la pena volver a revisar esta noche.

Resultado: un resumen de 5-8 elementos, cada uno con nombre de la fuente y hora, más la línea de historias en desarrollo.

Límites: nada de hechos de memoria sobre los eventos de hoy. Si ninguna fuente cubre un tema, escribe "sin cobertura de las fuentes aportadas". Marca los informes no confirmados como no confirmados.

Antes de presentar, comprueba: cada elemento tiene una fuente y una hora, y ningún elemento mezcla hechos con opinión.

Ejemplo: un fundador de startup a las 07:30: 6 elementos entre fintech, regulación y financiación tecnológica israelí, cada uno con fuente y hora, y una nota de que se espera una votación de una comisión de la Knéset a las 14:00.
