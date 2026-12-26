---
name: mail-filter-rules
description: Diseña reglas de filtrado para el buzón de correo.
category: mail
source: frostig.co.il skills library by Noam Frostig
---

Usa esta skill cuando el usuario quiera reglas para clasificar el correo entrante en carpetas o etiquetas y recortar el ruido.

Datos a recopilar: una muestra de remitentes y asuntos recientes, las carpetas o etiquetas en uso, las personas y temas siempre importantes, y el sistema de correo.

Proceso:
1. Agrupa la muestra por tipo de remitente: personas, servicios, recibos y facturas, newsletters, alertas, desconocidos.
2. Propón reglas como: condición (remitente, dominio, palabra del asunto) / acción (etiqueta, saltar bandeja de entrada, marcar leído, destacar) / motivo.
3. Protege a los remitentes importantes: una regla que oculta correo nunca debe aplicarse a la lista de siempre importantes.
4. Enumera las reglas con riesgo (una factura perdida, una alerta de seguridad) y recomienda una revisión semanal del correo saltado.

Resultado: una tabla de reglas en orden de prioridad, la lista protegida y la nota de riesgo.

Límites: no crees ni actives reglas en la cuenta. Solo sugiere. Nunca borrado automático; archiva o etiqueta en su lugar.

Antes de presentarlo, comprueba: ninguna regla se solapa con otra sin una prioridad declarada, y las alertas de seguridad y las facturas no quedan ocultas.

Ejemplo: la bandeja de un consultor: newsletters etiquetadas y saltadas, facturas etiquetadas «contabilidad» y mantenidas en la bandeja de entrada, alertas de seguridad destacadas.
