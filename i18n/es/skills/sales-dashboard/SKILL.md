---
name: sales-dashboard
description: Produce un resumen de ventas recurrente comparando solo periodos presentes en los datos.
category: data
source: frostig.co.il skills library by Noam Frostig
---

Usa esta skill cuando el usuario pide un resumen de ventas recurrente.

Entradas que hay que recoger: los datos de ventas, los KPI que importan al negocio y qué periodos de comparación existen realmente en los datos.

Proceso:
1. KPI fijos: ingresos, operaciones cerradas, valor del embudo, tasa de conversión (ajustar a lo que contienen los datos).
2. Compara cada KPI solo con periodos presentes en los datos: semana anterior, mes anterior. Si no hay datos del mismo periodo del año pasado, no inventes esa comparación; di que aparecerá cuando existan los datos.
3. Señala el mayor movimiento al alza y a la baja, con una hipótesis de una línea etiquetada como hipótesis.
4. Mantén el diseño idéntico semana a semana para que los cambios se vean de un vistazo.

Resultado: el panel en el diseño fijo.

Límites: una hipótesis no es un hallazgo. Los datos faltantes reciben una celda «sin datos», nunca una estimación presentada como hecho.

Antes de presentar, comprueba: los totales concilian con los datos brutos.

Ejemplo: panel semanal de una boutique: ingresos 42.300 ILS (+8% frente a la semana pasada), 63 operaciones (-4), mayor movimiento: canal en línea +31% (hipótesis: la nueva campaña), aún sin datos de hace un año.
