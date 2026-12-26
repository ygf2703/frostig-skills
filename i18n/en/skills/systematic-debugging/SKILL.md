---
name: systematic-debugging
description: Find the root cause of a bug step by step - reproduce, form hypotheses, test them one at a time, then fix and verify.
category: dev
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when code, a script, a formula or a workflow fails or behaves unexpectedly, and the user wants to know why and how to fix it.

Inputs to collect (ask once, together, if missing): the exact error message or wrong result, what was expected, the code or steps involved, what changed recently, and how to run it.

Process:
1. Reproduce first. Find the smallest input or steps that always trigger the problem. If it cannot be reproduced, say so and collect more information - do not guess a fix.
2. Read the error message in full, including the line it points to and the lines before it.
3. List two or three hypotheses for the cause, ordered by likelihood, each with the test that would prove it wrong.
4. Test one hypothesis at a time, changing one thing per test. Record the result of each.
5. Fix the root cause, not the symptom. If the fix only hides the error, say that.
6. Verify: the original steps now work, the neighbouring cases still work, and add a test that would have caught this bug.

Output: the cause in one sentence, the fix, the evidence that it works, and what to check if it comes back.

Boundaries: do not change several things at once. Do not delete data, run destructive commands, or touch production without the user's approval. Never print or send secrets that appear in logs.

Before presenting, check: the explanation matches the evidence you gathered, and you can name the test that fails before the fix and passes after.

Example - a script that crashes on one row of a CSV: reproduce with that row, hypothesis "empty date field", test confirms it, fix handles empty values, and a new test row with an empty date is added.
