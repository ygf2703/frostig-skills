# Cheat Sheet: Codex

OpenAI's coding agent: works in the terminal (CLI), in the cloud, or inside an editor. Takes a task in natural language, reads the repo, edits files and runs tests in an isolated environment.

## Getting started (CLI)

| Command | What it does |
|---|---|
| `codex` | Interactive session in the project folder |
| `codex "task"` | A task with a ready-made prompt |
| `codex exec "task"` | Non-interactive run (for scripts/CI) |
| `codex resume` | Resume a previous session |
| `codex --help` | All the options |

## Approval and permission modes

| Mode | Meaning | When |
|---|---|---|
| Read-only | The agent only reads and suggests | Exploration, review |
| Approve every action | Asks before editing/running a command | Regular work, sensitive code |
| Automatic in folder | Edits and runs inside the project without asking | Routine tasks, a separate branch |
| Full access | No sandbox limits | Only in an isolated environment, knowingly |

Rule of thumb: start with approve-every-action, move to automatic only when you trust the task and the branch is isolated.

## The AGENTS.md file — instructions for the agent

In the repo root (subfolders work too). What to write:

```markdown
# Instructions for the agent
## The project
[What it is, stack, folder structure]
## Commands
- Tests: `npm test` | Lint: `npm run lint` | Build: `npm run build`
## Rules
- Small, focused changes; do not rewrite whole files without need
- Run tests after every change and report the output
- Do not touch: [secret files, migrations, ...]
```

## Working the right way

- **Task = deliverable + criterion.** "Add a CSV export button to the reports screen; the tests pass."
- Break a big task down: several small tasks beat one giant one.
- Work on a separate branch; review the diff before merging, like a human developer's code.
- Give the agent the full error message, not a description of it.
- Ask for a summary at the end: what changed, which files, what was tested, what remains open.
- In the cloud: you can run several tasks in parallel on different repos/branches and review PRs.

## Claude Code vs. Codex — quick choice

| | Claude Code | Codex |
|---|---|---|
| Instructions file | `CLAUDE.md` | `AGENTS.md` |
| Environment | Local terminal | Terminal + cloud + editor |
| Typical strength | Long conversation, guided editing | Independent tasks, parallelism |
| Tip | Good for thinking together | Good for "take a task and come back with a PR" |

You can keep both instruction files in the repo — same content, two names.
