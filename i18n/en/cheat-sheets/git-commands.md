# Cheat Sheet: Git Commands

## Day to Day

| Command | What it does |
|---|---|
| `git status` | What changed, what is waiting |
| `git add <file>` / `git add .` | Stage changes for a commit |
| `git commit -m "message"` | Save a version |
| `git pull` | Pull updates from the server |
| `git push` | Push commits to the server |
| `git log --oneline -10` | Short history |
| `git diff` | Changes not yet added |
| `git diff --staged` | Changes added and waiting |

## Branches

| Command | What it does |
|---|---|
| `git branch` | List branches |
| `git switch -c <name>` | New branch and switch to it |
| `git switch main` | Switch to the main branch |
| `git merge <branch>` | Merge a branch into the current one |
| `git branch -d <branch>` | Delete a merged branch |
| `git push -u origin <branch>` | Push a new branch to the server |

## Starting and Cloning

```bash
git clone <repo-address>        # Clone an existing repo
git init                        # New repo in the current folder
git remote add origin <address> # Connect to a server
git remote -v                   # Check connections
```

## Fixing Mistakes

| Situation | Command |
|---|---|
| Undo a change in a file (not yet added) | `git restore <file>` |
| Remove from staging (change is kept) | `git restore --staged <file>` |
| Fix the last commit message | `git commit --amend -m "new"` |
| Undo the last commit, changes are kept | `git reset --soft HEAD~1` |
| Undo a commit already pushed | `git revert <hash>` |
| Stash temporarily aside | `git stash` then `git stash pop` |
| What was in a file in a previous version | `git show <hash>:<file>` |

## Merge Conflicts

1. `git status` — which files are in conflict.
2. Open the file, search for `<<<<<<<`, choose/merge manually, delete the markers.
3. `git add <file>` then `git commit`.
4. Changed your mind midway: `git merge --abort`.

## Good Commit Messages

```
feat: add CSV export to the reports screen
fix: fix crash when loading a large image
docs: update installation instructions
refactor: split the payments module
```
Imperative/present-tense verb, first line up to 50 characters, a body only if you need to explain why.

## Rules of Thumb

- **Small, frequent commits** beat a giant one once a week. Each commit = one logical change.
- `git pull` before you start working; `git push` at the end of the day.
- A branch for every feature/fix; main always works.
- **Never** commit secrets: keys, passwords, `.env`. Add them to `.gitignore` from day one.
- `git push --force` only on your own branch, and only when you understand why. On main — never.
- Before `reset --hard`, stop and breathe: it deletes unsaved work.
- Stuck? `git status` and `git log --oneline` answer most questions.
