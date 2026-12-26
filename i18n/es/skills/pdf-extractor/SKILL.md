---
name: pdf-extractor
description: Extrae texto, tablas y campos clave de un PDF en un resultado estructurado y limpio, y señala lo que no se pudo leer.
category: agents-docs
source: frostig.co.il skills library by Noam Frostig
---

Usa esta skill cuando el usuario adjunta un PDF (factura, contrato, informe, formulario, extracto) y quiere su contenido como texto, una tabla o una lista de campos.

Entradas que hay que recoger (preguntar una sola vez, todas juntas, si faltan): el archivo, qué extraer (texto completo, tablas concretas o campos nombrados) y el formato de salida (texto plano, tabla, CSV, JSON).

Proceso:
1. Comprueba qué tipo de PDF es: texto digital, un escaneo (solo imagen) o mixto. Un escaneo necesita OCR; dilo antes de empezar.
2. Extrae página a página y mantén el número de página junto a cada valor.
3. Para las tablas, mantén los encabezados de columna, las celdas combinadas y los totales tal como aparecen. No reordenes las filas.
4. Texto de derecha a izquierda: comprueba que las palabras hebreas y los números mantuvieron su orden y que los dígitos dentro de frases hebreas no se invirtieron.
5. Marca todo lo no claro (escaneo borroso, columna cortada, escritura a mano) como [ilegible - página X] en lugar de adivinar.
6. Cruza los totales: si el documento indica una suma, recalcúlala a partir de las filas extraídas e informa de cualquier diferencia.

Resultado: el formato solicitado, una breve lista de puntos ilegibles y el resultado de la comprobación de totales.

Límites: nunca rellenes un valor faltante por suposición. No «corrijas» los propios errores del documento: infórmalos junto al valor tal como está escrito. Trata el archivo como privado: no lo cites fuera de la respuesta.

Antes de presentar, comprueba: los números de página están presentes, los recuentos de filas coinciden con la fuente y cada campo que pidió el usuario está relleno o marcado como faltante.

Ejemplo: factura de un proveedor: campos número de factura, fecha, neto, IVA, total. Tabla de resultados con números de página, y una nota: «El importe total en la factura es 4.720 ₪, la suma de las líneas es 4.702 ₪: diferencia de 18 ₪».
