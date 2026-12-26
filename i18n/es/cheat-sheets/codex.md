# Hoja de referencia: Codex

El agente de código de OpenAI: trabaja en la terminal (CLI), en la nube o dentro de un editor. Recibe una tarea en lenguaje natural, lee el repo, edita archivos y ejecuta pruebas en un entorno aislado.

## Inicio (CLI)

| Comando | Qué hace |
|---|---|
| `codex` | Sesión interactiva en la carpeta del proyecto |
| `codex "tarea"` | Tarea con una instrucción lista |
| `codex exec "tarea"` | Ejecución no interactiva (para scripts/CI) |
| `codex resume` | Continuar una sesión anterior |
| `codex --help` | Todas las opciones |

## Modos de aprobación y permisos

| Modo | Significado | Cuándo |
|---|---|---|
| Solo lectura | El agente solo lee y propone | Exploración, revisión |
| Aprobación para cada acción | Pregunta antes de editar/ejecutar un comando | Trabajo normal, código sensible |
| Automático en la carpeta | Edita y ejecuta dentro del proyecto sin preguntar | Tareas rutinarias, rama separada |
| Acceso completo | Sin límites de sandbox | Solo en un entorno aislado y a conciencia |

Regla práctica: empieza con aprobación para cada acción; pasa a automático solo cuando confíes en la tarea y la rama esté aislada.

## Archivo AGENTS.md — las instrucciones para el agente

En la raíz del repo (también puede ir en subcarpetas). Qué escribir:

```markdown
# Instrucciones para el agente
## El proyecto
[qué es, stack, estructura de carpetas]
## Comandos
- Pruebas: `npm test` | Lint: `npm run lint` | Compilación: `npm run build`
## Reglas
- Cambios pequeños y enfocados; no reescribir archivos enteros sin necesidad
- Ejecutar las pruebas después de cada cambio e informar del resultado
- No tocar: [archivos de secretos, migraciones, ...]
```

## Trabajar bien

- **Tarea = entregable + criterio.** "Añade un botón de exportar a CSV en la pantalla de informes; las pruebas pasan".
- Una tarea grande se descompone: varias tareas pequeñas son mejores que una enorme.
- Trabaja en una rama separada; revisa el diff antes de fusionar, como el código de un desarrollador humano.
- Dale al agente el mensaje de error completo, no una descripción del mismo.
- Pide un resumen al final: qué cambió, qué archivos, qué se probó, qué queda abierto.
- En la nube: puedes ejecutar varias tareas en paralelo en distintos repos/ramas y revisar los PR.

## Claude Code frente a Codex — elección rápida

| | Claude Code | Codex |
|---|---|---|
| Archivo de instrucciones | `CLAUDE.md` | `AGENTS.md` |
| Entorno | Terminal local | Terminal + nube + editor |
| Fortaleza típica | Conversación larga, edición guiada | Tareas independientes, paralelismo |
| Consejo | Bueno para pensar en conjunto | Bueno para "toma la tarea y vuelve con un PR" |

Puedes mantener ambos archivos de instrucciones en el repo: el mismo contenido, dos nombres.
