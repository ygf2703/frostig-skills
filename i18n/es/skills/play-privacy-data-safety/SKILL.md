---
name: play-privacy-data-safety
description: Escribir y mantener una política de privacidad y las declaraciones de Seguridad de los datos de Google Play para un juego Frostig, cubriendo el ID de publicidad, el apodo y las puntuaciones, el alojamiento en Netlify y la actualización de las declaraciones en la misma versión que una funcionalidad. Úsala al preparar el envío a la tienda, añadir anuncios o tablas de clasificación, o auditar la recogida de datos.
category: games
---
# Política de privacidad y Seguridad de los datos

## Cuándo se usa
- Antes del primer envío a Google Play, cuando se requiere una dirección pública de la política.
- En cada versión que añade anuncios, tabla de clasificación, analítica o cualquier recogida de datos.
- Al comprobar que las declaraciones en la tienda coinciden con lo que la aplicación hace en la práctica.

## Principio central
- La declaración describe la realidad, no la intención. Primero se comprueba qué se recoge, luego se escribe.
- La actualización de la política y de Seguridad de los datos entra en la misma versión que la funcionalidad que la requiere.
- Si no está claro qué recoge un SDK, se comprueba la documentación oficial. No se adivina ni se inventa.

## Cartografía de datos antes de escribir
1. Enumera cada fuente de datos: el propio juego, el SDK de anuncios, el servidor de puntuaciones, el almacenamiento local.
2. Para cada fuente: qué dato, para qué, si sale del dispositivo, a quién y cuánto tiempo se guarda.
3. ID de publicidad: lo recoge el SDK de anuncios para publicidad y medición: se declara.
4. Apodo y puntuaciones: se envían al servidor de la tabla y se muestran públicamente: se declaran.
5. Progreso, monedas y logros solo locales: no salen del dispositivo; se indica.
6. Comprueba los permisos en el manifiesto; un permiso que no hace falta se retira, no se explica.

## Escritura de la política
- Página pública sencilla, en hebreo y en inglés, accesible sin iniciar sesión.
- Alojamiento en Netlify como sitio estático separado para cada juego, con una dirección estable que no cambie.
- Estructura clara: quiénes somos, qué se recoge, para qué, uso compartido con terceros, conservación, derechos, contacto.
- Nombres de proveedores relevantes (anuncios, alojamiento) sin identificadores de cuenta y sin claves.
- Fecha de última actualización al principio de la página, y su actualización en cada cambio sustancial.
- Lenguaje sencillo de persona, no texto jurídico copiado que no encaje con el juego.

## Rellenar Seguridad de los datos en la consola
1. Responde según la cartografía: recogida, uso compartido, finalidad, obligatorio u opcional, cifrado en tránsito.
2. El ID de publicidad se marca como recogido y compartido con fines publicitarios, tal como el SDK hace en la práctica.
3. Apodo y puntuaciones se marcan como actividad en el juego o contenido del usuario, si la tabla está activa en la versión.
4. Solicitud de eliminación de datos: vía de contacto clara y tratamiento real de las solicitudes que lleguen.
5. Compara el formulario con la política escrita línea a línea; una contradicción es un bug.
6. Guarda una captura o un registro de las declaraciones enviadas con cada versión.

## Sincronización con las versiones
- Una funcionalidad nueva que recoge un dato no sale sin política y formulario actualizados en el mismo envío.
- Retirar una funcionalidad también actualiza las declaraciones; no se deja una recogida que ya no existe.
- Cambiar el SDK de anuncios obliga a revisar la cartografía de nuevo, aunque el código no haya cambiado.
- Antes de enviar a revisión se recorre la lista de control: política en vivo, enlace correcto, formulario coincidente.

## Reglas de oro
- Nada de inventar en las declaraciones: lo no verificado no se declara, y lo que se recoge no se oculta.
- Prueba de principio a fin antes de entregar: el enlace se abre públicamente, sin iniciar sesión, en el móvil y en el ordenador.
- Publicar una política nueva o cambiar declaraciones, con aprobación puntual de Noam.
- Sin datos personales innecesarios en la política: solo datos de contacto comerciales.
- Después de las 17:00, lo no urgente se aplaza a mañana.
- Informe de cierre: qué se hizo, qué no se envió, cómo se verificó.

## Qué se considera terminado (verificación)
- La dirección de la política está en vivo y es pública, en hebreo y en inglés, con fecha de actualización correcta.
- La cartografía cubre anuncios, apodo y puntuaciones, y cada SDK del paquete.
- El formulario de Seguridad de los datos coincide con la política y con la cartografía, sin contradicciones.
- El enlace en la consola y en la página de la tienda apunta a la dirección correcta para el juego correcto.

## Trampas
- Declaración de «no se recoge nada» cuando hay un SDK de anuncios con ID de publicidad.
- Política de un juego enlazada a otro juego con funcionalidades distintas.
- Actualización de una funcionalidad en una versión y declaraciones «en la próxima versión»: una brecha que invita al rechazo.
- Enlace de política que exige iniciar sesión o se rompe tras un cambio de alojamiento.
- Promesa de eliminación o de no compartir que el sistema en la práctica no cumple.
- Copiar una política genérica con cláusulas sobre datos que el juego ni siquiera recoge.
