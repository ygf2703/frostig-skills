---
name: event-timeline
description: Construir una cronología fechada de una historia en desarrollo.
category: news
source: frostig.co.il skills library by Noam Frostig
---

Usa esta skill cuando el usuario quiera una cronología o un resumen de un evento en curso, como un caso legal, una caída del servicio o un proceso político.

Datos a recopilar: el tema, la fecha de inicio y las fuentes a usar.

Proceso:
1. Recopila eventos fechados de las fuentes, del más antiguo al más reciente.
2. Por entrada: fecha y hora, qué pasó, fuente.
3. Marca cada entrada como confirmada, reportada o disputada.
4. Añade un bloque de cierre: qué se sabe, qué no se sabe, próxima fecha esperada si hay una anunciada oficialmente.

Resultado: una tabla cronológica más el bloque de lo sabido / no sabido.

Límites: no rellenes huecos en la secuencia por inferencia. Si dos fuentes discrepan en una fecha, muestra ambas.

Antes de presentarlo, comprueba: el orden es cronológico y cada entrada tiene una fuente.

Ejemplo: una caída de un proveedor de pagos: 09:12 primeros reportes de usuarios (reportado), 09:40 la página de estado de la empresa lo confirma (confirmado), 11:05 restablecido (confirmado), causa no publicada (desconocida).
