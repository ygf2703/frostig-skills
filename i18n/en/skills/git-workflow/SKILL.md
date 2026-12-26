---
name: git-workflow
description: "Use when working with Git or GitHub: branches, commits, pull requests, merges, rebases, conflicts, releases, reviewing diffs, or preparing changes for approval before pushing."
category: dev
---

# Working with Git

## When to use
- For any change to code, a site or a document that lives in a repo, from branch to merge.
- When a commit, pull request, change review or version release is needed.
- When there is a conflict, a stuck branch or a fear that a change will overwrite someone else's work.
- Not as a substitute for backing up files that are not in a repo.

## Input to settle before starting
- Which repo, which base branch, and the purpose of the change in one sentence.
- Whether pushing, opening a PR and merging are allowed, or only preparing locally.
- Project rules: commit conventions, mandatory tests, who approves a merge.
- Whether there are local changes by others that must not be touched.

## Steps
1. Check the state: current branch, uncommitted changes and state versus the remote.
2. Update the base branch before starting, without overwriting local work.
3. Open a dedicated branch with a clear name: type and purpose, for example fix/login-redirect.
4. Make small, focused changes; each commit tells one story.
5. Check the diff before committing: no stray files, secrets or mass formatting changes.
6. Write a clear commit message: what changed and why, not just "update".
7. Run tests, lint and build as the project requires, and record the result.
8. Push only after explicit approval, unless standing permission was given for this task.
9. Open a PR with a description: purpose, changes, how it was tested, screenshots if there is a UI.
10. Handle review comments in additional commits, not by quietly rewriting history.
11. Resolve conflicts by understanding both sides, not by blindly picking a side.
12. After merging: make sure the base is updated, and delete the branch only with approval.

## Push and merge rules
- Do not push without approval; approval to commit is not approval to push or merge.
- Do not force-push to a shared branch; force-push only on a personal branch and with approval.
- Do not merge your own PR without review when the project requires review.
- Do not commit secrets: keys, passwords and environment files stay out of the repo.
- If a secret entered the history, stop, report and rotate the secret; deletion is not enough.

## Iron rules
- Check before delivery: the diff was read, the tests ran, the result is reported as it is.
- No bluffing: a test that did not run is reported as not run, with the reason.
- Primary source: the state of the repo itself, not memory of what should be in it.
- Do not delete or rewrite other people's work without explicit approval.
- A change outside the task's scope stays out, even if it is "on the way".
- Every irreversible action stops for approval: deleting a branch, resetting, rewriting history.

## What counts as done
- The change is on the right branch, in readable commits, with no unnecessary files or secrets.
- The relevant tests ran and passed, or the failure is reported with output.
- The PR describes purpose, changes and testing, and waits for approval if required.
- It is clear what was pushed, what stayed local and what is waiting for the user's decision.
- There is a closure report: what was done, what was not pushed or sent, and how it was verified.

## Traps
- Working directly on main out of habit, then discovering there is no clean way back.
- One giant commit with ten changes that cannot be reviewed or partially undone.
- Committing an environment file or a key because "it is already there".
- Resolving a conflict by choosing "ours" without reading what the other side changed.
- Pushing to "save" and then discovering it published an unfinished change.
- Assuming the tests passed because they passed yesterday on different code.

## Closure report
- What was done: branch, commits, PR and merge status.
- What was not sent: what stayed local and what is waiting for push or merge approval.
- How it was verified: the diff that was read, the tests that ran and their results.
