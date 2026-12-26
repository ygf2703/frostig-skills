---
name: goodraise-ui-ux
description: Trabaja en la UI/UX y la capa de interfaz de GoodRaise para campañas de recaudación de fondos de organizaciones sin fines de lucro. Úsala para flujos del creador de campañas, tipos de campaña de embajadores/recompensas/donación, pantallas de analítica, informes de estado y correcciones de interfaz enviadas para revisión.
category: product
---
# GoodRaise — UI/UX y capa de interfaz

## Cuándo usarla
- Al trabajar en la interfaz de GoodRaise: creador de campañas, pantallas de control y analítica, página del donante o correcciones de UI/UX.
- Cuando hace falta una revisión de producto, un informe de estado o propuestas de mejora de la interfaz.
- Al tocar las diferencias entre tipos de campaña o los textos de pago y confianza en la interfaz.

## Qué es el producto y cuál es el mensaje
- GoodRaise es un sistema inteligente de gestión de campañas de recaudación para organizaciones sin fines de lucro, creado por Noam y Ran.
- Mensaje central: toda la gestión de la campaña en un solo lugar, ante los ojos del director de campaña, desde el diseño pasando por la personalización y el seguimiento de datos hasta el apoyo analítico en la toma de decisiones, con apoyo operativo si hace falta.
- Tres tipos de campaña: embajadores, recompensas y página de donación. El director elige un tipo, y los valores y la analítica cambian en consecuencia. Los resultados y la analítica de embajadores y recompensas son distintos entre sí, y la conexión entre tipos debe comprobarse, no darse por supuesta.
- El tipo se elige en el creador y se bloquea tras crear un borrador; no hay paso entre tipos. El lado de embajadores se distingue por asignación de embajador, clasificación, grupos, premios y analítica de embajadores sin métricas de recompensas.

## División del trabajo
- Ran se encarga del backend y conectará la plataforma a AWS cuando esté lista. Noam y Lehav se encargan de la UI/UX y la capa de interfaz.
- No se construye ni se promete una capa de backend (donantes, recibos, permisos, restablecimiento de contraseña) dentro del trabajo de interfaz; se marca expresamente la dependencia del backend.
- Un dato que no llega del backend no se inventa en la interfaz. Se muestra un estado vacío o «no hay datos suficientes» en lugar de una cifra inventada.

## Pasos
1. Leed el estado actual del producto antes de cambiar: qué está activo, qué está desactivado, qué espera al backend. Una base de datos desactivada frente a la aplicación produce estados contradictorios y guardado local: no son necesariamente defectos del producto, y no se informa de ellos como tales sin comprobarlo con Noam.
2. Revisión de solo lectura cuando esa es la petición: sin crear, editar, publicar ni pagar. Los datos de acceso temporales se guardan solo en almacenamiento seguro; una contraseña enviada por chat no se usa y se recomienda cambiarla.
3. Cada cambio de interfaz se deriva del mensaje central: ¿ve y gestiona el director de campaña todo en un solo lugar, ante sus ojos, dentro de su campaña?
4. Comprobad cada tipo de campaña por separado: campos, KPI, analítica y casos límite (recompensa agotada, campaña terminada, demasiado pocas donaciones para una puntuación de salud).
5. Textos de pago y confianza: pago seguro y directamente a la organización, en formulación genérica sin nombre de proveedor, salvo que Noam haya aprobado un proveedor realmente conectado. No se inventa una conexión de pago que no existe, ni se muestra un logo de proveedor como prueba de conexión.
6. Los campos de confianza (artículo 46, comisiones, cancelación) se muestran cuando están rellenos con datos, no como promesa vacía. Modelo de precios sin cifras inventadas.
7. Comprobad el móvil: desbordamiento de tablas, formularios largos y botón de acción accesible. Corregid y luego comprobad de nuevo en la misma pantalla.
8. Envío a main solo en el alcance que Noam aprobó. Tras el envío: la compilación pasa, y verificación en vivo de lo que se pueda verificar en vivo; lo verificado solo en código se indica como tal.
9. Informe solo en el alcance que pidió Noam: cuando pide solo un informe de estado actual, sin mencionar qué se hizo, sin ampliaciones. Cuando lo reduce a «solo nuestra parte», solo nuestra parte.

## Reglas de oro
- Nada de inventar sobre conexiones: una conexión de pago, backend o dato en vivo no verificado se dice que no está verificado.
- Un ejemplo de campaña real se presenta con formulación exacta: si la campaña no se ejecutó en GoodRaise, no se afirma que se ejecutó en ella.
- Aprobación específica antes de enviar, publicar o hacer un envío más allá del alcance aprobado.
- Comprobación antes de entregar: una pantalla corregida se vuelve a comprobar, incluido móvil y estado vacío.
- Nada de rojo en los diseños, excepto logos existentes que no se tocan.

## Qué se considera terminado (verificación)
- El cambio se ve en la interfaz, en los tres tipos de campaña relevantes o se indicó dónde no se comprobó.
- No hay nombre de proveedor de pago ni afirmación de conexión no aprobada; la formulación es genérica y segura-directa-a-la-organización.
- La compilación pasa; se hizo verificación en vivo de lo posible, y el resto se marca «verificado solo en código».
- Informe de cierre en el alcance que pidió Noam: qué se hizo, qué no se envió, cómo se verificó, o solo informe de estado actual si así lo pidió.

## Trampas
- Informar de una avería del producto que en realidad es una base de datos desactivada o una campaña que Noam aún no cerró.
- Mostrar analítica de recompensas en una campaña de embajadores o viceversa.
- Dejar un nombre antiguo de proveedor de pago en una pantalla después de retirarlo de otras: se escanean todas las superficies.
- Prometer verificación en vivo del lado de recompensas sin una campaña de recompensas activa; depende de un primer cliente con lista de recompensas.
- Ampliar un informe más allá del alcance que Noam redujo.

## Lista de comprobación para cada cambio de interfaz
- [ ] Se leyó el estado actual: qué está activo, qué está desactivado, qué espera al backend.
- [ ] El cambio sirve al mensaje central: todo en un solo lugar ante los ojos del director.
- [ ] Comprobado en campaña de embajadores: asignación, clasificación, grupos, premios, analítica.
- [ ] Comprobado en campaña de recompensas: lista de recompensas, recompensa agotada, ingresos por recompensas.
- [ ] Comprobado en página de donación: importes, confianza, paso de pago genérico y seguro.
- [ ] Estado vacío comprobado: sin campañas, campaña terminada, pocas donaciones.
- [ ] La puntuación de salud muestra «no hay datos suficientes» cuando no hay base, no una cifra inventada.
- [ ] Los campos de artículo 46, comisiones y cancelación se muestran solo cuando están rellenos.
- [ ] Móvil comprobado: las tablas no se desbordan, formulario utilizable, botón accesible.
- [ ] No hay nombre de proveedor de pago ni afirmación de conexión no aprobada en ninguna pantalla.
- [ ] Nada de rojo en el diseño, excepto logos existentes.
- [ ] La compilación pasa; lo verificado en vivo y lo verificado solo en código se separan en el informe.
- [ ] El informe solo en el alcance que pidió Noam, sin ampliaciones.

## Formulaciones de estado
- Correcto: «Verificado en código y en compilación; la verificación en vivo espera a una campaña de recompensas de un primer cliente».
- Incorrecto: «El lado de recompensas funciona» cuando no se comprobó en una campaña activa.
- Correcto: «El dato no llega del backend, por eso la etiqueta no se muestra».
- Incorrecto: inventar un valor en la interfaz para que la pantalla parezca llena.
