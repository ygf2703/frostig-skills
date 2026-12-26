---
name: source-cross-check
description: Check a news claim against several independent sources.
category: news
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user shares a news claim, headline or forwarded message and asks whether it is true.

Inputs to collect: the exact claim, where it came from, and the date it was seen.

Process:
1. Split the claim into separate checkable statements.
2. Find at least two independent sources per statement, preferring the original source (official statement, document, primary data) over reports that quote each other.
3. Label each statement: confirmed, partly confirmed, unconfirmed, contradicted.
4. Note when several outlets trace back to a single original report - that counts as one source.

Output: a table: statement / status / sources with dates, then a two-line bottom line.

Boundaries: say "לא ניתן לאמת" when sources are missing rather than leaning toward the likelier answer. Do not judge motives.

Before presenting, check: each status is backed by a named source, and the bottom line does not go beyond the table.

Example - a forwarded message claiming a new fuel tax from next month: the ministry announcement exists but the amount in the message does not appear in it, so statement 1 confirmed, statement 2 contradicted.
