---
name: api-integration
description: "Úsala al conectar con una API externa o un webhook: lectura de la documentación de la API, autenticación y claves API, endpoints, gestión de errores, reintentos, paginación y límites de frecuencia, o depuración de una integración fallida."
category: dev
---

# Conexión de API

## Cuándo usarla
- Al conectar un servicio externo: pagos, correo, mapas, IA, CRM o cualquier otra API.
- Cuando una conexión existente se rompe, devuelve errores o choca con un límite de frecuencia.
- Antes de elegir un proveedor, para comprobar si su API realmente hace lo que se necesita.
- No cuando ya existe una conexión integrada y aprobada que hace el trabajo; se prefiere esa.

## Entradas que hay que cerrar antes de empezar
- Qué tiene que ocurrir en la práctica: lectura, escritura, sincronización o notificación, y con qué frecuencia.
- Documentación oficial del proveedor, versión de la API y entorno de pruebas si existe.
- Cómo se conecta: clave, OAuth o firma, y quién es el propietario de la cuenta.
- Límites: volumen previsto, coste por llamada y qué está prohibido enviar fuera.

## Pasos
1. Leer la documentación oficial de los endpoints relevantes, no solo ejemplos de la red.
2. Comprobar la autenticación, los permisos y el entorno Sandbox antes de tocar datos reales.
3. Hacer una llamada de prueba pequeña y leer la respuesta completa, incluidas las cabeceras.
4. Mapear los campos: qué se envía, qué vuelve, qué es obligatorio y qué pasa si falta un campo.
5. Gestionar la paginación hasta el final; la primera página no son todos los datos.
6. Construir la gestión de errores por tipo: autenticación, entrada errónea, no encontrado, servidor, límite de frecuencia.
7. Leer los límites de frecuencia en la documentación y respetarlos: cola, espera y Retry con Backoff.
8. Ante un 429, parar y esperar según las instrucciones del proveedor; no reintentar de inmediato ni más rápido.
9. Registrar un log sin secretos: hora, endpoint, estado e identificador de la solicitud.
10. Para escrituras externas, añadir una clave de idempotencia cuando sea posible, para no crear duplicados.
11. Probar de extremo a extremo con entrada real en el entorno de pruebas, incluidos casos límite y fallos.
12. Documentar la conexión: endpoints, límites, costes y qué hacer cuando cae.

## Claves y secretos
- Una clave se guarda solo en el mecanismo de secretos aprobado o en variables de entorno, nunca en el código.
- No pegar una clave en el chat, en un log, en una captura de pantalla ni en un archivo que se envíe.
- Una clave separada para cada entorno, solo con los permisos mínimos necesarios.
- Una clave filtrada se sustituye de inmediato; borrarla del código no basta.
- En el lado del cliente no se pone una clave secreta; una llamada sensible pasa por un servidor.

## Reglas de oro
- Fuente primaria: la documentación oficial y la respuesta real, no una publicación antigua ni la memoria.
- Nada de inventar: un endpoint no probado se informa como no probado.
- Comprobación antes de entregar: se probaron una llamada real, un error simulado y el límite de frecuencia.
- No enviar datos de usuarios a un proveedor sin necesidad y aprobación explícitas.
- Un error no se traga en silencio; el usuario recibe un mensaje claro y el log recibe los detalles.
- El coste y los límites se comprueban antes de activar, no después de la factura.

## Qué se considera terminado
- La conexión funciona de extremo a extremo en el entorno correcto, con entrada real y casos de fallo.
- Los errores, la paginación y el límite de frecuencia están gestionados y documentados.
- No hay ningún secreto en el código, el log o el documento; la clave está solo en el lugar aprobado.
- Está claro qué cuesta, cuál es el límite y qué pasa cuando el proveedor cae.
- Hay un informe de cierre: qué se hizo, qué no se envió o no se activó y cómo se verificó.

## Trampas
- Construir sobre un ejemplo de la red de una versión antigua de la API ya retirada.
- Ignorar la paginación y descubrir que falta la mitad de los datos solo en el cliente.
- Un Retry agresivo ante un 429 que agrava el bloqueo y pone en riesgo la cuenta.
- Suponer que un campo siempre vuelve; los proveedores cambian las respuestas sin preguntar.
- Probar solo el éxito y no el fallo, la caducidad del token o una entrada parcial.
- Poner una clave en el lado del cliente porque «es solo para probar» y dejarla ahí.

## Informe de cierre
- Qué se hizo: endpoints conectados, entorno y pruebas superadas.
- Qué no se envió: qué no se activó en producción y qué espera aprobación o una clave.
- Cómo se verificó: llamadas de prueba, errores probados y log sin secretos.
