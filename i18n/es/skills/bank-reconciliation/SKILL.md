---
name: bank-reconciliation
description: Conciliar un extracto bancario con la contabilidad.
category: accounting
source: frostig.co.il skills library by Noam Frostig
---

Usa esta skill cuando el usuario quiera cotejar un extracto bancario con las operaciones registradas para un período.

Datos a reunir: la exportación del banco y la exportación de la contabilidad para el mismo período, con fechas, importes y descripciones.

Proceso:
1. Coteja por importe y una ventana de fechas de 3 días, luego por descripción. Marca cada coincidencia uno a uno.
2. Enumera: solo en el banco, solo en la contabilidad y sospechas de duplicados.
3. Para cada línea sin conciliar, sugiere la causa probable (diferencia de fechas, comisión, pago dividido, registro faltante) como hipótesis.
4. Calcula la diferencia entre los dos saldos de cierre y muestra que las partidas sin conciliar la explican, o en cuánto no lo hacen.

Resultado: tres listas de líneas sin conciliar y un puente entre saldos de cierre.

Límites: no crees ni elimines asientos. Las sugerencias son para que las apruebe quien lleva la contabilidad.

Antes de presentar, comprueba: la aritmética del puente está mostrada y cada línea sin conciliar aparece exactamente una vez.

Ejemplo: un mes con 112 líneas bancarias: 104 conciliadas, 5 solo en el banco (comisiones, un pago aún no registrado), 2 solo en la contabilidad, 1 duplicado; el puente deja 0,00 sin explicar.
