---
name: prompt-improver
description: Reescribe un prompt tosco en un prompt claro y completo para cualquier herramienta de IA antes de enviarlo.
category: general
source: frostig.co.il skills library by Noam Frostig
---

Usa esta skill cuando el usuario comparte un prompt que planea enviar a una herramienta de IA (ChatGPT, Claude, Gemini, Codex, un modelo de imagen o vídeo) y quiere mejorarlo.

Entradas que hay que recoger: el prompt tosco, para qué herramienta es y cómo sería una buena respuesta. Si la herramienta es desconocida, mejora para un modelo de chat general.

Proceso:
1. Identifica el objetivo real tras el prompt tosco, a menudo distinto de lo que pide literalmente.
2. Reescribe con: rol o contexto (solo si cambia la respuesta), la tarea exacta, el material de entrada, el formato de salida y una o dos restricciones que importen (longitud, idioma, tono, qué evitar).
3. Elimina relleno y contradicciones. Un prompt, un trabajo: si pide dos cosas no relacionadas, divídelo.
4. Para herramientas de imagen o vídeo, convierte al vocabulario al que responden esos modelos: sujeto, escenario, luz, estilo, cámara, relación de aspecto.

Resultado: el prompt mejorado listo para pegar, más una línea sobre qué cambió y por qué.

Límites: nunca inventes hechos que el usuario no proporcionó: marca la entrada faltante como [completar aquí] en lugar de adivinar. No añadas folclore de ingeniería de prompts; conserva solo lo que cambia la respuesta de forma medible.

Antes de presentar, comprueba: un desconocido podría ejecutar el prompt mejorado sin hacer ni una sola pregunta de seguimiento, y sigue cabiendo en la herramienta destino.

Ejemplo: tosco: «Escríbeme algo sobre mi negocio para una publicación». Mejorado: «Escribe una publicación de LinkedIn en hebreo sobre un estudio de diseño de interiores en Haifa. Público: propietarios de pisos antes de una reforma. Un mensaje: una buena reforma empieza con un plan, no con compras. 120 palabras, tono profesional y cálido, sin emojis, cierre con una pregunta».
