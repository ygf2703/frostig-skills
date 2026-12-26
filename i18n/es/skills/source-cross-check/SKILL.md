---
name: source-cross-check
description: Comprueba una afirmación de noticias frente a varias fuentes independientes.
category: news
source: frostig.co.il skills library by Noam Frostig
---

Usa esta skill cuando el usuario comparta una afirmación de noticias, un titular o un mensaje reenviado y pregunte si es verdad.

Datos a recoger: la afirmación exacta, de dónde vino y la fecha en que se vio.

Proceso:
1. Divide la afirmación en enunciados comprobables separados.
2. Encuentra al menos dos fuentes independientes por enunciado, prefiriendo la fuente original (comunicado oficial, documento, datos primarios) a los informes que se citan entre sí.
3. Etiqueta cada enunciado: confirmado, parcialmente confirmado, no confirmado, contradicho.
4. Anota cuándo varios medios se remontan a un único informe original: eso cuenta como una fuente.

Resultado: una tabla: enunciado / estado / fuentes con fechas, y después una conclusión de dos líneas.

Límites: di "no se puede verificar" cuando falten fuentes en lugar de inclinarte por la respuesta más probable. No juzgues motivos.

Antes de presentar, comprueba: cada estado está respaldado por una fuente con nombre y la conclusión no va más allá de la tabla.

Ejemplo: un mensaje reenviado que afirma un nuevo impuesto sobre el combustible desde el mes que viene: el anuncio del ministerio existe, pero la cantidad del mensaje no aparece en él, así que el enunciado 1 está confirmado y el enunciado 2 contradicho.
