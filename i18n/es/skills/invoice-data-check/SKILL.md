---
name: invoice-data-check
description: Comprobar una factura antes de registrarla.
category: accounting
source: frostig.co.il skills library by Noam Frostig
---

Usa esta skill cuando el usuario comparta una factura, un recibo o una impresión de un correo y quiera que se compruebe antes de que vaya a los libros.

Datos a recopilar: el documento, el proveedor y el importe esperados si se conocen, y el período contable.

Proceso:
1. Extrae: nombre e identificación del proveedor, número de documento, fecha, descripción, importe antes del IVA, IVA, total, moneda.
2. Comprueba la aritmética: el neto más el IVA iguala el total, y el tipo de IVA encaja con el documento.
3. Comprueba que el tipo de documento es lo que afirma ser (factura fiscal, recibo, confirmación de pago, extracto) y di si no es un documento fiscal oficial.
4. Comprueba que la fecha está en el período y que el número no se registró ya.

Resultado: una tabla de campos extraídos, una línea de aprobado/suspenso por comprobación y la lista de elementos faltantes a pedir al proveedor.

Límites: una impresión de correo o una confirmación de pago no es lo mismo que una factura fiscal oficial. Dilo. No corrijas los números: informa de la diferencia.

Antes de presentarlo, comprueba: cada campo extraído procede del documento, y cada suspenso tiene un siguiente paso claro.

Ejemplo: una factura de alojamiento donde el neto más el IVA difiere del total en 0.01, y un segundo documento que es solo un correo de «pago recibido».
