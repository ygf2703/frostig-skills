# Actualización de aplicación: App Update Release

## Objetivo
Publicar una actualización de aplicación segura: cambio focalizado, revisión de código, pruebas, empaquetado con versionCode creciente, declaraciones actualizadas y seguimiento de la revisión.

**Tiempo estimado:** medio día–dos días, sin incluir el tiempo de revisión de la tienda.

## Pasos
1. **Definición del cambio**: entrada: petición de cambio/corrección de error. Salida: alcance focalizado y criterio de aceptación.
2. **Desarrollo en rama**: entrada: el alcance. Salida: código en una rama separada con commits limpios.
3. **Revisión de código**: entrada: el diff. Salida: problemas reales por gravedad, corregidos antes del merge.
4. **Pruebas**: entrada: la versión nueva. Salida: prueba de principio a fin con entrada real, incluida regresión sobre capacidades existentes.
5. **Actualización de declaraciones**: entrada: qué cambió en la recopilación de datos. Salida: política de privacidad y Data safety actualizadas en la misma versión.
6. **Empaquetado**: entrada: la versión probada. Salida: AAB firmado con versionCode mayor que el anterior.
7. **Ficha de tienda y notas de versión**: entrada: los cambios. Salida: notas de versión en español e inglés y capturas actualizadas si hace falta.
8. **Envío y seguimiento**: entrada: el paquete. Salida: envío a revisión, comprobación diaria silenciosa e informe solo ante un cambio.

## Skills participantes
- [`git-workflow`](../skills/git-workflow/SKILL.md): ramas, PR y merge
- [`code-review`](../skills/code-review/SKILL.md): revisión de código por gravedad
- [`systematic-debugging`](../skills/systematic-debugging/SKILL.md): corrección de errores desde la raíz
- [`webapp-testing`](../skills/webapp-testing/SKILL.md): pruebas estructuradas
- [`play-privacy-data-safety`](../skills/play-privacy-data-safety/SKILL.md): declaraciones actualizadas
- [`package-android-aab`](../skills/package-android-aab/SKILL.md): empaquetado y firma
- [`publish-google-play`](../skills/publish-google-play/SKILL.md): envío y seguimiento
- [`daily-status-check`](../skills/daily-status-check/SKILL.md): seguimiento silencioso

## Agentes participantes
- [`code-reviewer`](../agents/code-reviewer.md): revisión de código
- [`play-store-publisher`](../agents/play-store-publisher.md): empaquetado y tienda
- [`quality-reviewer`](../agents/quality-reviewer.md): pruebas y preparación

## Puntos de aprobación humana
- Antes del merge a main: aprobación tras revisión y pruebas.
- Antes del envío a la tienda: aprobación de notas de versión y declaraciones.
- Si la revisión se rechaza: decisión humana sobre corrección o apelación.

## Definición de finalización
La actualización está publicada en la tienda, la versión en vivo está verificada en un dispositivo, y el informe de cierre incluye qué cambió y cómo se probó.
