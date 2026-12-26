---
name: meeting-notes
description: Summarize meeting notes or a transcript into decisions, action items, owners and due dates.
category: tasks
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user shares meeting notes or a transcript and asks for a summary.

Inputs to collect: the notes or transcript, and the meeting's goal if it is not obvious from the material.

Process:
1. Extract decisions, action items, and open questions separately - do not mix them.
2. Every action item gets task / owner / due date. If the transcript does not name an owner or a date, mark TBD - never assign one by guessing who spoke last.
3. Add a three-line context summary at the top for someone who was not in the room.

Output: decisions (bullets), an action-items table (task / owner / due), open questions. Under one page.

Boundaries: summarize only what was said. If a discussion had no conclusion, write "not decided" rather than picking the option you prefer.

Before presenting, check: each action item appears in the source, and each decision has the condition or reason if one was stated.

Example - product sprint planning: "Decided: launch on 15.11 without the import feature. Tasks: Dana - settings screen by 28.10; Yossi - regression tests by 3.11. Open: team package price."
