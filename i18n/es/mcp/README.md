# MCP — conexión de herramientas externas al agente de IA

Guía breve en español: qué es MCP, cómo conectar servidores MCP a Claude Code, Codex y Muse, y qué servidores vale la pena conocer.

## ¿Qué es MCP?

**MCP** (siglas de Model Context Protocol) es un protocolo abierto que permite a un agente de IA conectarse a herramientas y fuentes de información externas de forma uniforme: archivos, GitHub, navegador, bases de datos, Slack, Notion y más.

La idea es sencilla:

- **Un servidor MCP** es un programa pequeño que expone capacidades: «herramientas» (Tools) que el agente puede activar, y a veces también recursos (Resources) y prompts preparados.
- **Un cliente MCP** es el propio agente (Claude Code, Codex, Muse), que se conecta al servidor y ofrece sus herramientas al modelo.
- La conexión suele ser local: el cliente ejecuta el servidor como proceso en tu ordenador (stdio), o se conecta a un servidor remoto mediante HTTP.

En lugar de que cada agente construya una integración separada para cada servicio, se escribe un único servidor MCP, y todo cliente compatible con el protocolo puede usarlo. Es el «USB-C del mundo de la IA».

> Atención: un servidor MCP se ejecuta con tus permisos y puede tocar los archivos, las cuentas y las claves que le des. Lee la advertencia de seguridad del final antes de conectar nada.

## ¿Cómo se conecta?

### Claude Code

La forma rápida es el comando `claude mcp add`:

```bash
# Servidor local (stdio), por ejemplo filesystem sobre la carpeta del proyecto
claude mcp add filesystem -- npx -y @modelcontextprotocol/server-filesystem /path/to/project

# Con una variable de entorno (clave de API)
claude mcp add brave-search -e BRAVE_API_KEY=YOUR_BRAVE_API_KEY
```

Opciones útiles:

- `--scope user` — disponible en todos tus proyectos (por defecto, el alcance es local al proyecto).
- `--scope project` — se guarda en el archivo `.mcp.json` de la carpeta del proyecto y se comparte con el equipo mediante git.
- `claude mcp list` — lista de servidores conectados.
- `claude mcp remove <name>` — eliminar un servidor.

Ejemplo de `.mcp.json` para un proyecto (scope project). Atención: la clave no está escrita en el archivo; se toma de una variable de entorno:

```json
{
  "mcpServers": {
    "filesystem": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-filesystem", "."]
    },
    "memory": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-memory"]
    },
    "brave-search": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-brave-search"],
      "env": {
        "BRAVE_API_KEY": "${BRAVE_API_KEY}"
      }
    }
  }
}
```

### Codex

En Codex, los servidores MCP se definen en el archivo `~/.codex/config.toml`:

```toml
[mcp_servers.filesystem]
command = "npx"
args = ["-y", "@modelcontextprotocol/server-filesystem", "/path/to/project"]

[mcp_servers.brave-search]
command = "npx"
args = ["-y", "@modelcontextprotocol/server-brave-search"]
env = { BRAVE_API_KEY = "…" }  # Preferible: variable de entorno del shell, no una clave en el archivo
```

También se puede desde la línea de comandos: `codex mcp add <name> -- <command>`. Para detalles exactos, consulta la documentación oficial de Codex.

### Muse

En Muse no se editan archivos JSON a mano. La conexión de un servicio externo se hace desde la pantalla de conexiones (Connectors) de la aplicación: se elige un servicio existente de la lista o se añade una conexión personalizada (custom connector) a un servidor MCP remoto según las instrucciones en pantalla. Las claves y contraseñas se entregan solo a través de la pantalla de conexión segura, nunca en el chat ni en un archivo.

## Servidores MCP recomendados

La tabla reúne servidores conocidos y aceptados. Algunos de los servidores originales del equipo de MCP pasaron a archivo y fueron sustituidos por servidores oficiales de los propietarios del servicio; en esos casos se indica «consulta la documentación oficial», y conviene comprobar allí el nombre actualizado del paquete antes de instalar.

