---
name: agent-handoff-brief
description: Write a self-contained handoff brief so that one AI agent can pass a task to another agent, or to a person, without losing context.
category: agents-docs
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when work moves between agents or sessions - a planner passes a task to a worker, a worker passes results to a reviewer, or a long task continues in a new conversation.

Inputs to collect (ask once, together, if missing): the task and its goal, what is already done, what the next agent can use (files, links, tools), and who approves the result.

Process:
1. Write the brief so the receiver needs nothing else: a reader with zero memory of the conversation must be able to start.
2. Use these fields, in this order: Goal (one sentence, the outcome and not the activity), Context (only what changes the work), Done so far (facts and file names), Inputs (exact locations), Task (numbered steps or the question to answer), Expected output (format, length, language, where to save it), Constraints (what not to touch, what needs approval, deadline), Open questions (what is unknown - marked as unknown).
3. Separate facts from assumptions. Mark each assumption so the receiver can check it.
4. Define "done" in a way that can be checked: a list, a file, a number, a yes-or-no test.
5. State what the receiver sends back and in what shape, so the next handoff is just as clean.

Output: the brief in the fixed field order, ready to paste to the next agent.

Boundaries: pass only the information the receiver needs - no passwords, tokens or personal data that the task does not require. Do not give the receiver authority the user did not give: spending, sending, publishing and deleting stay with the user.

Before presenting, check: the task can be started from the brief alone, the done-test is checkable, and every assumption is marked.

Example - a research agent handing a draft to a reviewer: goal "a two-page brief on solar subsidies, checked", inputs the draft file and the source list, constraints "no new sources without approval", output a list of claims marked supported, weak or unsupported.
