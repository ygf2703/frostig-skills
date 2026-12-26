# Código y desarrollo

10 prompts para desarrolladores. Explicaciones en español, código como siempre en inglés. Volver al catálogo: [README.md](README.md)

---

## 1. Construir una funcionalidad desde cero
**Cuándo usarlo:** una funcionalidad nueva y quieres código limpio desde el principio.

```
Eres un desarrollador sénior en [lenguaje/framework]. Construye la siguiente funcionalidad: [descripción de la funcionalidad].
Contexto: [arquitectura existente, librerías en uso, versiones]. Entrada: [qué entra], salida: [qué sale].
Requisitos: manejo de errores, validación de la entrada, sin dependencias nuevas sin justificar.
Salida: 1) Un plan breve antes del código. 2) El código completo con comentarios solo donde no esté claro.
3) Ejemplo de uso. 4) Casos límite que hay que comprobar. Si falta información crítica, pregunta antes de adivinar.
```

**English version:** Senior [language/framework] developer: build [feature]. Context: [architecture/libraries/versions], input [in], output [out]. Error handling + input validation, no unjustified dependencies. Plan first, then full code, usage example, edge cases. Ask if critical info is missing.

---

## 2. Depurar un error
**Cuándo usarlo:** un error que no entiendes o un bug recurrente.

```
Ayúdame a depurar. Lenguaje/entorno: [por ejemplo Node 20 / Python 3.12].
El error completo: [pega el mensaje de error + stack trace]
El código relevante: [pega el código]
Qué esperaba que ocurriera: [expectativa]. Qué ocurre en realidad: [resultado]. Qué ya probé: [intentos].
Salida: 1) Explicación sencilla de qué dice el error. 2) La causa más probable y por qué.
3) Corrección mínima con código. 4) Cómo verificar que la corrección funciona. 5) Cómo evitar que se repita.
No reescribas todo el código, solo la parte problemática.
```

**English version:** Help me debug. Stack: [e.g. Node 20]. Error: [full message + trace]. Code: [code]. Expected [X], actual [Y], already tried [attempts]. Explain the error simply, most likely cause, minimal fix, how to verify, how to prevent recurrence.

---

## 3. Revisión de código (Code Review)
**Cuándo usarlo:** antes de fusionar, o código de otra persona.

```
Haz una revisión de código del siguiente código en [lenguaje]: [pega código / diff]
Contexto: [qué debe hacer el código, dónde se ejecuta].
Comprueba: corrección, casos límite, seguridad, rendimiento, legibilidad, duplicaciones.
Salida por gravedad: 🔴 debe corregirse / 🟡 conviene mejorar / 🟢 observación.
Para cada hallazgo: línea, problema y propuesta de corrección en código. Al final: valoración general en una frase y cuáles son los puntos fuertes del código.
No inventes problemas para llenar una lista: si el código está bien, dilo.
```

**English version:** Code review this [language] code: [code/diff]. Context: [purpose, where it runs]. Check correctness, edge cases, security, performance, readability. Findings by severity with line, problem, fix snippet. End with overall verdict and strengths; don't invent issues.

---

## 4. Refactorización sin romper nada
**Cuándo usarlo:** código que funciona pero es feo/difícil de mantener.

```
Refactoriza el siguiente código en [lenguaje] sin cambiar el comportamiento externo: [pega el código]
Objetivos: [legibilidad / descomposición en funciones / eliminar duplicación / tipos].
Restricciones: los mismos nombres de funciones públicas, sin librerías nuevas.
Salida: 1) El código nuevo completo. 2) Tabla de cambios: qué cambió y por qué. 3) Riesgos: qué podría romperse y qué pruebas ejecutar.
Si una parte del código no está clara, márcala en lugar de adivinar.
```

**English version:** Refactor this [language] code without changing external behavior: [code]. Goals: [readability/decomposition/dedup/types]. Keep public names, no new libraries. Output full new code, change table, risks + tests to run. Flag unclear parts instead of guessing.

---

## 5. Escribir pruebas
**Cuándo usarlo:** una función/módulo sin cobertura.

```
Escribe pruebas en [framework de pruebas, por ejemplo Vitest/pytest] para el siguiente código: [pega el código]
Cubre: camino correcto, casos límite (vacío, cero, límites), entrada incorrecta y excepciones.
Estructura: Arrange-Act-Assert, nombres de pruebas que describan el comportamiento («devuelve un error cuando...»).
No compruebes detalles internos de implementación, solo el comportamiento. Mocks solo para límites externos (red/DB/tiempo).
Salida: el archivo de pruebas completo + lista de casos que elegiste no cubrir y por qué.
```

**English version:** Write [Vitest/pytest] tests for: [code]. Cover happy path, edge cases (empty/zero/boundaries), invalid input, exceptions. AAA structure, behavior-describing names, test behavior not internals, mock only external boundaries. Full test file + what you skipped and why.

