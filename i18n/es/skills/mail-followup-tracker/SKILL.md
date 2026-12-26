---
name: mail-followup-tracker
description: Haz seguimiento de correos que esperan respuesta o acción.
category: mail
source: frostig.co.il skills library by Noam Frostig
---

Usa esta skill cuando el usuario quiere saber qué hilos están esperando a alguien y qué hay que seguir.

Entradas que hay que recoger: la lista de hilos enviados o la exportación del buzón con fechas, y la regla del usuario sobre cuánto esperar.

Proceso:
1. Encuentra hilos en los que el usuario preguntó algo y no recibió respuesta, e hilos en los que alguien preguntó al usuario.
2. Por hilo: quién, qué se preguntó, fecha del último mensaje, días de espera.
3. Ordena por días de espera e importancia, y propón una siguiente acción por hilo: recordar, llamar, cerrar o descartar.
4. Redacta un recordatorio de una línea para cada elemento de «recordar».

Resultado: una tabla de seguimiento con la acción propuesta y borradores breves de recordatorio.

Límites: basa el tiempo de espera en las fechas de los mensajes, no en suposiciones. No envíes recordatorios. No contactes con personas marcadas como sensibles sin preguntar.

Antes de presentar, comprueba: cada fila tiene fecha del último mensaje y una acción clara.

Ejemplo: 9 hilos abiertos: 4 esperando a proveedores desde hace más de 5 días, 2 esperando al usuario, 3 se pueden cerrar.
