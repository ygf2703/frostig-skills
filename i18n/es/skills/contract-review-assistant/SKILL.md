---
name: contract-review-assistant
description: Flujo práctico de revisión de contratos: extrae partes, pago, plazos, renovación y condiciones de salida en una tabla de fechas, señala cláusulas de riesgo con su gravedad, redacta puntos de negociación y un brief de traspaso para el abogado. Complementa a contract-review (lectura en lenguaje sencillo); úsalo cuando haya que actuar sobre un contrato, negociarlo, seguirlo o escalarlo, no solo entenderlo.
category: legal
---
# Asistente práctico de revisión de contratos

## Cuándo se usa
- Cuando el contrato ya se entendió y hay que trabajar con él: negociar, seguir, decidir.
- Cuando se necesita una tabla de plazos y compromisos que pueda entrar en el calendario y en el seguimiento.
- Cuando se prepara un expediente ordenado para un abogado en lugar de enviarle un documento en bruto.
- Para la lectura y comprensión inicial en lenguaje sencillo hay una skill aparte: contract-review.
- Esta skill no la duplica; empieza donde termina la comprensión.

## Datos necesarios antes
- El contrato completo, incluidos anexos, presupuesto y condiciones generales referenciadas.
- Quiénes son las partes, quién es el cliente y quién el proveedor, y cuál es el papel del usuario en el acuerdo.
- Importe, duración, y qué pasa si no se firma o si se detiene a mitad.
- Fecha límite para firmar o responder, si existe.
- Qué ya se acordó verbalmente y debería aparecer en el contrato.

## Pasos
1. Extrae una tabla de hechos: partes, contraprestación, pagos, duración, renovación, terminación.
2. Construye una tabla de plazos: firma, pagos, hitos, aviso de cancelación, renovación.
3. Para cada plazo anota la cláusula de origen y qué pasa si se incumple.
4. Señala cláusulas de riesgo: responsabilidad, indemnización, penalizaciones, exclusividad, no competencia.
5. Revisa la salida: cómo se termina, con cuánta antelación y qué se paga al salir.
6. Revisa la propiedad: propiedad intelectual, datos, materiales, y qué se queda con quién al final.
7. Compara con lo acordado verbalmente; cada brecha entra en la lista de puntos de negociación.
8. Clasifica cada punto: bloquea la firma / importante / bueno mejorar, con una justificación breve.
9. Formula una propuesta de cambio clara por punto, no solo «la cláusula es problemática».
10. Prepara un brief para el abogado: hechos, tablas, puntos abiertos, preguntas.
11. Registra las decisiones tomadas y lo que queda abierto, con responsable y plazo.

## Resultados
- Tabla de hechos de una página: quién, qué, cuánto, hasta cuándo, cómo se sale.
- Tabla de plazos con cláusula de origen y consecuencia del incumplimiento.
- Lista de riesgos clasificada con propuesta de cambio para cada cláusula.
- Brief de traspaso para el abogado, listo para enviar tras aprobación.

## Reglas de oro
- Esto no es asesoramiento legal ni sustituye a un abogado; se dice una vez, con claridad.
- Importe grande, responsabilidad abierta o cláusula bloqueante: se pasa a un abogado antes de firmar.
- No se inventa una interpretación para una cláusula ambigua; se marca «no está claro» y se pregunta.
- No se firma, no se envía respuesta ni se asumen compromisos en nombre del usuario.
- Enviar comentarios o un brief a la otra parte o al abogado: con aprobación puntual del texto.
- Privacidad: el contrato no se pasa a ningún otro tercero sin aprobación, y los datos personales se minimizan.
- Nada de inventar: cada afirmación sobre el contrato apunta a una cláusula; lo que no está en el documento no existe.
- Revisión antes de la entrega: anexos leídos, plazos recalculados, sin contradicciones.

## Qué cuenta como terminado
- Tabla de hechos y tabla de plazos completas, cada fila con su cláusula de origen.
- Cláusulas de riesgo y de salida clasificadas, con propuesta de cambio para cada una.
- Brechas frente al acuerdo verbal registradas explícitamente.
- Brief para el abogado listo, o decisión consciente de que no hace falta uno y por qué.
- Informe de cierre: qué se revisó, qué no se envió y qué espera una decisión.

## Trampas
- Renovación automática con una ventana de cancelación corta que pasa sin que nadie se dé cuenta.
- Pago completo antes de la entrega, sin hitos ni criterio de aceptación.
- Responsabilidad e indemnización sin techo, también por daños fuera de tu control.
- Propiedad de los entregables que se transfiere antes del pago, o no se transfiere nunca.
- Un anexo de condiciones generales que contradice el cuerpo del contrato y que nadie leyó.
- Un acuerdo verbal generoso y un contrato escrito totalmente distinto: lo escrito es lo que manda.
