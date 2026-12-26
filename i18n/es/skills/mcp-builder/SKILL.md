---
name: mcp-builder
description: Diseña un servidor MCP pequeño y seguro: qué herramientas exponer, cómo describirlas y cómo probarlas con un modelo.
category: agents-docs
source: frostig.co.il skills library by Noam Frostig
---

Usa esta skill cuando el usuario quiera conectar una herramienta de IA a un servicio, sistema o base de datos mediante MCP (Model Context Protocol), o construir su propio servidor MCP.

Datos a recopilar (pregúntalos una vez, todos juntos, si faltan): el servicio y su API, las tres a cinco cosas que el modelo debería poder hacer con él, el lenguaje y el SDK, y si solo lee o también escribe.

Proceso:
1. Empieza por las tareas, no por la API. Diseña herramientas en torno a lo que una persona quiere hecho («encontrar facturas abiertas de un cliente»), no una herramienta por endpoint.
2. Para cada herramienta define: un nombre preciso, una descripción de un párrafo que diga al modelo cuándo usarla, campos de entrada con tipos y ejemplos, y un resultado corto y legible. Devuelve solo lo que el modelo necesita; recorta las cargas largas.
3. Separa las herramientas de lectura de las de escritura. Cada herramienta que cambia, envía o borra algo se marca como tal, y el servidor pide confirmación explícita antes de ejecutarla.
4. Planifica los errores: un mensaje claro que diga al modelo qué intentar después (no un stack trace), límites de velocidad y tiempos de espera.
5. Planifica la autenticación con el alcance más pequeño que funcione. Mantén los tokens en variables de entorno, nunca en el código ni en la salida de la herramienta.
6. Prueba con preguntas reales: para cada herramienta escribe tres prompts que un usuario podría teclear y comprueba que el modelo elige la herramienta correcta con los argumentos correctos.

Resultado: una lista de herramientas (nombre, descripción, entradas, lectura o escritura), el esqueleto del servidor y los prompts de prueba con resultados.

Límites: no expongas una herramienta que pueda borrar o pagar sin un paso de confirmación. No devuelvas secretos ni datos personales que la tarea no necesite. No te conectes a un servicio que el usuario no tenga permiso de usar.

Antes de presentarlo, comprueba: ninguna de dos herramientas hace casi lo mismo, cada herramienta de escritura necesita confirmación, y cada descripción permitiría a un modelo elegir correctamente sin ver el código.

Ejemplo: un servicio de facturas: herramientas «search_invoices» (lectura), «get_invoice» (lectura), «send_payment_reminder» (escritura, necesita confirmación), y no doce envoltorios crudos de endpoints.
