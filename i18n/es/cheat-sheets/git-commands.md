# Hoja de referencia: comandos de Git

## Día a día

| Comando | Qué hace |
|---|---|
| `git status` | Qué ha cambiado, qué está pendiente |
| `git add <archivo>` / `git add .` | Preparar los cambios para el commit |
| `git commit -m "mensaje"` | Guardar una versión |
| `git pull` | Traer las actualizaciones del servidor |
| `git push` | Subir los commits al servidor |
| `git log --oneline -10` | Historial corto |
| `git diff` | Cambios no añadidos |
| `git diff --staged` | Cambios añadidos y pendientes |

## Ramas

| Comando | Qué hace |
|---|---|
| `git branch` | Lista de ramas |
| `git switch -c <nombre>` | Rama nueva y cambio a ella |
| `git switch main` | Cambio a la rama principal |
| `git merge <rama>` | Fusionar una rama en la actual |
| `git branch -d <rama>` | Eliminar una rama ya fusionada |
| `git push -u origin <rama>` | Subir una rama nueva al servidor |

## Inicio y clonado

```bash
git clone <dirección-del-repo>   # clonar un repo existente
git init                         # repo nuevo en la carpeta actual
git remote add origin <dirección> # conectar con el servidor
git remote -v                    # comprobar las conexiones
```

## Corregir errores

| Situación | Comando |
|---|---|
| Deshacer un cambio en un archivo (aún no añadido) | `git restore <archivo>` |
| Sacar de staging (el cambio se conserva) | `git restore --staged <archivo>` |
| Corregir el mensaje del último commit | `git commit --amend -m "nuevo"` |
| Deshacer el último commit, los cambios se conservan | `git reset --soft HEAD~1` |
| Deshacer un commit ya subido | `git revert <hash>` |
| Guardar temporalmente a un lado | `git stash` y luego `git stash pop` |
| Cómo era un archivo en una versión anterior | `git show <hash>:<archivo>` |

## Conflictos en la fusión

1. `git status`: qué archivos están en conflicto.
2. Abre el archivo, busca `<<<<<<<`, elige o fusiona a mano, borra las marcas.
3. `git add <archivo>` y luego `git commit`.
4. Te arrepientes a mitad: `git merge --abort`.

## Buenos mensajes de commit

```
feat: añadir exportación CSV a la pantalla de informes
fix: corregir el cierre al cargar una imagen grande
docs: actualizar las instrucciones de instalación
refactor: dividir el módulo de pagos
```
Verbo en imperativo o presente, primera línea de hasta 50 caracteres, cuerpo solo si hace falta explicar el porqué.

## Reglas generales

- **Commits pequeños y frecuentes**, mejor que uno enorme una vez por semana. Cada commit = un cambio lógico.
- `git pull` antes de empezar a trabajar; `git push` al final del día.
- Una rama por funcionalidad o corrección; main siempre funciona.
- **No** hagas commit de secretos: claves, contraseñas, `.env`. Añádelos a `.gitignore` desde el primer día.
- `git push --force` solo en tu rama, y solo cuando entiendas por qué. En main, nunca.
- Antes de `reset --hard`, para y respira: borra trabajo no guardado.
- ¿Atascado? `git status` y `git log --oneline` responden a la mayoría de las preguntas.
