---
name: risk-register
description: Construye o actualiza un registro de riesgos de un proyecto u organización — identifica riesgos, puntúa probabilidad e impacto, asigna responsables, planes de mitigación y contingencia, disparadores y fechas de revisión. Úsala cuando se pregunte por riesgos del proyecto, evaluación de riesgos, qué podría salir mal, plan de mitigación o revisión de riesgos.
category: operations
---

# Registro de riesgos

## Cuándo usarla
- Al inicio de un proyecto, antes de un lanzamiento, o cuando algo cambia sustancialmente: proveedor, presupuesto, equipo, cronograma.
- Cuando se pregunta "¿qué podría salir mal?" y se quiere una respuesta ordenada, no una lista de preocupaciones.
- En una revisión periódica: actualizar puntuaciones, cerrar riesgos que se materializaron o pasaron.
- No para gestionar incidentes que ya ocurrieron: para eso hace falta un informe de incidente y una corrección, no un registro.

## Datos a reunir antes de empezar
- Qué es el proyecto/organización, cuál es su objetivo y qué cuenta como fracaso a ojos del interesado.
- Hitos, dependencias externas, presupuesto y cronograma tal como se conocen ahora.
- Riesgos que ya surgieron en conversaciones, y quiénes son las personas que más saben de cada área.
- Si falta información, marcar "desconocido" y preguntar, no inventar datos para llenar una tabla.

## Pasos
1. Identifica riesgos por categorías: personas, tecnología, proveedores, presupuesto, cronograma,
   regulación/legal, seguridad, reputación, dependencia de una sola persona.
2. Formula cada riesgo como una frase causa–evento–consecuencia: "Debido a X, podría ocurrir Y, y entonces Z".
   Un riesgo formulado como una sola palabra ("retrasos") no es gestionable.
3. Califica probabilidad (1–5) e impacto (1–5) por separado, con una justificación breve para cada puntuación.
   La puntuación total es un producto, pero la justificación importa más que el número.
4. Fija un responsable para cada riesgo: una persona con nombre/rol, no "el equipo".
5. Escribe dos respuestas separadas: prevención (reducir probabilidad/impacto de antemano)
   y plan de contingencia (qué se hace si de todos modos ocurrió).
6. Define un disparador: una señal medible que anuncia que el riesgo se está materializando, y quién lo revisa y cuándo.
7. Fija una fecha de próxima revisión para cada riesgo activo, según el ritmo de cambio del proyecto.
8. Ordena por puntuación descendente y presenta primero los cinco riesgos principales con sus respuestas.

## Formato del resultado
Tabla: identificador | riesgo | categoría | probabilidad | impacto | puntuación | responsable |
prevención | plan de contingencia | disparador | próxima revisión | estado.
Debajo de la tabla: tres líneas de resumen: el riesgo más grande, qué requiere una decisión ahora,
y qué información falta para calificar con confianza.

## Reglas de oro
- Nada de inventar puntuaciones: una puntuación sin justificación o sin fuente se marca como estimación gruesa.
- Un riesgo sin responsable y sin fecha de revisión no entra al registro: entra a la lista de preguntas.
- No mezclar riesgo con problema existente: lo que ya ocurrió se trata, no se "monitorea".
- No enviar el registro hacia afuera sin la aprobación explícita del interesado sobre el texto y los destinatarios.
- Antes de entregar, verificar: cada fila completa, puntuaciones coherentes, sin duplicados con otra formulación.

## Qué cuenta como terminado
- Cada riesgo formulado causa–evento–consecuencia, calificado con justificación, y tiene un responsable.
- Cada riesgo de puntuación alta tiene tanto prevención como plan de contingencia, no solo uno de ellos.
- Hay un disparador medible y una fecha de revisión, y el registro está ordenado con lo importante arriba.
- Informe de cierre: qué se construyó/actualizó, qué no se envió a nadie y cómo se verificó (por ejemplo,
  revisión de integridad de filas y ordenación), y qué queda abierto esperando información o una decisión.

## Trampas
- Un registro de 60 riesgos que nadie lee: mejor 10–15 reales con respuestas.
- Calificar todo como "medio" para no asustar: eso anula la herramienta de ordenación.
- Una prevención que en realidad es un deseo ("esperemos que el proveedor cumpla a tiempo") en lugar de una acción con fecha.
- Olvidar el riesgo de la persona única: quién es el único que sabe/tiene acceso, y qué pasa si desaparece.
- Un registro escrito una vez y nunca reabierto: sin una revisión programada es decoración.
- Revelar riesgos detallados de seguridad/legal a destinatarios que no necesitan verlos.

## Ejemplo rápido
Riesgo: "Debido a la dependencia de un único proveedor para una pieza crítica, podría producirse un retraso de dos semanas,
y entonces perderemos la fecha de lanzamiento." Probabilidad 3, impacto 5, puntuación 15.
Responsable: gerente del proyecto. Prevención: pedido anticipado y proveedor de respaldo aprobado de antemano.
Contingencia: lanzamiento por etapas sin la pieza que falta. Disparador: confirmación de envío que no llegó hasta una fecha fijada.
Revisión: semanal hasta recibir la confirmación de envío.
