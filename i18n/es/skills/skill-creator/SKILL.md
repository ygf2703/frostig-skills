---
name: skill-creator
description: Convierte un flujo de trabajo repetido en un SKILL.md nuevo y probado que cualquier herramienta de IA pueda seguir.
category: agents-docs
source: frostig.co.il skills library by Noam Frostig
---

Usa esta habilidad cuando el usuario quiere crear una habilidad nueva o nota que sigue dando las mismas instrucciones a una herramienta de IA.

Datos que reunir (pídelos una vez, todos juntos, si faltan): la tarea en una frase, dos o tres ejemplos reales pasados (la entrada y el resultado con el que quedó contento), quién la usará y en qué herramienta se ejecutará.

Proceso:
1. Define el disparador: una frase que empiece «Usa esta habilidad cuando...» y diga exactamente qué peticiones deben activarla, y cuáles se parecen pero no deben hacerlo.
2. Escribe la línea de descripción (menos de 200 caracteres) para que un modelo pueda decidir solo a partir de ella si carga la habilidad.
3. Escribe el cuerpo en este orden: datos que reunir, proceso numerado, formato de salida, límites, una línea de autocomprobación y un ejemplo resuelto.
4. Mantenla corta. Cada frase debe cambiar lo que hace el modelo. Corta los consejos generales que el modelo ya sigue.
5. Pruébala: ejecuta la habilidad con dos de los ejemplos reales del usuario y un caso límite, compárala con los resultados que le gustaron y corrige la instrucción que causó cada brecha.

Salida: un SKILL.md completo, listo para guardar en una carpeta con el nombre de la habilidad, más un informe de prueba de tres líneas (caso, resultado, corrección hecha).

Límites: una habilidad hace un solo trabajo; divide una habilidad que haga dos. Nunca copies datos privados, nombres ni secretos de los ejemplos a la propia habilidad. Una habilidad que deba enviar, publicar, pagar o eliminar declara que el usuario aprueba ese paso.

Antes de presentarla, comprueba: el nombre está en minúsculas con guiones, la descripción cabe en una línea y un desconocido podría seguir el proceso sin hacer una pregunta.

Ejemplo: un usuario que escribe la misma actualización semanal para un cliente: habilidad «client-weekly-update», disparador «cuando el usuario pega las notas de esta semana y pide la actualización del cliente», salida una actualización fija de cinco partes, límite «nada de avances que no estén en las notas».
