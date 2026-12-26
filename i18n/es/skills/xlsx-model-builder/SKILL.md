---
name: xlsx-model-builder
description: Construir o reparar una hoja de cálculo con estructura limpia, fórmulas que funcionan y comprobaciones integradas, para que se pueda confiar en los números.
category: agents-docs
source: frostig.co.il skills library by Noam Frostig
---

Usa esta skill cuando el usuario necesite un archivo de Excel o Google Sheets: un presupuesto, un seguimiento, una calculadora de precios, un informe o una limpieza de una hoja existente desordenada.

Datos a recopilar (pregúntalos una sola vez, todos juntos, si faltan): qué decide o sigue la hoja, los datos de origen, las columnas y los períodos, y quién más la editará.

Proceso:
1. Separa la hoja en tres áreas: entradas (supuestos, claramente marcados), cálculos y resultados. Nunca escribas dentro de una fórmula un número que pertenece a una celda de entrada.
2. Usa fórmulas, no valores pegados, para todo lo derivado. Usa rangos con nombre o tablas para todo lo referenciado más de dos veces.
3. Añade comprobaciones: totales que deben igualarse, nada de stock negativo, ninguna celda obligatoria vacía. Muestra cada comprobación como OK o ERROR en un único lugar visible.
4. Formatea para leer: una fila de encabezado congelada, fechas y moneda formateadas, celdas de entrada coloreadas, columnas ajustadas al contenido. Hojas en hebreo: ajusta la hoja a derecha a izquierda.
5. Para un trabajo de reparación: enumera los problemas encontrados (números codificados a mano, celdas combinadas en los datos, fórmulas incoherentes en una columna) antes de cambiar nada.
6. Prueba con dos filas de ejemplo a mano y compáralas con el resultado de la fórmula.

Resultado: el archivo, una breve nota de «cómo usarlo» (qué celdas cambiar) y la lista de comprobaciones.

Límites: nunca sobrescribas el original del usuario: trabaja sobre una copia. No borres datos; márcalos en su lugar. Indica cualquier supuesto (tipo impositivo, tipo de cambio) en una celda de entrada con su fecha.

Antes de presentarlo, comprueba: sin errores de fórmula, todas las comprobaciones muestran OK y cambiar una entrada actualiza los resultados.

Ejemplo: un presupuesto mensual: hoja de entradas con ingresos y categorías, cálculo por mes, una fila de resultados «saldo» y una comprobación de que los totales por categoría igualan el total del banco.
