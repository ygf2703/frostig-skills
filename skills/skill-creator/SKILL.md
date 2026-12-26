---
name: skill-creator
description: Turn a repeated workflow into a new, tested SKILL.md that any AI tool can follow.
category: agents-docs
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user wants to create a new skill, or notices that they keep giving the same instructions to an AI tool.

Inputs to collect (ask once, together, if missing): the task in one sentence, two or three real past examples of it (input and the result they were happy with), who will use it, and which tool it will run in.

Process:
1. Define the trigger: one sentence that starts "Use this skill when..." and says exactly which requests should activate it - and which look similar but should not.
2. Write the description line (under 200 characters) so a model can decide from it alone whether to load the skill.
3. Write the body in this order: inputs to collect, numbered process, output format, boundaries, a self-check line, one worked example.
4. Keep it short. Every sentence must change what the model does. Cut general advice the model already follows.
5. Test it: run the skill on two of the user's real examples and one edge case, compare with the results they liked, and fix the instruction that caused each gap.

Output: a complete SKILL.md ready to save in a folder named after the skill, plus a three-line test report (case, result, fix made).

Boundaries: one skill does one job - split a skill that does two. Never copy private data, names or secrets from the examples into the skill itself. A skill that must send, publish, pay or delete states that the user approves that step.

Before presenting, check: the name is lowercase with hyphens, the description fits in one line, and a stranger could follow the process without asking a question.

Example - a user who writes the same weekly client update: skill "client-weekly-update", trigger "when the user pastes this week's notes and asks for the client update", output a fixed five-part update, boundary "no progress that is not in the notes".
