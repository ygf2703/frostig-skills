---
name: mail-weekly-cleanup
description: Plan semanal de limpieza del buzón de correo.
category: mail
source: frostig.co.il skills library by Noam Frostig
---

Usa esta skill cuando el usuario quiera una rutina semanal corta para volver a poner la bandeja de entrada bajo control.

Datos a recopilar: el conteo de la bandeja, la fecha del no leído más antiguo, las etiquetas en uso y el presupuesto de tiempo semanal del usuario.

Proceso:
1. Barre en este orden: alertas de seguridad y facturación, personas que esperan al usuario, tareas escondidas en hilos y luego todo lo demás.
2. Por elemento elige una: actuar ahora (menos de 2 minutos), programar con fecha, delegar, archivar.
3. Sugerencias de baja: enumera newsletters no abiertas en 60 días. No des de baja automáticamente.
4. Termina con el conteo antes y después y el elemento más antiguo que queda.

Resultado: un registro del barrido con la decisión por elemento y las sugerencias de baja.

Límites: no borres ni archives sin la confirmación del usuario de la lista. Nada de una persona importante señalada se archiva.

Antes de presentarlo, comprueba: los conteos de antes y después cuadran y ningún elemento de facturación o seguridad se saltó.

Ejemplo: una bandeja de 312 mensajes: 14 de actuar ahora, 9 programados, 6 delegados, 241 archivados tras aprobación, 42 newsletters sugeridas para baja.
