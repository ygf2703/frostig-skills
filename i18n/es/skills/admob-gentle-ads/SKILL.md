---
name: admob-gentle-ads
description: Integra anuncios AdMob suaves en un juego de Frostig: anuncios recompensados de bonificación que el jugador elige y un solo intersticial en las transiciones de capítulo, sin banners, con consentimiento UMP y un puente AndroidAds para WebView. Úsala al añadir, conectar o comprobar la monetización en un juego.
category: games
---
# AdMob suave

## Cuándo se usa
- Al añadir anuncios a un juego nuevo o conectar anuncios a un juego existente.
- Al comprobar por qué un anuncio no carga, no se muestra o no concede la bonificación.
- Tras publicar en la tienda, al vincular la aplicación de AdMob a la página de la tienda.

## La política: no negociable
- Solo anuncios suaves: bonificación a elección del jugador + transición de capítulo/mundo. Sin banner.
- Sin anuncios en mitad de un nivel, en mitad de una pista o en mitad de una acción.
- Sin anuncio obligatorio para seguir jugando; el juego está completo aunque no se vea ningún anuncio.
- Frecuencia limitada: una transición de capítulo es un evento raro, no cada pantalla de resultado.

## Tipos de anuncios
- Rewarded: el jugador pulsa voluntariamente «bonificación» y recibe monedas/una pista/continuar a cambio.
- Interstitial: solo uno en la transición de capítulo o mundo, en un punto de pausa natural.
- Sin banner, sin anuncio de apertura, sin anuncios dentro de los menús.

## Pasos
1. Crea una aplicación de AdMob separada para cada juego, con unidades publicitarias separadas para cada tipo.
2. Nombres de unidades claros según su función, por ejemplo bonificación-monedas y transición-capítulo.
3. Integra los identificadores de la aplicación y de las unidades en la configuración del contenedor, no dispersos por el código del juego.
4. Construye un puente `AndroidAds` entre el juego y el contenedor: petición de bonificación, petición de transición y respuesta de vuelta.
5. El juego pregunta si hay un anuncio listo antes de mostrar un botón de bonificación activo.
6. La bonificación se concede solo tras un evento de recompensa real del SDK, no al pulsar ni al cerrar antes de tiempo.
7. Precarga del siguiente anuncio tras mostrar uno, sin bloquear el juego esperando.
8. Fallo de carga o sin inventario: el botón se desactiva en silencio o se oculta, sin mensaje de error para el jugador.
9. Activa UMP para el consentimiento de privacidad en las regiones requeridas, antes de la primera petición de anuncio.
10. Prueba en modo de prueba con unidades de prueba antes de cada versión que salga al exterior.
11. Actualiza la política de privacidad y Data safety en la misma versión en la que entran los anuncios.
12. Tras publicar en la tienda, vincula la aplicación de AdMob a la página oficial de la tienda.

## Experiencia del jugador
- El botón de bonificación explica exactamente qué se recibe, antes de pulsar.
- Tras verlo, la bonificación entra de inmediato y se muestra claramente en la pantalla de resultado.
- Cerrar un anuncio de transición devuelve exactamente al lugar del que se salió, sin perder progreso.
- El sonido del juego se silencia durante el anuncio y vuelve después.
- Sin diseño engañoso que haga pulsar un anuncio por error.

## Pruebas
- Las unidades de prueba cargan y se muestran, y la recompensa llega una sola vez.
- Cerrar antes de tiempo un Rewarded no concede bonificación ni rompe la pantalla.
- Una transición de capítulo muestra como máximo un anuncio, y no en cada nivel.
- Sin red, el juego funciona completo y el botón de bonificación no se atasca.
- La pantalla de UMP aparece donde se requiere y la elección se guarda.
- Lo que no se verificó en un dispositivo real con inventario real se indica como no verificado.

## Reglas de oro
- Solo anuncios suaves: bonificación a elección + transición de capítulo, sin banner. Siempre.
- Comprobación de principio a fin antes de entregar, incluido fallo de red y cierre anticipado.
- Nada de inventar: si el inventario no se verificó, se dice y no se prometen ingresos.
- Cambiar la política publicitaria o añadir un tipo nuevo, solo con aprobación puntual de Noam.
- Los identificadores publicitarios y las claves no entran en informes públicos ni en un repositorio abierto.
- Informe de cierre: qué se hizo, qué no se envió, cómo se verificó.

## Qué cuenta como terminado (verificación)
- Las dos unidades publicitarias funcionan en modo de prueba, y la bonificación se concede solo por una recompensa real.
- Sin banner y sin anuncios en mitad del juego: comprobado en el código y en el uso.
- UMP, política de privacidad y Data safety actualizados y coherentes.
- Tras publicar: la vinculación a la tienda se hizo y se verificó en la consola de AdMob.

## Trampas
- Conceder la bonificación al pulsar en lugar de en el evento de recompensa: economía rota y falsificación fácil.
- Interstitial en cada pantalla de resultado que convierte la «transición de capítulo» en una molestia.
- Pulsar tu propio anuncio en pruebas en vivo: riesgo para la cuenta.
- Olvidar UMP o una declaración de datos que contradice el SDK real.
- Un puente que no responde cuando el anuncio falla y el juego espera para siempre.
- Vincular AdMob a la tienda antes de que la página esté en vivo, o a la aplicación equivocada.
