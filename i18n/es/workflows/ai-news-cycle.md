# Ciclo de noticias de IA — AI News Cycle

## Objetivo
Producir una noticia de IA verificada en hebreo, dos veces por semana, con una gráfica limpia, sin chocar con la publicación diaria y sin publicar una afirmación no revisada en la fuente.

**Tiempo estimado:** 45–90 minutos por noticia.

## Pasos
1. **Exploración de fuentes** — Entrada: fuentes líderes de IA. Salida: 3–5 candidatas a noticia con enlaces a la fuente.
2. **Elección** — Entrada: las candidatas. Salida: una noticia con valor para la audiencia, no solo ruido.
3. **Verificación** — Entrada: las afirmaciones centrales. Salida: cruce contra una fuente primaria y marcado de lo no verificado.
4. **Redacción en hebreo** — Entrada: la noticia verificada. Salida: publicación corta: qué pasó, por qué importa, qué hacer con eso.
5. **Gráfica** — Entrada: titular de la noticia. Salida: una imagen limpia, un mensaje.
6. **Publicación programada** — Entrada: publicación y gráfica aprobadas. Salida: publicación en la página, en grupos como página y en LinkedIn como empresa, a una hora fija.
7. **Seguimiento** — Entrada: comentarios y preguntas. Salida: respuesta, corrección rápida si se descubrió un error, y registro para el brief semanal.

## Skills participantes
- [`ai-news-post`](../skills/ai-news-post/SKILL.md) — el proceso bisemanal completo
- [`daily-news-brief`](../skills/daily-news-brief/SKILL.md) — exploración y elección de noticias
- [`source-cross-check`](../skills/source-cross-check/SKILL.md) — cruce de fuentes
- [`fact-check`](../skills/fact-check/SKILL.md) — revisión de afirmaciones
- [`headline-rewrite`](../skills/headline-rewrite/SKILL.md) — titular preciso
- [`linkedin-company-content`](../skills/linkedin-company-content/SKILL.md) — versión para LinkedIn
- [`weekly-news-digest`](../skills/weekly-news-digest/SKILL.md) — resumen semanal desde las noticias

## Agentes participantes
- [`research-and-news-assistant`](../agents/research-and-news-assistant.md) — exploración y verificación
- [`facebook-copywriter`](../agents/facebook-copywriter.md) — redacción de la publicación
- [`linkedin-copywriter`](../agents/linkedin-copywriter.md) — adaptación a LinkedIn

## Puntos de aprobación humana
- Después del paso 2: elección de la noticia.
- Antes del paso 6: aprobación del texto y la gráfica, salvo que la noticia esté dentro de un plan aprobado de antemano.

## Definición de finalización
La noticia se publicó en todos los canales planificados a la hora fija, la fuente está citada y no hay ninguna afirmación no verificada en la publicación.
