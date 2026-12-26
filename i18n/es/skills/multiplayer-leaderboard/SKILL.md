---
name: multiplayer-leaderboard
description: Añade multijugador y tablas de clasificación sin inicio de sesión a un juego de Frostig: identidad por apodo, backend con Netlify Functions más Blobs, tablas globales semanales y de todos los tiempos, enlaces de desafío a amigos y fallo de red silencioso. Úsala al añadir puntuaciones, clasificaciones o funciones de desafiar a un amigo sin cuentas.
category: games
---
# Multijugador y tabla de resultados sin inicio de sesión

## Cuándo usarla
- Al añadir una tabla de resultados global, un desafío a un amigo o una comparación de puntuación a un juego.
- Cuando hace falta competencia sin cuentas, sin contraseñas y sin fricción de entrada.
- Cuando el juego vive como un archivo único y necesita un servidor pequeño y barato detrás.

## Principios
- Sin inicio de sesión: el jugador elige un apodo una vez y se guarda en el dispositivo.
- El juego está completo y funciona sin conexión; la red añade competencia, no bloquea el juego.
- Fallo de red silencioso: sin errores, sin indicador eterno, sin pérdida de progreso.
- Se recogen los datos mínimos: apodo y resultado. No correo, no nombre real, no ubicación.

## Pasos
1. Definid qué se clasifica: puntuación, tiempo, nivel máximo o racha: una métrica clara por tabla.
2. Construid un servidor pequeño en Netlify Functions con almacenamiento en Netlify Blobs.
3. Endpoint para enviar un resultado: apodo, puntuación, marca de tiempo e identificador del juego.
4. Endpoint para leer la tabla: líderes semanales y líderes de todos los tiempos.
5. La semana se reinicia según una semana calendario fija, y todos los tiempos se guarda por separado.
6. Validación en el lado del servidor: límites razonables de puntuación, longitud del apodo, filtrado básico de lenguaje ofensivo.
7. Limitación de frecuencia sencilla contra inundaciones, sin castigar a un jugador normal.
8. En el juego: pantalla de apodo única, con opción de cambiar el apodo en ajustes.
9. Envío del resultado solo al final de una ronda, en segundo plano, sin detener la pantalla de resultado.
10. Mostrar la tabla destacando la fila del jugador y su posición, aunque no esté entre los diez primeros.
11. Desafío a un amigo: un enlace que codifica la puntuación/los pasos del desafío, se abre directo al juego contra el objetivo.
12. Al terminar un desafío se muestra una comparación clara: lo tuyo frente a lo del amigo, y un botón de nuevo desafío.

## Apodo e identidad
- Apodo libre con límite de longitud y caracteres, guardado localmente y modificable.
- Sin contraseña y sin recuperación de cuenta: se explica con sencillez si preguntan.
- El mismo apodo puede aparecer en varios jugadores; es aceptable en un juego ligero.
- No se muestra identificador de dispositivo ni dato personal en la tabla pública.

## Fallo de red silencioso
- Un envío que falla se guarda en una cola local y se envía de nuevo en la siguiente oportunidad.
- Una tabla que no carga muestra la última tabla guardada, o un mensaje breve y tranquilo.
- Tiempo de espera corto para cada solicitud; el juego nunca espera a la red para continuar.
- Comprobad expresamente: modo avión, servidor desactivado, respuesta dañada.

## Privacidad y declaraciones
- El apodo y los resultados son datos que se recogen: se actualizan la política de privacidad y Data safety.
- La actualización entra en la misma versión que la función, no «después».
- No se añade seguimiento, analítica ni identificadores sin aprobación específica de Noam.

## Reglas de oro
- Comprobación de extremo a extremo antes de entregar: envío, lectura, reinicio semanal, desafío a un amigo.
- Nada de inventar: si el servidor no se probó en vivo, se dice expresamente.
- Publicación en un servidor activo o cambio de estructura de datos, solo con aprobación específica de Noam.
- Nada de rojo en el diseño de la tabla y el desafío, excepto logos de clientes tal cual.
- Después de las 17:00, lo no urgente se aplaza a mañana.
- Informe de cierre: qué se hizo, qué no se envió, cómo se verificó.

## Qué se considera terminado (verificación)
- Un resultado se envía y aparece en la tabla semanal y en la tabla de todos los tiempos.
- Un enlace de desafío se abre en otro dispositivo y muestra correctamente el objetivo del amigo.
- Sin red el juego funciona, y el resultado se envía cuando la red vuelve.
- Una puntuación anómala o un apodo ofensivo se rechazan en el lado del servidor.
- La política de privacidad y Data safety están actualizadas para la función.

## Trampas
- Confianza plena en el cliente: una puntuación falsificada inunda la tabla el primer día.
- Reinicio semanal según el reloj del dispositivo en lugar de una hora de servidor uniforme.
- Una tabla que solo muestra los diez primeros y el jugador no se encuentra: la motivación muere.
- Un enlace de desafío largo o roto al copiarlo a WhatsApp.
- Un error de red que bloquea la pantalla de resultado o borra el progreso.
- Recoger datos más allá del apodo y el resultado sin la declaración adecuada.
