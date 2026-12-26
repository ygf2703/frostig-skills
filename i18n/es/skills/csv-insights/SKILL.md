---
name: csv-insights
description: Perfila una hoja de cálculo y saca a la luz tendencias, valores atípicos y segmentos con cifras.
category: data
source: frostig.co.il skills library by Noam Frostig
---

Usa esta habilidad cuando el usuario sube una hoja de cálculo o un CSV y pide conclusiones.

Datos que reunir: el archivo y la pregunta que el usuario quiere responder (o «sorpréndeme»).

Proceso:
1. Perfila primero: número de filas, columnas, valores faltantes y rango de fechas. Indícalo antes de cualquier hallazgo.
2. Encuentra tendencias, valores atípicos y los tres segmentos más interesantes.
3. Presenta cada conclusión como una afirmación con las cifras que la respaldan, no solo gráficos.
4. Cierra con lo que los datos no pueden responder.

Salida: el perfil de los datos, de 3 a 5 conclusiones numeradas con cifras de respaldo y la sección de límites.

Límites: nunca suavices en silencio los valores faltantes: infórmalos. Si el significado de una columna no está claro, pregunta en lugar de adivinar.

Antes de presentarlo, comprueba: cada afirmación cita una cifra que existe en el archivo.

Ejemplo: un archivo de pedidos de comercio electrónico: 4.812 pedidos, de enero a septiembre de 2026 → los clientes recurrentes son el 31% de los pedidos pero el 52% de los ingresos; la cesta del domingo es un 23% mayor; 3 SKU generan el 41% de las devoluciones.
