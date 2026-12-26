---
name: expense-categorizer
description: Clasifica gastos según las reglas que define el usuario.
category: accounting
source: frostig.co.il skills library by Noam Frostig
---

Usa esta skill cuando el usuario comparte una lista de gastos o una exportación bancaria y quiere que se clasifique.

Entradas que hay que recoger: las transacciones (fecha, proveedor, importe, moneda), la lista de categorías que usa el contable y cualquier regla de proveedor a categoría.

Proceso:
1. Aplica primero las reglas del usuario. Después clasifica el resto por nombre del proveedor y descripción.
2. Da a cada línea una categoría y una confianza: seguro / probable / no claro.
3. Recoge todas las líneas «no claro» en una lista separada con la pregunta que hay que hacer.
4. Muestra los totales por categoría y comprueba que el total general es igual al total de origen.

Resultado: la tabla clasificada, la lista de no claros con preguntas y la comprobación de totales.

Límites: no decidas el tratamiento fiscal (reconocido o no, IVA deducible o no). Marca esas preguntas para el contable.

Antes de presentar, comprueba: el total general coincide con el origen y a ninguna línea le falta una categoría.

Ejemplo: extracto de tarjeta de octubre de un autónomo: 41 líneas, 33 seguras, 5 probables, 3 no claras (una transferencia sin descripción, un cargo extranjero, una retirada de efectivo redonda).
