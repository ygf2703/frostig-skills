# Datos e investigación

10 prompts para el análisis de datos y la investigación fundamentada. Volver al catálogo: [README.md](README.md)

> Regla de oro: los resultados de investigación de la IA deben verificarse frente a una fuente. Los prompts de aquí piden fuentes y que se señale la incertidumbre: abre y comprueba siempre.

---

## 1. Análisis de datos de una tabla
**Cuándo usarlo:** hay un CSV/Excel y se necesitan ideas, no solo números.

```
Eres analista de datos. Analiza los siguientes datos: [pega la tabla / describe las columnas y el tamaño]
Pregunta de negocio: [qué se quiere saber, por ejemplo: ¿por qué cayeron las ventas en el trimestre?]
Resultado: 1) Qué muestran los datos: 5 hallazgos principales con números.
2) Patrones/anomalías que vale la pena revisar. 3) Qué no pueden responder los datos.
4) 3 acciones recomendadas a partir de los hallazgos. 5) Preguntas de seguimiento y datos que faltan.
Distingue entre correlación y causalidad, e indica el tamaño de la muestra al sacar una conclusión.
```

**English version:** Data analyst: analyze [table/columns description]. Business question: [question]. Five key findings with numbers, patterns/outliers, what the data can't answer, 3 recommended actions, follow-up questions. Distinguish correlation from causation; note sample size.

---

## 2. Resumen de una investigación / artículo académico
**Cuándo usarlo:** un artículo largo; hay que entender si es relevante y fiable.

```
Resume la siguiente investigación/artículo: [pega el texto o el resumen]
Resultado: 1) La pregunta de investigación en una frase. 2) Método: quiénes fueron estudiados, cuántos, cómo. 3) Hallazgos principales con números.
4) Limitaciones que los investigadores señalaron + limitaciones que no señalaron. 5) Qué significa en la práctica para [mi contexto].
6) Nivel de confianza en los hallazgos (alto/medio/bajo) y por qué.
No añadas hallazgos que no aparezcan en la fuente.
```

**English version:** Summarize this study/article: [text]. Research question, method (who/how many/how), key findings with numbers, stated + unstated limitations, practical meaning for [my context], confidence level and why. Add nothing not in the source.

---

## 3. Comparación de opciones para una decisión
**Cuándo usarlo:** elegir entre productos, proveedores, herramientas o planes.

```
Compara las siguientes opciones: [opción A, B, C] para [propósito/uso].
Criterios importantes para mí: [precio, fiabilidad, soporte en español...] con peso: [qué es lo más importante].
Presupuesto/restricciones: [detalles].
Resultado: tabla comparativa según los criterios, ventajas y desventajas de cada opción,
una recomendación clara con su justificación, y «si [condición], entonces más bien [otra opción]».
Indica qué datos hay que verificar frente a una fuente actualizada (precios, disponibilidad).
```

**English version:** Compare [options A/B/C] for [purpose]. Criteria: [price/reliability/Spanish support...], most important: [priority], budget/constraints: [details]. Comparison table, pros/cons, one clear recommendation, conditional alternative, and what to verify against current sources.

---

## 4. Creación de una encuesta / cuestionario
**Cuándo usarlo:** opiniones de clientes, investigación de mercado, satisfacción.

```
Crea un cuestionario sobre [tema] para [audiencia], objetivo: [qué se quiere aprender/decidir].
Longitud deseada: [8-12] preguntas, tiempo de respuesta hasta [3] minutos.
Incluye: una pregunta inicial fácil, preguntas cerradas con una escala coherente, una pregunta NPS si encaja,
y una pregunta abierta al final. Evita preguntas sesgadas, dobles o cargadas.
Para cada pregunta indica: qué aprenderemos de la respuesta y cómo la analizaremos.
Añade un texto de apertura breve que explique por qué conviene responder y qué se hará con las respuestas.
```

**English version:** Build a survey on [topic] for [audience], goal [decision to inform], [8-12] questions, ≤[3] minutes. Easy opener, consistent scales, NPS if apt, one open question. No leading/double questions. For each: what we learn + how we'll analyze. Include intro text.

---

## 5. Investigación de mercado y competidores
**Cuándo usarlo:** entrar en un sector o comprobar el posicionamiento.

```
Realiza una investigación de mercado inicial para [producto/servicio] en el mercado [Israel/global], audiencia [audiencia].
Resultado: 1) Tamaño y tendencia del mercado (indicando que es una estimación). 2) 5 competidores principales:
qué ofrecen, a quién, posicionamiento de precio, fortaleza y debilidad. 3) Huecos/oportunidades que nadie cubre bien.
4) Barreras de entrada. 5) 3 preguntas que hay que verificar sobre el terreno antes de decidir.
Señala claramente qué es conocimiento general, qué es una estimación y qué requiere comprobación en una fuente actualizada. No inventes números precisos.
```

