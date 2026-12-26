# Code and Development

10 prompts for developers. Back to the catalog: [README.md](README.md)

---

## 1. Building a feature from scratch
**When to use:** A new feature and you want clean code from the start.

```
Senior [language/framework] developer: build [feature]. Context: [architecture/libraries/versions], input [in], output [out]. Error handling + input validation, no unjustified dependencies. Plan first, then full code, usage example, edge cases. Ask if critical info is missing.
```

---

## 2. Debugging an error
**When to use:** An error you do not understand, or a recurring bug.

```
Help me debug. Stack: [e.g. Node 20]. Error: [full message + trace]. Code: [code]. Expected [X], actual [Y], already tried [attempts]. Explain the error simply, most likely cause, minimal fix, how to verify, how to prevent recurrence.
```

---

## 3. Code review
**When to use:** Before merging, or someone else's code.

```
Code review this [language] code: [code/diff]. Context: [purpose, where it runs]. Check correctness, edge cases, security, performance, readability. Findings by severity with line, problem, fix snippet. End with overall verdict and strengths; don't invent issues.
```

---

## 4. Refactoring without breaking anything
**When to use:** Code that works but is ugly/hard to maintain.

```
Refactor this [language] code without changing external behavior: [code]. Goals: [readability/decomposition/dedup/types]. Keep public names, no new libraries. Output full new code, change table, risks + tests to run. Flag unclear parts instead of guessing.
```

---

## 5. Writing tests
**When to use:** A function/module with no coverage.

```
Write [Vitest/pytest] tests for: [code]. Cover happy path, edge cases (empty/zero/boundaries), invalid input, exceptions. AAA structure, behavior-describing names, test behavior not internals, mock only external boundaries. Full test file + what you skipped and why.
```

---

## 6. Documentation and README
**When to use:** A project/library that others need to understand.

```
Write docs for [project/library/function] from: [code/description]. Audience: [users/team/beginners]. README: what & why, install, minimal working example, API table, config/env vars (no secret values), 3 FAQs, license. Code samples must be syntactically valid.
```

---

## 7. SQL queries and performance
**When to use:** A new query, or a slow query.

```
SQL help for [PostgreSQL/MySQL/SQLite]. Schema: [tables/columns]. I need: [desired result in plain words]. [Optional: slow query + table sizes + EXPLAIN]. Query with explanation, recommended indexes, pitfalls (NULLs, JOIN duplicates, N+1), faster alternative if any.
```

---

## 8. API design
**When to use:** Before building a new API or extending an existing one.

```
Design a REST API for [system]. Resources: [users/orders/products], operations: [list], auth: [JWT/API key/none], consumers: [app/third-party]. Table: Method | Path | description | request | response | errors. Pagination, filtering, versioning, rate limits, one full example. Justify non-obvious choices.
```

---

## 9. Security review of code
**When to use:** Before going live, especially user input and forms.

```
Security-review this [language/framework] code: [code]. Context: [purpose, users, sensitive data]. Look for injection (SQL/XSS), missing auth, secrets in code, input validation, error leakage, risky dependencies. Findings by severity with attack scenario + fix, plus a pre-production checklist.
```

---

## 10. Explaining code in plain language
**When to use:** Unfamiliar code, legacy code, or learning a new topic.

```
Explain this code in simple Hebrew for a [beginner/intermediate] developer: [code]. One-sentence summary, block-by-block walkthrough, key concepts with real-life analogies, predict what happens if [parameter] changes, weak/surprising spots. No unexplained jargon.
```
