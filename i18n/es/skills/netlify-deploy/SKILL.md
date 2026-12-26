---
name: netlify-deploy
description: Despliega un sitio estático o una pequeña herramienta web en Netlify mediante despliegue manual en ZIP. Úsala para crear un sitio Netlify con nombre, subir un ZIP de despliegue con o sin Functions, verificar la URL pública o actualizar un sitio de vista previa existente sin tocar otros sitios.
category: web
---
# Despliegue manual en Netlify

## Cuándo se usa
- Cuando se sube una pequeña herramienta web, una página de vista previa o un sitio estático a alojamiento público en Netlify.
- Cuando se actualiza un sitio de vista previa existente con una versión corregida.
- Cuando la herramienta necesita Functions del lado del servidor, por ejemplo resolver un enlace o una descarga que el navegador no puede hacer directamente.

## Antes de empezar
- Verifiquen el acceso a la cuenta Netlify de Noam por la vía que él aprobó para esta tarea. No supongan una conexión existente ni pidan una contraseña en el chat.
- Revisen si el sitio ya existe y con qué nombre. Un sitio nuevo recibe un nombre claro y acordado; no se crea un sitio duplicado para la misma herramienta sin necesidad.
- No se tocan otros sitios de la cuenta: no se borra, no se cambian configuraciones, no se transfiere un dominio, sin aprobación puntual explícita.

## Pasos
1. Construyan el producto final localmente y revísenlo tal como se alojará: archivos estáticos, rutas relativas y página de entrada correcta. La exportación para alojamiento es una construcción separada: se ejecuta antes de subir.
2. Si hay Functions, ubíquenlas en la estructura que el ZIP espera junto a los archivos estáticos, y verifiquen que cada ruta de función se llame desde la interfaz por la ruta correcta. Limiten cada función de obtención a los anfitriones, tipos de archivo y tamaño que la herramienta necesita; la entrada del usuario no es confiable.
3. Empaqueten un ZIP de despliegue limpio: solo archivos del sitio y las funciones, sin archivos fuente innecesarios, sin secretos, claves ni archivos de entorno. Revisen el contenido del ZIP antes de subir.
4. Creen un sitio nuevo con el nombre acordado, o elijan el sitio de vista previa existente para actualizar. Asegúrense dos veces de que es el sitio correcto antes de desplegar: desplegar en el sitio equivocado sobrescribe un sitio en vivo.
5. Realicen el manual deploy del ZIP y esperen a que termine el despliegue, no solo la subida. Un error de construcción o de función es un fracaso, aunque los archivos hayan subido.
6. Verifiquen públicamente en la dirección del sitio: abran la URL como visitante externo, ejecuten el flujo central con entrada real, incluida la descarga del resultado y su apertura, y revisen en móvil y también en computadora.
7. Prueben al menos una entrada de fallo en la dirección pública, no solo localmente. Lo que funciona localmente y se bloquea en el alojamiento es un fracaso de entrega.
8. Si el despliegue falló o la verificación falló, corrijan y vuelvan a desplegar en el mismo sitio, y luego verifiquen de nuevo el mismo flujo en la dirección pública.
9. Informen a Noam: nombre del sitio, dirección pública, qué se desplegó, qué se verificó en la dirección en vivo y qué no se revisó. Publicar la dirección más allá o distribuirla, solo con aprobación puntual.

## Reglas de oro
- No se tocan otros sitios de la cuenta. El alcance del despliegue es un solo sitio indicado.
- Revisión de principio a fin antes de entregar: una dirección pública que no se ejecutó con entrada real no está "en vivo y lista".
- Nada de inventar: un despliegue que terminó sin error no prueba que la herramienta funcione; la verificación en la dirección en vivo lo prueba.
- Sin secretos en el ZIP: ni claves, ni tokens, ni archivos de entorno. Si una función necesita un secreto, se define en la configuración del sitio con la aprobación de Noam, no se empaqueta en un archivo.
- El nombre del sitio y la dirección se informan exactamente como son, sin acortar ni adivinar.

## Qué cuenta como terminado (verificación)
- El despliegue terminó con éxito en el sitio correcto, y la dirección pública se abre.
- El flujo central se ejecutó en la dirección en vivo con entrada real, y el resultado se descargó y se abrió.
- Las Functions, si las hay, responden en la dirección en vivo y no solo localmente.
- Otros sitios de la cuenta no se modificaron.
- Informe de cierre: qué se hizo, qué no se envió/no se distribuyó y cómo se verificó.

## Trampas
- Desplegar en el sitio equivocado y sobrescribir el sitio en vivo de otra herramienta.
- Empaquetar una carpeta de proyecto completa con secretos y archivos fuente en lugar de un producto limpio.
- Declarar "en vivo" basándose en un mensaje de despliegue sin abrir la dirección pública.
- Functions que funcionan localmente pero cuya ruta en el ZIP es errónea, de modo que en el alojamiento dan 404.
- Crear un sitio nuevo en cada corrección en lugar de actualizar el sitio de vista previa existente, y perder la dirección que Noam ya está revisando.
- Compartir la dirección hacia afuera antes de la aprobación puntual de Noam.

## Lista de verificación de despliegue
- [ ] Acceso a la cuenta verificado por la vía que Noam aprobó para la tarea.
- [ ] El sitio correcto identificado: nuevo con nombre acordado o existente para actualizar.
- [ ] Otros sitios de la cuenta no se tocarán.
- [ ] El producto revisado localmente tal como se alojará, incluida página de entrada y rutas.
- [ ] Functions en la estructura correcta en el ZIP y sus rutas coinciden con la interfaz.
- [ ] Obtención del servidor limitada a anfitriones, tipos y tamaño requeridos.
- [ ] Contenido del ZIP revisado: solo archivos del sitio y funciones, sin secretos ni fuente innecesaria.
- [ ] El despliegue terminó con éxito, no solo la subida.
- [ ] La dirección pública se abre como visitante externo.
- [ ] El flujo central se ejecutó en la dirección en vivo con entrada real.
- [ ] El resultado se descargó desde la dirección en vivo, se abrió y se revisó.
- [ ] Una entrada de fallo se probó en la dirección en vivo y devuelve un mensaje claro.
- [ ] Revisado en móvil y en computadora.
- [ ] Informe listo: nombre del sitio, dirección exacta, qué se verificó, qué no se distribuyó.

## Manejo de un fallo de despliegue
1. Lean el error de despliegue o de función tal como es, sin adivinar.
2. Corrijan la causa en el producto o en la estructura del ZIP.
3. Vuelvan a desplegar solo en el mismo sitio.
4. Verifiquen de nuevo el mismo flujo en la dirección pública antes de informar éxito.