**English version:** Initial market research for [offer], market [Israel/global], audience [audience]. Market size/trend (marked as estimate), 5 competitors (offer/audience/price position/strength/weakness), gaps, entry barriers, 3 things to validate in the field. Label facts vs estimates; invent no precise numbers.

---

## 6. Buenas preguntas de investigación
**Cuándo usarlo:** al inicio de un proyecto de investigación/contenido, antes de recopilar datos.

```
Estoy investigando el tema: [tema], para [decisión/artículo/producto]. Lo que ya sé: [contexto breve].
Formula: 1) Una pregunta de investigación central, afilada y respondible. 2) 5 preguntas secundarias.
3) Para cada pregunta: qué fuente/dato la responderá y cómo sabré que la respuesta es suficiente.
4) Hipótesis iniciales para comprobar. 5) Qué no conviene investigar ahora (fuera de alcance).
Evita preguntas demasiado amplias («¿cuál es el futuro de la IA?»): afínalas hasta un nivel práctico.
```

**English version:** I'm researching [topic] for [decision/article/product]. Known so far: [background]. One sharp central question, 5 sub-questions, source/data for each + sufficiency criteria, initial hypotheses, and what's out of scope. Keep it practical, not "future of AI" broad.

---

## 7. Elección de gráfico y visualización
**Cuándo usarlo:** se presentan datos y se quiere que se entiendan de un vistazo.

```
Tengo datos: [describe: qué se mide, cuántas categorías/períodos, ejemplo de valores].
Audiencia: [directivos/clientes/público]. El mensaje que quiero que llegue: [mensaje en una frase].
Recomienda: 1) El tipo de gráfico adecuado y por qué (y qué no elegir y por qué). 2) Un título de gráfico que cuente la conclusión.
3) Qué destacar con color/etiqueta y qué omitir. 4) Errores comunes que evitar con datos así.
Si encaja, da también código [Python/matplotlib o Excel] para crear el gráfico.
```

**English version:** I have data: [what's measured, categories/periods, sample values]. Audience: [executives/clients/public]. Message: [one sentence]. Recommend chart type (and what to avoid), conclusion-style title, what to highlight/omit, common pitfalls, and optionally [Python/Excel] code.

---

## 8. Limpieza y preparación de datos
**Cuándo usarlo:** una tabla sucia antes del análisis.

```
Tengo una tabla de datos: [describe columnas, filas de ejemplo, problemas conocidos: duplicados/faltantes/formatos].
Objetivo del análisis: [para qué se usarán los datos].
Construye un plan de limpieza paso a paso: controles de calidad (duplicados, valores faltantes, valores atípicos, formatos de fecha/teléfono),
reglas de decisión para cada problema (eliminar/completar/marcar) y su justificación, y registro de cambios.
Da fórmulas de [Excel] o código [Python/pandas] para cada paso. Advierte sobre decisiones que puedan sesgar los resultados.
```

**English version:** Messy dataset: [columns, sample rows, known issues]. Analysis goal: [purpose]. Step-by-step cleaning plan: quality checks (duplicates/missing/outliers/formats), decision rules with rationale, change log, [Excel] formulas or [pandas] code per step, bias warnings.

---

## 9. Previsión y escenarios
**Cuándo usarlo:** planificación a futuro con incertidumbre.

```
Construye una previsión para [métrica: ventas/usuarios/ingresos] para [período] a partir de: [datos pasados, tendencias, eventos esperados].
Supuestos conocidos: [supuestos]. Resultado en 3 escenarios: conservador, probable, optimista:
para cada uno: supuestos principales, número esperado y señales tempranas que mostrarán hacia qué escenario vamos.
Indica a qué es más sensible la previsión y qué hacer ya ahora en cada escenario.
No presentes un único número como seguro: el rango y los supuestos importan más que el número.
```

**English version:** Forecast [metric] for [period] from: [history/trends/expected events]. Known assumptions: [list]. Three scenarios — conservative/base/optimistic — each with assumptions, expected number, early signals. Sensitivity analysis and actions per scenario. Ranges over false precision.

---

## 10. Auditoría de fuentes y afirmaciones
**Cuándo usarlo:** antes de citar un dato o creer un titular.

```
Comprueba la siguiente afirmación: «[afirmación]» (fuente: [dónde la vi]).
Resultado: 1) Qué se afirma exactamente, sin las exageraciones del titular. 2) Quién es la fuente original y cuál es su interés.
3) Qué evidencia apoya/debilita (investigación, datos, expertos) y qué falta.
4) Errores comunes en afirmaciones así (muestra pequeña, correlación≠causa, elección del período).
5) Veredicto: fiable / parcial / sin fundamento, y una redacción prudente que se pueda citar con seguridad.
Si no puedes verificarlo, dilo expresamente y no inventes fuentes.
```

**English version:** Fact-check this claim: "[claim]" (seen at: [source]). Restate precisely, identify original source + interests, supporting/weakening evidence and gaps, common fallacies, verdict (reliable/partial/unfounded) + a safe quotable phrasing. If unverifiable, say so; invent no sources.
