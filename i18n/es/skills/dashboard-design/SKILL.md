---
name: dashboard-design
description: "Úsala al diseñar un panel de control, una vista de KPI, una página de métricas o un informe de ventas u operaciones, al elegir gráficos e indicadores, o al revisar un panel en cuanto a claridad y visualizaciones engañosas."
category: data
---

# Diseño de paneles de control

## Cuándo se usa
- Al crear una pantalla de métricas para un directivo, un cliente o un equipo de operaciones.
- Cuando hay muchos datos pero no está claro qué importa y qué requiere acción.
- Cuando un panel existente está saturado, engaña o nadie lo abre.
- No como sustituto de un informe profundo; un panel responde rápido y remite a la investigación.

## Datos que cerrar antes de empezar
- Quién es el lector, qué decisión toma y con qué frecuencia lo mira.
- Las preguntas que la pantalla debe responder, formuladas como preguntas y no como una lista de gráficos.
- Fuentes de datos, actualización, propiedad de la definición de cada métrica y limitaciones conocidas.
- Qué se considera una anomalía que requiere acción y qué es simple ruido diario.

## Pasos
1. Escribe de 3 a 5 preguntas clave y ordénalas por importancia para la decisión.
2. Para cada pregunta define una métrica principal: nombre, fórmula, periodo y fuente.
3. Añade contexto a cada cifra: frente al periodo anterior, el objetivo o un referente.
4. Elige la visualización según el tipo de pregunta: tendencia en línea, comparación en columnas, composición con pocas categorías.
5. Pon lo más importante arriba y en grande; el detalle y las tablas, abajo.
6. Limita la primera pantalla a métricas que puedan explorarse en medio minuto.
7. Señala las anomalías con color y texto, no solo con color, y con una explicación de qué hacer.
8. Añade la hora de la última actualización y la fuente de datos, visibles en la pantalla.
9. Prueba con datos reales, incluido un periodo débil y uno anómalo, no solo una semana buena.
10. Deja que un usuario real intente responder a las preguntas sin explicación y corrige.
11. Documenta las definiciones de las métricas en un solo lugar, para que dos personas no calculen de forma distinta.
12. Fija un propietario y un ritmo de revisión: una métrica que nadie mira sale de la pantalla.

## Elegir gráficos sin engañar
- El eje de valores empieza en cero en las columnas; recortar el eje infla diferencias pequeñas.
- Nada de gráfico circular con más de cinco porciones; pasa a columnas ordenadas.
- Dos ejes en un mismo gráfico solo cuando no hay alternativa, y con etiquetas claras.
- La media va acompañada de la mediana o de la dispersión cuando la distribución está sesgada.
- Un porcentaje muestra también la base: el 50% de 4 no es el 50% de 4.000.
- Una línea de tendencia no une en silencio los puntos que faltan; la falta de datos se señala.

## Reglas de oro
- Cada métrica responde a una pregunta y lleva a una acción posible; si no, es adorno.
- Fuente primaria: se comprueban la definición de la métrica y el dato en bruto, no una captura antigua.
- Nada de inventar: una métrica que no puede calcularse con fiabilidad se marca como faltante, no se estima en silencio.
- Prueba antes de entregar: las cifras del panel cuadran con la fuente de datos.
- No ocultes un periodo débil eligiendo un rango halagador sin indicarlo.
- Color con un significado fijo en toda la pantalla, y accesible también para personas daltónicas.

## Qué se considera terminado
- El lector responde a las preguntas clave en medio minuto y sabe qué requiere acción.
- Cada métrica tiene definición, fuente, periodo y contexto de comparación.
- No hay gráfico engañoso: ejes, bases y datos faltantes están a la vista.
- Se conocen la hora de actualización y el propietario, y las métricas muertas se eliminaron.
- Hay informe de cierre: qué se hizo, qué no se conectó o no se envió y cómo se verificó.

## Trampas
- Veinte métricas del mismo tamaño, de modo que nada importa de verdad.
- Una cifra grande y bonita sin comparación: ¿buena o mala, respecto a qué?
- Una métrica de actividad en lugar de una de resultado, porque es más fácil de medir.
- Un objetivo elegido después de ver los resultados, para salir siempre en verde.
- Una actualización silenciosa que se rompe y la pantalla muestra datos de la semana pasada como si fueran de hoy.
- Copiar el panel de otra empresa sin sus preguntas y sus decisiones.

## Informe de cierre
- Qué se hizo: preguntas, métricas, visualizaciones y fuentes conectadas.
- Qué no se envió: métricas faltantes, conexiones pendientes y aprobaciones necesarias.
- Cómo se verificó: cuadre frente a la fuente, comprobación de anomalías y prueba con un usuario.
