---
name: git-workflow
description: "Úsala al trabajar con Git o GitHub: ramas, commits, pull requests, merges, rebases, conflictos, versiones, revisión de diffs o preparación de cambios para aprobación antes de hacer push."
category: dev
---

# Trabajo con Git

## Cuándo se usa
- En cualquier cambio de código, sitio web o documento que esté en un repositorio, desde la rama hasta el merge.
- Cuando hace falta un commit, un Pull Request, una revisión de cambios o una publicación de versión.
- Cuando hay un conflicto, una rama atascada o temor de que un cambio sobrescriba el trabajo de otro.
- No como sustituto de la copia de seguridad de archivos que no están en un repositorio.

## Datos a cerrar antes de empezar
- Qué repositorio, qué rama base y cuál es el objetivo del cambio en una frase.
- Si está permitido hacer push, abrir PR y hacer merge, o solo preparar en local.
- Reglas del proyecto: convenciones de commit, pruebas obligatorias, quién aprueba el merge.
- Si hay cambios locales de otros que no se deben tocar.

## Pasos
1. Revisa el estado: rama actual, cambios sin commitear y estado frente al remoto.
2. Actualiza la rama base antes de empezar, sin sobrescribir trabajo local.
3. Abre una rama dedicada con un nombre claro: tipo y objetivo, por ejemplo fix/login-redirect.
4. Haz cambios pequeños y focalizados; cada commit cuenta una historia.
5. Revisa el diff antes del commit: sin archivos ajenos, secretos ni cambios masivos de formato.
6. Escribe un mensaje de commit claro: qué cambió y por qué, no solo «actualización».
7. Ejecuta pruebas, lint y compilación como exija el proyecto, y registra el resultado.
8. Haz push solo tras aprobación explícita, salvo que se haya dado un permiso permanente para esta tarea.
9. Abre un PR con descripción: objetivo, cambios, cómo se probó, capturas si hay interfaz.
10. Atiende los comentarios de revisión con commits adicionales, no reescribiendo el historial en silencio.
11. Los conflictos se resuelven entendiendo ambos lados, no eligiendo un lado a ciegas.
12. Tras el merge: verifica que la base está actualizada y borra la rama solo con aprobación.

## Reglas de push y merge
- No se hace push sin aprobación; la aprobación para commitear no es aprobación para push ni merge.
- No se hace push forzado a una rama compartida; force-push solo en rama personal y con aprobación.
- No se hace merge de un PR propio sin revisión cuando el proyecto exige revisión.
- No se commitean secretos: claves, contraseñas y archivos de entorno quedan fuera del repositorio.
- Si un secreto entró en el historial, se para, se informa y se rota el secreto; borrar no basta.

## Reglas de oro
- Revisión antes de la entrega: el diff leído, las pruebas ejecutadas, el resultado informado tal como es.
- Nada de inventar: una prueba que no se ejecutó se informa como no ejecutada, con el motivo.
- Fuente primaria: el estado del propio repositorio, no el recuerdo de lo que debería haber en él.
- No se borra ni se reescribe el trabajo de otros sin aprobación explícita.
- Un cambio fuera del alcance de la tarea queda fuera, aunque sea «de paso».
- Toda acción irreversible se detiene para aprobación: borrar una rama, un reset, reescribir el historial.

## Qué cuenta como terminado
- El cambio en la rama correcta, en commits legibles, sin archivos ni secretos innecesarios.
- Las pruebas relevantes se ejecutaron y pasaron, o el fallo se informa con su salida.
- El PR describe objetivo, cambios y prueba, y espera aprobación si se requiere.
- Está claro qué se subió, qué queda en local y qué espera la decisión del usuario.
- Hay informe de cierre: qué se hizo, qué no se subió ni se envió, y cómo se verificó.

## Trampas
- Trabajar directamente sobre main por costumbre y descubrir luego que no hay vuelta atrás limpia.
- Un commit enorme con diez cambios que no se puede revisar ni revertir parcialmente.
- Commitear un archivo de entorno o una clave porque «ya estaba ahí».
- Resolver un conflicto eligiendo «lo nuestro» sin leer qué cambió el otro lado.
- Hacer push para «guardar» y descubrir que eso publicó un cambio sin terminar.
- Suponer que las pruebas pasaron porque pasaron ayer con otro código.

## Informe de cierre
- Qué se hizo: rama, commits, PR y estado del merge.
- Qué no se envió: qué queda en local y qué espera aprobación de push o merge.
- Cómo se verificó: diff leído, pruebas ejecutadas y sus resultados.