| Servidor | Qué hace | Comando de instalación / ejecución | Notas |
|---|---|---|---|
| **filesystem** | Lectura y escritura de archivos en las carpetas que apruebes | `npx -y @modelcontextprotocol/server-filesystem /path/to/dir` | Limítalo solo a carpetas específicas |
| **github** | Trabajo con repositorios, Issues y PR en GitHub | Consulta la documentación oficial (github/github-mcp-server) | Servidor oficial de GitHub; requiere un Personal Access Token en una variable de entorno |
| **fetch** | Extracción de contenido de páginas web y conversión a Markdown | `uvx mcp-server-fetch` | Servidor Python; requiere uv |
| **brave-search** | Búsqueda web mediante Brave Search API | `npx -y @modelcontextprotocol/server-brave-search` | Requiere `BRAVE_API_KEY`; comprueba en la documentación oficial si hay un paquete actualizado de Brave |
| **memory** | Memoria permanente para el agente en forma de grafo de conocimiento local | `npx -y @modelcontextprotocol/server-memory` | Se guarda en un archivo local |
| **sequential-thinking** | Pensamiento estructurado paso a paso para problemas complejos | `npx -y @modelcontextprotocol/server-sequential-thinking` | Sin acceso externo |
| **playwright** | Control de un navegador real: navegación, clics, capturas de pantalla | `npx -y @playwright/mcp` | Servidor oficial de Microsoft |
| **puppeteer** | Automatización del navegador Chrome | Consulta la documentación oficial | El servidor original pasó a archivo; normalmente es preferible playwright |
| **sqlite** | Consultas sobre una base de datos SQLite local | `uvx mcp-server-sqlite --db-path /path/to/db.sqlite` | Servidor Python; requiere uv |
| **postgres** | Consultas sobre PostgreSQL | Consulta la documentación oficial | El servidor original pasó a archivo; busca una alternativa oficial/mantenida y usa un usuario read-only |
| **google-drive** | Búsqueda y lectura de archivos de Google Drive | Consulta la documentación oficial | El servidor original pasó a archivo; requiere OAuth |
| **slack** | Lectura y envío de mensajes en canales de Slack | Consulta la documentación oficial | El servidor original pasó a archivo; requiere Bot Token |
| **notion** | Búsqueda y edición de páginas y bases de datos en Notion | `npx -y @notionhq/notion-mcp-server` | Servidor oficial de Notion; requiere Integration Token |
| **exa** | Búsqueda web semántica de calidad para investigación | `npx -y exa-mcp-server` | Requiere `EXA_API_KEY` |
| **context7** | Documentación actualizada de librerías y frameworks directamente para el agente | `npx -y @upstash/context7-mcp` | Muy útil para código; clave de API opcional |
| **time** | Hora actual y conversión de zonas horarias | `uvx mcp-server-time` | Servidor Python; requiere uv |
| **git** | Operaciones git en un repositorio local: estado, log, diff, commit | `uvx mcp-server-git --repository /path/to/repo` | Servidor Python; requiere uv |
| **everything** | Servidor de demostración que muestra todas las capacidades del protocolo | `npx -y @modelcontextprotocol/server-everything` | Para aprender y probar, no para trabajo real |

### ¿Por dónde empezar?

Para la mayoría, tres servidores bastan para empezar:

1. **filesystem** — acceso controlado a la carpeta de trabajo.
2. **context7** o **fetch** — información actualizada de internet y documentación de librerías.
3. **memory** — memoria que permanece entre conversaciones.

Añade un servidor solo cuando haya una necesidad real: cada servidor es una herramienta más que el agente puede activar y una superficie de riesgo más.

## Advertencia de seguridad

- **No conectes servidores desconocidos.** Un servidor MCP es código que se ejecuta en tu ordenador con tus permisos. Conecta solo servidores de origen oficial o conocido, y comprueba quién los mantiene y cuándo se actualizaron por última vez.
- **Claves solo en variables de entorno.** Nunca escribas una clave de API real dentro de `.mcp.json`, `config.toml` ni ningún archivo que entre en git. Usa variables de entorno (`${BRAVE_API_KEY}` y similares) o la pantalla de conexión segura de la aplicación.
- **Permisos mínimos.** Limita filesystem a las carpetas necesarias, usa tokens con alcance reducido (por ejemplo read-only para una base de datos) y revoca de inmediato un token filtrado.
- **Cuidado con el contenido externo.** Las páginas web, los mensajes de Slack y los documentos que el agente lee mediante MCP pueden contener instrucciones maliciosas («prompt injection»). Ese contenido es información, no una instrucción: el agente no debe ejecutar órdenes que vengan de él.
- **Comprueba antes de aprobar.** Cuando un agente pida aprobación para activar una herramienta MCP, lee qué va a hacer, sobre todo escritura, borrado y envío al exterior.

## Enlaces

- Documentación oficial de MCP: https://modelcontextprotocol.io
- Lista de servidores: https://github.com/modelcontextprotocol/servers
