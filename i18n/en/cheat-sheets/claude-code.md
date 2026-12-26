# Cheat Sheet: Claude Code

A coding agent in the terminal: reads the repo, edits files, runs commands, and carries out tasks end to end from a natural-language instruction.

## Getting started

| Command | What it does |
|---|---|
| `claude` | Open an interactive session in the project folder |
| `claude "task"` | Run one task and exit |
| `claude -c` | Continue the last session |
| `claude -r` | Choose an earlier session to continue |
| `claude --help` | All the options |
| `/init` | Create a `CLAUDE.md` file with project context |
| `/help` | List of commands inside the session |

## Commands inside the session

| Command | Use |
|---|---|
| `/clear` | Clear the context and start clean |
| `/compact` | Compact the context when approaching the limit |
| `/model` | Switch model |
| `/cost` | Session cost/usage |
| `/review` | Code review of changes |
| `Esc` | Stop an action midway |
| `Esc Esc` | Go back to a previous message / rewind the conversation |
| `Shift+Tab` | Switch between approval modes (normal / auto-edit / plan) |
| `!command` | Run a shell command directly |
| `@file` | Attach a file to the context |

## The CLAUDE.md file — the project's memory

Put it at the repo root. Every session reads it automatically. What to write:

```markdown
# The project
[One sentence: what it is, what stack]
## Commands
- Build: `npm run build` | Tests: `npm test` | Run: `npm run dev`
## Rules
- [Code conventions, naming, what not to touch]
- Hebrew in the interface, English in code and comments
```

## Working well with the agent

- **One clear task per session.** "Fix the login bug" beats "improve the app".
- **Plan before executing** on large tasks: ask for a plan, approve it, then "execute".
- Give a completion criterion: "the tests pass + a screenshot of the screen".
- Ask for self-checking: "run the tests and show me the output".
- Big change? A separate git branch, so you can roll back.
- Long, confused session? `/clear` and start clean with a short summary.
- Do not approve commands blindly — read what the agent is about to run, especially deletions and pushes.

## Useful prompts

```
Explain how [module] works — key files and data flow, without changing code.
Find why [test] fails. Explanation first; fix after my approval.
Add [feature] following the existing pattern in [example file]. Write a test too.
Review the latest diff: bugs, security, edge cases. No compliments.
```