---

## 6. Documentación y README
**Cuándo usarlo:** un proyecto/librería que otros deben entender.

```
Escribe documentación para [proyecto/librería/función] a partir del código/la descripción: [pega]
Público: [desarrolladores que lo usan / equipo interno / principiantes].
Estructura del README: qué es y por qué (2 líneas), instalación, ejemplo de uso mínimo que funcione,
API principal en una tabla (función | parámetros | devuelve), ajustes/variables de entorno (¡sin valores de secretos!),
preguntas frecuentes (3), licencia si se conoce. Los ejemplos de código deben ser sintácticamente válidos.
```

**English version:** Write docs for [project/library/function] from: [code/description]. Audience: [users/team/beginners]. README: what & why, install, minimal working example, API table, config/env vars (no secret values), 3 FAQs, license. Code samples must be syntactically valid.

---

## 7. Consulta SQL y rendimiento
**Cuándo usarlo:** una consulta nueva o una consulta lenta.

```
Ayúdame con SQL en [PostgreSQL/MySQL/SQLite]. Esquema: [tablas y columnas relevantes].
Necesito: [qué debe devolver la consulta, en palabras sencillas].
[Si hay una consulta lenta: pégala + tamaño estimado de las tablas + EXPLAIN si lo hay]
Salida: 1) La consulta con una explicación breve de cada parte. 2) Índices recomendados y por qué.
3) Trampas: NULL, duplicados por JOIN, N+1. 4) Versión alternativa si hay una forma más eficiente.
```

**English version:** SQL help for [PostgreSQL/MySQL/SQLite]. Schema: [tables/columns]. I need: [desired result in plain words]. [Optional: slow query + table sizes + EXPLAIN]. Query with explanation, recommended indexes, pitfalls (NULLs, JOIN duplicates, N+1), faster alternative if any.

---

## 8. Diseño de API
**Cuándo usarlo:** antes de construir una API nueva o ampliar una existente.

```
Diseña una REST API para [sistema/servicio]. Recursos principales: [por ejemplo usuarios, pedidos, productos].
Operaciones necesarias: [lista]. Autenticación: [JWT/API key/ninguna]. Quiénes son los consumidores: [aplicación/terceros].
Salida en tabla: Method | Path | descripción | cuerpo de la petición | respuesta | códigos de error.
Incluye: paginación, filtrado y ordenación en listas, versiones (versioning), límites de tasa,
y un ejemplo completo de petición/respuesta para un endpoint central. Justifica las decisiones no obvias.
```

**English version:** Design a REST API for [system]. Resources: [users/orders/products], operations: [list], auth: [JWT/API key/none], consumers: [app/third-party]. Table: Method | Path | description | request | response | errors. Pagination, filtering, versioning, rate limits, one full example. Justify non-obvious choices.

---

## 9. Comprobación de seguridad del código
**Cuándo usarlo:** antes de salir a producción, sobre todo entrada de usuario y formularios.

```
Haz una comprobación de seguridad del siguiente código en [lenguaje/framework]: [pega el código]
Contexto: [qué hace el código, quiénes son los usuarios, qué información sensible pasa].
Busca en especial: inyecciones (SQL/XSS), autenticación y permisos ausentes, secretos en el código,
validación de la entrada, exposición de información en errores, dependencias peligrosas.
Salida por gravedad; para cada hallazgo: dónde, cuál es el escenario de ataque en una frase y corrección en código.
Al final: lista de comprobación breve antes de producción. Sin alarmismo: solo riesgos reales.
```

**English version:** Security-review this [language/framework] code: [code]. Context: [purpose, users, sensitive data]. Look for injection (SQL/XSS), missing auth, secrets in code, input validation, error leakage, risky dependencies. Findings by severity with attack scenario + fix, plus a pre-production checklist.

---

## 10. Explicación de código en lenguaje sencillo
**Cuándo usarlo:** código ajeno, legado, o para aprender un tema nuevo.

```
Explica el siguiente código en español sencillo, como si yo fuera un desarrollador [principiante/intermedio]: [pega el código]
Estructura: 1) En una frase: qué hace el código. 2) Recorrido parte por parte: qué hace cada bloque y por qué.
3) Conceptos clave que conviene conocer (con un ejemplo de la vida real para cada uno).
4) Qué pasará si cambiamos [parámetro/condición]: predicción antes de ejecutar.
5) Puntos débiles o cosas sorprendentes en el código. Sin jerga sin explicación.
```

**English version:** Explain this code in simple Hebrew for a [beginner/intermediate] developer: [code]. One-sentence summary, block-by-block walkthrough, key concepts with real-life analogies, predict what happens if [parameter] changes, weak/surprising spots. No unexplained jargon.
