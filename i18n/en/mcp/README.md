# MCP — Connecting External Tools to the AI Agent

A short guide: what MCP is, how to connect MCP servers to Claude Code, Codex, and Muse, and which servers are worth knowing.

## What is MCP?

**MCP** (short for Model Context Protocol) is an open protocol that lets an AI agent connect to external tools and data sources in a uniform way — files, GitHub, a browser, databases, Slack, Notion, and more.

The idea is simple:

- An **MCP server** is a small program that exposes capabilities: "tools" the agent can invoke, and sometimes also resources and ready-made prompts.
- An **MCP client** is the agent itself (Claude Code, Codex, Muse), which connects to the server and offers its tools to the model.
- The connection is usually local: the client runs the server as a process on your computer (stdio), or connects to a remote server over HTTP.

Instead of every agent building a separate integration for every service, you write one MCP server — and every client that supports the protocol can use it. It is the "USB-C of the AI world".

> Note: an MCP server runs with your permissions and can touch the files, accounts, and keys you give it. Read the security warning at the end before connecting anything.

## How do you connect?

### Claude Code

The fast way is the `claude mcp add` command:

```bash
# Local server (stdio) — for example filesystem on the project folder
claude mcp add filesystem -- npx -y @modelcontextprotocol/server-filesystem /path/to/project

# With an environment variable (API key)
claude mcp add brave-search -e BRAVE_API_KEY=YOUR_BRAVE_API_KEY
```

Useful options:

- `--scope user` — available in all your projects (the default is local project scope).
- `--scope project` — saved in a `.mcp.json` file in the project folder, and shared with the team via git.
- `claude mcp list` — list of connected servers.
- `claude mcp remove <name>` — remove a server.

Example `.mcp.json` for a project (project scope). Note: the key is not written in the file — it is pulled from an environment variable:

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

In Codex, MCP servers are defined in the `~/.codex/config.toml` file:

```toml
[mcp_servers.filesystem]
command = "npx"
args = ["-y", "@modelcontextprotocol/server-filesystem", "/path/to/project"]

[mcp_servers.brave-search]
command = "npx"
args = ["-y", "@modelcontextprotocol/server-brave-search"]
env = { BRAVE_API_KEY = "…" }  # Better: an environment variable from the shell, not a key in the file
```

You can also use the command line: `codex mcp add <name> -- <command>`. For exact details, see the official Codex documentation.

### Muse

In Muse you do not edit JSON files by hand. Connecting an external service is done through the Connectors screen in the app: choose an existing service from the list, or add a custom connector for a remote MCP server following the on-screen instructions. Keys and passwords are given only through the secure connection screen — never in chat and never in a file.

## Recommended MCP servers

The table collects well-known, accepted servers. Some of the MCP team's original servers were archived and replaced by official servers from the service owners — in those cases it says "see official documentation", and it is worth checking the current package name there before installing.

| Server | What it does | Install / run command | Notes |
|---|---|---|---|
| **filesystem** | Read and write files in folders you approve | `npx -y @modelcontextprotocol/server-filesystem /path/to/dir` | Limit it to specific folders only |
| **github** | Work with repos, Issues, and PRs on GitHub | See official documentation (github/github-mcp-server) | GitHub's official server; requires a Personal Access Token in an environment variable |
| **fetch** | Fetch content from web pages and convert to Markdown | `uvx mcp-server-fetch` | Python server; requires uv |
| **brave-search** | Web search via the Brave Search API | `npx -y @modelcontextprotocol/server-brave-search` | Requires `BRAVE_API_KEY`; check the official documentation for a current Brave package |
| **memory** | Persistent memory for the agent as a local knowledge graph | `npx -y @modelcontextprotocol/server-memory` | Saved in a local file |
| **sequential-thinking** | Structured step-by-step thinking for complex problems | `npx -y @modelcontextprotocol/server-sequential-thinking` | No external access |
| **playwright** | Control a real browser: navigation, clicks, screenshots | `npx -y @playwright/mcp` | Microsoft's official server |
| **puppeteer** | Chrome browser automation | See official documentation | The original server was archived; playwright is usually preferable |
| **sqlite** | Queries on a local SQLite database | `uvx mcp-server-sqlite --db-path /path/to/db.sqlite` | Python server; requires uv |
| **postgres** | Queries on PostgreSQL | See official documentation | The original server was archived; look for an official/maintained alternative, and use a read-only user |
| **google-drive** | Search and read files from Google Drive | See official documentation | The original server was archived; requires OAuth |
| **slack** | Read and send messages in Slack channels | See official documentation | The original server was archived; requires a Bot Token |
| **notion** | Search and edit pages and databases in Notion | `npx -y @notionhq/notion-mcp-server` | Notion's official server; requires an Integration Token |
| **exa** | High-quality semantic web search for research | `npx -y exa-mcp-server` | Requires `EXA_API_KEY` |
| **context7** | Up-to-date library and framework documentation, straight to the agent | `npx -y @upstash/context7-mcp` | Very useful for code; API key optional |
| **time** | Current time and time-zone conversion | `uvx mcp-server-time` | Python server; requires uv |
| **git** | Git operations on a local repo: status, log, diff, commit | `uvx mcp-server-git --repository /path/to/repo` | Python server; requires uv |
| **everything** | A demo server showing all the protocol's capabilities | `npx -y @modelcontextprotocol/server-everything` | For learning and testing, not real work |

### Where to start?

For most people, three servers are enough to start:

1. **filesystem** — controlled access to the working folder.
2. **context7** or **fetch** — up-to-date information from the web and library documentation.
3. **memory** — memory that persists between conversations.

Add a server only when there is a real need — every server is another tool the agent can invoke, and another risk surface.

## Security warning

- **Do not connect unfamiliar servers.** An MCP server is code that runs on your computer with your permissions. Connect only servers from an official or known source, and check who maintains them and when they were last updated.
- **Keys only in environment variables.** Never write a real API key inside `.mcp.json`, `config.toml`, or any file that goes into git. Use environment variables (`${BRAVE_API_KEY}` and the like) or the app's secure connection screen.
- **Minimal permissions.** Limit filesystem to the folders needed, use narrowly scoped tokens (for example read-only for a database), and revoke a leaked token immediately.
- **Beware external content.** Web pages, Slack messages, and documents the agent reads through MCP can contain malicious instructions ("prompt injection"). Such content is data, not an instruction — the agent should not execute commands that come from inside it.
- **Check before approving.** When an agent asks for approval to invoke an MCP tool, read what it is about to do — especially writing, deleting, and sending outward.

## Links

- Official MCP documentation: https://modelcontextprotocol.io
- Server list: https://github.com/modelcontextprotocol/servers
