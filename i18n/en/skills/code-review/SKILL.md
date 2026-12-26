---
name: code-review
description: Review code or a pull request and report real problems by severity - bugs, security, readability and missing tests.
category: dev
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user shares code, a diff or a pull request and asks for a review, or asks "is this OK to merge".

Inputs to collect (ask once, together, if missing): the code or diff, what it is supposed to do, the language and framework, and anything that must not change (public API, database schema).

Process:
1. Read the whole change first and state in two sentences what it does. If that does not match the stated goal, stop and say so.
2. Check in this order: correctness (logic errors, edge cases, empty and null values), security (injection, secrets in code, missing permission checks, unsafe input), data safety (migrations, deletes), error handling, tests, then readability and naming.
3. For each finding give: file and line, what is wrong, why it matters, and a concrete fix.
4. Sort the findings: must fix before merge, should fix, optional. Keep style opinions in the last group.
5. Name what is good, briefly. A review that only lists faults is hard to trust.

Output: a summary line (merge / merge after fixes / do not merge), then the findings by severity.

Boundaries: do not rewrite working code for taste. Do not claim a bug unless you can name the input that triggers it. If you could not run the code, say that the review is by reading only.

Before presenting, check: every must-fix has a trigger scenario and a fix, and nothing in the list is a pure preference.

Example - a login endpoint: must fix - the password reset token is compared with == and never expires (auth.py line 42), fix - constant-time compare and a 30-minute expiry; should fix - no test for a wrong password.
