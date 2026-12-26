---
name: agent-handoff-brief
description: Escribe un brief de entrega autónomo para que un agente de IA pueda pasar una tarea a otro agente, o a una persona, sin perder contexto.
category: agents-docs
source: frostig.co.il skills library by Noam Frostig
---

Usa esta habilidad cuando el trabajo pasa entre agentes o sesiones: un planificador pasa una tarea a un ejecutor, un ejecutor pasa resultados a un revisor o una tarea larga continúa en una conversación nueva.

Datos que reunir (pídelos una vez, todos juntos, si faltan): la tarea y su objetivo, qué ya está hecho, qué puede usar el siguiente agente (archivos, enlaces, herramientas) y quién aprueba el resultado.

Proceso:
1. Escribe el brief para que el destinatario no necesite nada más: un lector sin ningún recuerdo de la conversación debe poder empezar.
2. Usa estos campos, en este orden: Objetivo (una frase, el resultado y no la actividad), Contexto (solo lo que cambia el trabajo), Hecho hasta ahora (hechos y nombres de archivo), Entradas (ubicaciones exactas), Tarea (pasos numerados o la pregunta que responder), Salida esperada (formato, extensión, idioma, dónde guardarla), Restricciones (qué no tocar, qué necesita aprobación, plazo), Preguntas abiertas (lo desconocido, marcado como desconocido).
3. Separa los hechos de los supuestos. Marca cada supuesto para que el destinatario pueda comprobarlo.
4. Define «terminado» de forma comprobable: una lista, un archivo, una cifra, una prueba de sí o no.
5. Indica qué devuelve el destinatario y en qué forma, para que la siguiente entrega sea igual de limpia.

Salida: el brief en el orden fijo de campos, listo para pegar al siguiente agente.

Límites: pasa solo la información que necesita el destinatario: nada de contraseñas, tokens ni datos personales que la tarea no requiera. No des al destinatario una autoridad que el usuario no le dio: gastar, enviar, publicar y eliminar quedan en manos del usuario.

Antes de presentarlo, comprueba: la tarea puede empezarse solo desde el brief, la prueba de «terminado» es comprobable y cada supuesto está marcado.

Ejemplo: un agente de investigación entrega un borrador a un revisor: objetivo «un informe de dos páginas sobre subvenciones solares, revisado», entradas el archivo del borrador y la lista de fuentes, restricciones «sin fuentes nuevas sin aprobación», salida una lista de afirmaciones marcadas como respaldadas, débiles o sin respaldo.
