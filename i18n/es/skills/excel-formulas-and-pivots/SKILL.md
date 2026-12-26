---
name: excel-formulas-and-pivots
description: "Úsala cuando el usuario necesite fórmulas de Excel o Google Sheets, tablas dinámicas, búsquedas, sumas condicionales, nombres de funciones en hebreo o inglés, corregir errores de fórmula o resumir datos de una hoja de cálculo."
category: data
---

# Fórmulas y tablas dinámicas en Excel

## Cuándo se usa
- Cuando se necesita una fórmula: búsqueda, suma condicional, conteo, fechas o limpieza de texto.
- Cuando se necesita un resumen por categoría, mes o vendedor: una tabla dinámica.
- Cuando una fórmula devuelve un error o un resultado que parece correcto pero no lo es.
- Cuando el usuario trabaja en hebreo y necesita el nombre de función, la dirección y el separador correctos.

## Datos que hay que cerrar antes de empezar
- Estructura de los datos: encabezados, rangos, tipos de valores y dónde debe estar el resultado.
- Qué se calcula exactamente, en palabras, antes de escribir una fórmula.
- Versión e idioma: Excel o Sheets, hebreo o inglés, separador coma o punto y coma.
- Si los datos crecerán; una fórmula para un rango fijo se rompe en la fila siguiente.

## Pasos
1. Revisa los datos en sí: encabezados duplicados, espacios, números guardados como texto y fechas incorrectas.
2. Formula el cálculo en palabras y calcula un ejemplo a mano como ancla de comprobación.
3. Elige la herramienta: fórmula para un cálculo por fila, tabla dinámica para resumir, XLOOKUP o INDEX/MATCH para buscar.
4. Escribe la fórmula con rangos claros y prefiere una tabla estructurada a un rango rígido.
5. Bloquea las referencias con $ solo donde haya que arrastrar, y comprueba el arrastre a la fila y a la columna.
6. Trata los errores esperables: IFERROR con sentido, no para ocultar un problema.
7. Para una tabla dinámica: filas, columnas, valores y filtros, y comprueba el tipo de resumen: suma o conteo.
8. Verifica que el total general de la dinámica coincide con una suma directa sobre los datos en bruto.
9. Comprueba casos límite: vacío, duplicado, negativo, fecha límite y categoría nueva.
10. Da formato a los números: moneda, porcentaje y fecha, sin cambiar el valor en sí.
11. Actualiza la dinámica después de cambiar datos y verifica que el rango incluye las filas nuevas.
12. Explica la fórmula en palabras sencillas para que el usuario pueda mantenerla.

## Hebreo, inglés y direccionalidad
- Los nombres de funciones en un Excel en hebreo pueden aparecer en hebreo, pero el archivo los guarda en inglés.
- El separador de argumentos depende de la configuración regional: coma o punto y coma; compruébalo antes de copiar.
- Una hoja de derecha a izquierda cambia el aspecto, no la lógica; comprueba flechas y referencias por dirección de celda.
- El texto en hebreo con números y símbolos puede invertirse en pantalla; comprueba el valor, no solo el aspecto.
- Los nombres de hoja en hebreo con un espacio requieren comillas simples en la referencia.

## Reglas de oro
- Verificación antes de la entrega: un resultado calculado a mano y comparado con la fórmula.
- Nada de inventar: una fórmula no probada con los datos reales se informa como borrador.
- Fuente primaria: los datos en bruto; un resumen que no cuadra con ellos está mal.
- No se sobrescriben los datos de origen con una fórmula; el cálculo va en una columna u hoja separada.
- Un error oculto con IFERROR sin justificación es una avería futura.
- Deja una nota breve de qué hace la fórmula y cuáles son sus supuestos.

## Qué cuenta como terminado
- La fórmula o la dinámica devuelven un resultado que se comparó con un cálculo manual o una suma de control.
- Se comprobaron los casos límite: vacío, duplicado, fila nueva y categoría nueva.
- El usuario entiende qué hace cada parte y cómo actualizar o ampliar.
- Los datos de origen no se sobrescribieron y el archivo mantiene una estructura limpia.
- Hay un informe de cierre: qué se hizo, qué no se comprobó o no se envió, y cómo se verificó.

## Trampas
- Un VLOOKUP que busca en la columna equivocada o sin FALSE para coincidencia exacta.
- Una suma que incluye la fila de encabezado o un subtotal y cuenta dos veces.
- Números guardados como texto que no se suman, sin ningún error visible.
- Una tabla dinámica no actualizada que muestra ayer con total confianza.
- Un porcentaje calculado sobre una base equivocada, o un promedio de promedios.
- Arrastrar una fórmula sin bloquear la referencia, lo que desplaza el rango en silencio.

## Informe de cierre
- Qué se hizo: fórmulas y dinámicas construidas, y dónde están en el archivo.
- Qué no se envió: qué espera datos o aprobación antes de reemplazar un archivo existente.
- Cómo se verificó: cálculo manual, suma de control y casos límite comprobados.
