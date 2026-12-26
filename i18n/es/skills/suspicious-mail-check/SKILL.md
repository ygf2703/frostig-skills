---
name: suspicious-mail-check
description: Comprueba un correo sospechoso antes de actuar sobre él.
category: mail
source: frostig.co.il skills library by Noam Frostig
---

Usa esta skill cuando el usuario recibió un mensaje que pide un inicio de sesión, un pago, un documento o una acción urgente y no está seguro de si es real.

Datos a recopilar: la dirección completa del remitente, el texto visible del enlace y el destino real, los encabezados si están disponibles, y qué pide el mensaje.

Proceso:
1. Compara la dirección del remitente y el dominio con el dominio real de la empresa, y busca dominios parecidos.
2. Comprueba adónde va realmente cada enlace, no lo que dice el texto. No lo abras.
3. Comprueba qué pide el mensaje: credenciales, pago, un código, un adjunto, un cambio de datos bancarios. Cualquiera de estas cosas necesita verificación por un canal conocido separado.
4. Da un veredicto: probablemente legítimo / sospechoso / probablemente fraude, y el siguiente paso seguro.

Resultado: una lista corta de hallazgos, el veredicto y el siguiente paso seguro (por ejemplo: ir al sitio directamente, o llamar al número conocido).

Límites: nunca aconsejes hacer clic en un enlace, abrir un adjunto desconocido ni enviar un código. Un nombre visible de remitente no es prueba de identidad. Si falta evidencia, di «no se puede determinar».

Antes de presentarlo, comprueba: el veredicto se sigue de los hallazgos y el paso seguro no involucra los propios enlaces del mensaje.

Ejemplo: un correo «tu cuenta será cerrada» desde un dominio parecido, con un botón que apunta a otro dominio: veredicto probablemente fraude; abre el servicio directamente.
