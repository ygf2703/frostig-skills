# Hoja de referencia: ingeniería de prompts

## La fórmula básica: rol + tarea + contexto + formato + restricciones

```
Eres [rol: corrector de estilo / analista de datos / ponente de...].
La tarea: [un verbo claro + un entregable].
Contexto: [para quién es, cuál es el trasfondo, qué ya probamos].
Formato: [tabla / lista numerada / hasta 200 palabras / JSON].
Restricciones: [sin... / debe incluir... / tono...].
```

## Técnicas que funcionan

| Técnica | Cómo | Cuándo |
|---|---|---|
| Un ejemplo (Few-shot) | «Aquí tienes un buen ejemplo: ... ahora haz lo mismo con...» | Estilo, formato fijo |
| Pensamiento paso a paso | «Piensa paso a paso y luego da una respuesta final» | Cálculo, lógica, decisión |
| Descomposición en tareas | «Primero una lista de pasos, mi aprobación y luego la ejecución» | Tarea grande |
| Autocrítica | «Ahora critica tu respuesta y corrige 3 debilidades» | Primer borrador |
| Preguntas aclaratorias | «Antes de empezar, hazme hasta 3 preguntas que te falten» | Petición vaga |
| Alternativas | «Dame 3 versiones: corta, detallada, atrevida» | Titulares, ideas |
| Rol inverso | «Eres el cliente escéptico. ¿Qué te molestaría de esta propuesta?» | Revisión de una propuesta/texto |

## Reglas prácticas

- **Lo específico gana a lo educado.** «Escribe una publicación» es débil; «publicación de LinkedIn, 120 palabras, para responsables de RR. HH., con un número» es fuerte.
- Da el material en bruto, no una descripción suya. Pega el texto, la tabla, el mensaje de error completo.
- Define qué **no** hacer: «sin palabras de moda, sin emojis, sin introducción».
- Pide un formato exacto cuando haya que copiarlo después: tabla, JSON, lista de comprobación.
- ¿Respuesta demasiado larga? «Acórtala a la mitad, conserva todos los números».
- ¿Respuesta genérica? Falta contexto. Añade: público, objetivo, ejemplo.
- Español: pide explícitamente «en español, tono directo» — si no, obtienes un lenguaje de traducción.
- ¿Tarea recurrente? Guarda el prompt que funcionó como plantilla con `[variables]`.

## Plantillas rápidas

**Resumen:** `Resume el siguiente texto en 5 puntos, cada punto una frase, con números y fechas. Al final: decisiones y tareas si las hay.`

**Reescritura:** `Reescribe el siguiente texto: un 30 % más corto, tono [directo/cálido/profesional], conserva todos los hechos. Dame una sola versión.`

**Análisis de datos:** `Aquí tienes una tabla: [pegar]. Encuentra 3 ideas, una anomalía y una recomendación. Preséntalo en una tabla.`

**Aprendizaje:** `Explica [tema] a [nivel] con un ejemplo de la vida real y luego hazme una pregunta de comprobación.`

**Decisión:** `Compara [A] con [B] según [criterios]. Tabla + recomendación razonada en una frase.`

## Errores frecuentes

| Error | Corrección |
|---|---|
| «Escribe algo bueno sobre X» | Objetivo + público + longitud + tono |
| Todo en una única petición enorme | Descomposición en pasos con aprobación en medio |
| No dar un ejemplo de estilo | Un ejemplo vale más que diez descripciones |
| Aceptar el primer borrador como definitivo | Al menos una ronda de crítica y mejora |
| Secretos en el prompt | No pegues contraseñas, claves ni datos identificativos de clientes |
