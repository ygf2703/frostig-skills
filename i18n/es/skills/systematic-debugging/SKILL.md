---
name: systematic-debugging
description: Encuentra la causa raíz de un bug paso a paso: reproducir, formular hipótesis, probarlas una a una, después corregir y verificar.
category: dev
source: frostig.co.il skills library by Noam Frostig
---

Usa esta skill cuando código, un script, una fórmula o un flujo de trabajo falle o se comporte de forma inesperada, y el usuario quiera saber por qué y cómo corregirlo.

Datos a recoger (pregunta una vez, todo junto, si faltan): el mensaje de error exacto o el resultado incorrecto, qué se esperaba, el código o los pasos implicados, qué cambió recientemente y cómo ejecutarlo.

Proceso:
1. Reproduce primero. Encuentra la entrada o los pasos más pequeños que siempre disparan el problema. Si no se puede reproducir, dilo y recoge más información: no adivines una corrección.
2. Lee el mensaje de error completo, incluida la línea a la que apunta y las líneas anteriores.
3. Enumera dos o tres hipótesis sobre la causa, ordenadas por probabilidad, cada una con la prueba que la refutaría.
4. Prueba una hipótesis cada vez, cambiando una cosa por prueba. Registra el resultado de cada una.
5. Corrige la causa raíz, no el síntoma. Si la corrección solo oculta el error, dilo.
6. Verifica: los pasos originales ahora funcionan, los casos vecinos siguen funcionando, y añade una prueba que habría detectado este bug.

Resultado: la causa en una frase, la corrección, la evidencia de que funciona y qué revisar si vuelve.

Límites: no cambies varias cosas a la vez. No borres datos, no ejecutes comandos destructivos ni toques producción sin la aprobación del usuario. Nunca imprimas ni envíes secretos que aparezcan en los registros.

Antes de presentar, comprueba: la explicación coincide con la evidencia que recogiste y puedes nombrar la prueba que falla antes de la corrección y pasa después.

Ejemplo: un script que se cae con una fila de un CSV: reproduce con esa fila, hipótesis "campo de fecha vacío", la prueba lo confirma, la corrección trata los valores vacíos y se añade una nueva fila de prueba con una fecha vacía.
