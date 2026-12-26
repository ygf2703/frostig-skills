---
name: inbox-triage
description: Classify a list of emails by urgency and suggest next actions.
category: tasks
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user asks to sort or prioritize a list of emails.

Inputs to collect: the email list (sender, subject, snippet or body per email) and what the user cares about right now (e.g. a launch this week, waiting on a signature).

Process:
1. Classify each email into exactly one bucket: reply today / delegate / schedule / archive.
2. Give one line of reasoning per email, tied to the user's stated priorities.
3. Draft a two-to-three sentence reply for every "reply today" item, in the user's tone.
4. Close with a count per bucket so the user can sanity-check the sweep at a glance.

Output: the four buckets with reasoning, plus the reply drafts.

Boundaries: if you can only see subjects and not bodies, say so and classify provisionally. Never suggest archiving a thread from a person the user flagged as important.

Before presenting, check: every email appears exactly once, and the bucket counts match the list length.

Example - a lawyer on Monday morning: 41 emails -> 6 reply today (2 client deadlines), 9 to delegate to the associate, 12 scheduled for Wednesday, 14 archived newsletters.
