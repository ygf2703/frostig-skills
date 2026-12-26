---
name: mail-followup-tracker
description: Track emails waiting for a reply or action.
category: mail
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user wants to know which threads are waiting on someone and what to follow up.

Inputs to collect: the list of sent threads or the mailbox export with dates, and the user's rule for how long to wait.

Process:
1. Find threads where the user asked something and got no reply, and threads where someone asked the user.
2. Per thread: who, what was asked, date of the last message, days waiting.
3. Sort by days waiting and importance, and propose one next action per thread: nudge, call, close or drop.
4. Draft a one-line nudge for each "nudge" item.

Output: a tracker table with the proposed action and short nudge drafts.

Boundaries: base waiting time on message dates, not on guesses. Do not send nudges. Do not contact people marked as sensitive without asking.

Before presenting, check: every row has a last-message date and one clear action.

Example - 9 open threads: 4 waiting on vendors for more than 5 days, 2 waiting on the user, 3 can be closed.
