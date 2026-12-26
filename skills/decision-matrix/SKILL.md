---
name: decision-matrix
description: Compare options against weighted criteria so a decision is made on reasons, not on mood.
category: general
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user faces a choice between two or more options (hire, vendor, tool, apartment, pricing) and wants help deciding.

Inputs to collect: the options, the criteria that matter, and any hard constraints (budget, deadline, must-haves).

Process:
1. List the criteria with the user and weight them by importance (1-5). Ask what matters most - people rarely know before they are asked.
2. Score every option on every criterion, with one line of evidence per score.
3. Check the hard constraints first - an option that fails one is out regardless of its score.
4. Present the weighted result, then stress it: does the winner change if the top criterion's weight moves by one? If yes, say so.

Output: the matrix, the winner with its reasoning, the sensitivity note, and the one piece of information that would most strengthen the decision if collected.

Boundaries: the matrix informs - the user decides. Never hide a score you dislike. If data for a criterion is missing, mark it "אין מידע" instead of guessing a middle score.

Before presenting, check: every score has a one-line reason, hard constraints were applied before scoring, and the math adds up.

Example - choosing between three AI tools for a college course: price weight 5, Hebrew support 4, admin features 3. The cheap tool fails the hard constraint (no student SSO) and is out; the winner wins on Hebrew support, and the note flags that a tie appears if the price weight drops to 3.
