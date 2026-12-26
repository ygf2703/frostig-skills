# Cheat Sheet: Prompt Engineering

## The base formula: role + task + context + format + constraints

```
You are [role: language editor / data analyst / lecturer on...].
The task: [one clear verb + deliverable].
Context: [who it is for, what the background is, what we already tried].
Format: [table / numbered list / up to 200 words / JSON].
Constraints: [without... / must include... / tone...].
```

## Techniques that work

| Technique | How | When |
|---|---|---|
| One example (few-shot) | "Here is a good example: ... now do the same for..." | Style, fixed format |
| Step-by-step thinking | "Think step by step, then give a final answer" | Calculation, logic, a decision |
| Breaking into tasks | "First a list of steps, my approval, then execution" | A large task |
| Self-critique | "Now critique your answer and fix 3 weaknesses" | A first draft |
| Clarifying questions | "Before you start, ask me up to 3 questions you are missing" | A vague request |
| Alternatives | "Give 3 versions: short, detailed, bold" | Headlines, ideas |
| Reverse role | "You are the skeptical client. What will bother you about this proposal?" | Testing a proposal/text |

## Rules of thumb

- **Specific beats polite.** "Write a post" is weak; "a LinkedIn post, 120 words, for HR managers, with one number" is strong.
- Give the raw material, not a description of it. Paste the text, the table, the full error message.
- Define what **not** to do: "no buzzwords, no emoji, no preamble".
- Ask for an exact format when you need to copy it onward: a table, JSON, a checklist.
- Answer too long? "Cut it in half, keep all the numbers".
- Answer too generic? Context is missing. Add: audience, goal, example.
- Hebrew: explicitly ask for "in Hebrew, masculine/feminine form, direct tone" — otherwise you get translationese.
- A recurring task? Save the prompt that worked as a template with `[variables]`.

## Quick templates

**Summary:** `Summarize the following text into 5 points, one sentence each, with numbers and dates. At the end: decisions and tasks, if any.`

**Rewrite:** `Rewrite the following text: 30% shorter, tone [direct/warm/professional], keep all the facts. Give one version only.`

**Data analysis:** `Here is a table: [paste]. Find 3 insights, one anomaly, and one recommendation. Present in a table.`

**Learning:** `Explain [topic] to [level] with one real-life example, then ask me one check question.`

**Decision:** `Compare [A] and [B] by [criteria]. A table + a reasoned recommendation in one sentence.`

## Common mistakes

| Mistake | Fix |
|---|---|
| "Write something good about X" | Goal + audience + length + tone |
| Everything in one giant request | Break into steps with approval in between |
| No example of the style | One example is worth ten descriptions |
| Treating the first draft as final | At least one round of critique and improvement |
| Secrets in the prompt | Do not paste passwords, keys, or identifying client details |
