# Hoja de referencia: Claude Code

Agente de código en el terminal: lee el repositorio, edita archivos, ejecuta comandos y realiza tareas de principio a fin según una instrucción en lenguaje natural.

## Inicio

| Comando | Qué hace |
|---|---|
| `claude` | Abrir una sesión interactiva en la carpeta del proyecto |
| `claude "tarea"` | Ejecutar una tarea y salir |
| `claude -c` | Continuar la última sesión |
| `claude -r` | Elegir una sesión anterior para continuar |
| `claude --help` | Todas las opciones |
| `/init` | Crear un archivo `CLAUDE.md` con el contexto del proyecto |
| `/help` | Lista de comandos dentro de la sesión |

## Comandos dentro de la sesión

| Comando | Uso |
|---|---|
| `/clear` | Limpiar el contexto y empezar de cero |
| `/compact` | Comprimir el contexto al acercarse al límite |
| `/model` | Cambiar de modelo |
| `/cost` | Coste/uso de la sesión |
| `/review` | Revisión de código de los cambios |
| `Esc` | Detener una acción a mitad |
| `Esc Esc` | Volver a un mensaje anterior / rehacer la conversación |
| `Shift+Tab` | Cambiar entre modos de aprobación (normal / edición automática / planificación) |
| `!comando` | Ejecutar un comando de shell directamente |
| `@archivo` | Adjuntar un archivo al contexto |

## Archivo CLAUDE.md: la memoria del proyecto

Se coloca en la raíz del repositorio. Cada sesión lo lee automáticamente. Qué escribir:

```markdown
# El proyecto
[Una frase: qué es, qué stack]
## Comandos
- Compilar: `npm run build` | Pruebas: `npm test` | Ejecutar: `npm run dev`
## Reglas
- [Convenciones de código, nombres, qué no tocar]
- Español en la interfaz, inglés en el código y los comentarios
```

## Cómo trabajar bien con el agente

- **Una tarea clara por sesión.** «Corrige el bug de inicio de sesión» es mejor que «mejora la aplicación».
- **Planificación antes de la ejecución** en tareas grandes: pide un plan, apruébalo y luego «ejecuta».
- Da un criterio de finalización: «las pruebas pasan + captura de pantalla de la pantalla».
- Pide autocomprobación: «ejecuta las pruebas y muéstrame la salida».
- ¿Cambio grande? Una rama git separada, para poder volver atrás.
- ¿Sesión larga y confusa? `/clear` y se empieza de cero con un resumen breve.
- No apruebes comandos a ciegas: lee qué va a ejecutar el agente, sobre todo borrados y pushes.

## Prompts útiles

```
Explica cómo funciona [módulo]: archivos principales y flujo de datos, sin cambiar código.
Encuentra por qué falla [prueba]. Primero la explicación; tras mi aprobación, corrige.
Añade [funcionalidad] según el patrón existente en [archivo de ejemplo]. Escribe también una prueba.
Revisa el último diff: bugs, seguridad, casos límite. Sin cumplidos.
```
