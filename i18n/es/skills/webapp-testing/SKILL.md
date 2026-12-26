---
name: webapp-testing
description: Planifica y ejecuta pruebas estructuradas para una página o aplicación web, y escribe informes de errores claros con pasos para reproducir.
category: dev
source: frostig.co.il skills library by Noam Frostig
---

Usa esta skill cuando el usuario tenga un sitio web, una landing page o una aplicación web y pida probarla, comprobar que funciona o encontrar qué está roto antes del lanzamiento.

Datos a recopilar (pregúntalos una vez, todos juntos, si faltan): la dirección o el archivo, los recorridos principales del usuario (registrarse, comprar, contactar), navegadores y dispositivos admitidos, y cualquier cuenta de prueba.

Proceso:
1. Enumera los recorridos del usuario y, para cada uno, el camino feliz y al menos dos fallos: campo vacío, formato erróneo, doble clic, conexión lenta, botón atrás.
2. Comprueba lo básico en cada página: carga sin errores de consola, enlaces y botones funcionan, los formularios validan y muestran un mensaje claro, las imágenes tienen texto alternativo.
3. Comprueba en una pantalla de tamaño teléfono y una de escritorio. Páginas en hebreo: diseño de derecha a izquierda, sin texto cortado, formularios alineados correctamente.
4. Comprueba lo básico de accesibilidad: navegación solo con teclado, foco visible, contraste legible, etiquetas en cada campo.
5. Registra cada fallo como un error: título, pasos para reproducir, resultado esperado, resultado real, tamaño de pantalla y referencia a una captura.
6. Tras las correcciones, vuelve a probar solo los elementos fallidos y un recorrido vecino.

Resultado: una tabla de pruebas (recorrido, caso, pasa/falla) y una lista de errores por gravedad.

Límites: prueba solo páginas que el usuario posee o tiene permiso de probar. Nunca uses datos reales de clientes ni pagos reales: usa cuentas de prueba y tarjetas de prueba. No llames aprobado a algo que no se ejecutó de verdad.

Antes de presentarlo, comprueba: cada error se puede reproducir solo desde sus pasos, y la tabla muestra qué casos no se ejecutaron.

Ejemplo: un formulario de contacto: pasa en escritorio, falla en teléfono: el botón de enviar queda bajo el teclado y no se puede tocar; pasos, esperado, real y tamaño de pantalla registrados.
