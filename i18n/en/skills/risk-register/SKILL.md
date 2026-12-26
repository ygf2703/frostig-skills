---
name: risk-register
description: Build or update a project or organization risk register — identify risks, score likelihood and impact, assign owners, mitigation and contingency plans, triggers and review dates. Use when asked about project risks, risk assessment, what could go wrong, mitigation plan, or risk review.
category: operations
---

# Risk Register

## When to use
- At the start of a project, before a launch, or when something changes materially: supplier, budget, team, schedule.
- When asked "what could go wrong?" and an orderly answer is wanted, not a list of worries.
- In a periodic review: updating scores, closing risks that materialized or passed.
- Not for managing incidents that already happened — that needs an incident report and a fix, not a register.

## Input to collect before starting
- What the project/organization is, what its goal is, and what counts as failure in the stakeholder's eyes.
- Milestones, external dependencies, budget and schedule as they are known now.
- Risks that already came up in conversations, and who knows the most about each area.
- If information is missing — mark "unknown" and ask, don't invent data to fill a table.

## Steps
1. Identify risks by category: people, technology, suppliers, budget, schedule,
   regulation/legal, security, reputation, dependence on a single person.
2. Phrase each risk as a cause–event–consequence sentence: "Because of X, Y might happen, and then Z".
   A risk phrased as one word ("delays") cannot be managed.
3. Score likelihood (1–5) and impact (1–5) separately, with a short justification for each score.
   The total score is a product, but the justification matters more than the number.
4. Set an owner for each risk: one person by name/role, not "the team".
5. Write two separate responses: prevention (reduce likelihood/impact in advance)
   and a contingency plan (what we do if it happens anyway).
6. Define a trigger: a measurable sign that heralds the risk materializing, and who checks it and when.
7. Set a next review date for each active risk, according to the project's pace of change.
8. Sort by descending score and present first the top five risks with their responses.

## Output format
Table: ID | risk | category | likelihood | impact | score | owner |
prevention | contingency plan | trigger | next review | status.
Below the table: three summary lines — the biggest risk, what needs a decision now,
and what information is missing to score with confidence.

## Iron rules
- Don't bluff scores: a score without justification or source is marked as a rough estimate.
- A risk without an owner and without a review date doesn't enter the register — it enters a question list.
- Don't mix a risk with an existing problem: what already happened is handled, not "monitored".
- Don't send the register out without the stakeholder's explicit approval of the wording and recipients.
- Before handover check: every row complete, scores consistent, no duplicates in different wording.

## What counts as done
- Every risk phrased cause–event–consequence, scored with justification, and has one owner.
- Every high-scored risk has both prevention and a contingency plan, not just one of them.
- There is a measurable trigger and a review date, and the register is sorted so the important is on top.
- Closing report: what was built/updated, what was not sent to anyone, and how it was verified (for example
  a row-completeness and sorting check) — and what remains open waiting for information or a decision.

## Traps
- A register of 60 risks nobody reads: better 10–15 real ones with responses.
- Scoring everything "medium" so as not to frighten — that cancels the sorting tool.
- Prevention that is really a wish ("hope the supplier is on time") instead of an action with a date.
- Forgetting the single-person risk: who is the only one who knows/holds access, and what happens if they disappear.
- A register written once and never opened again: without a scheduled review it's decoration.
- Exposing detailed security/legal risks to recipients who don't need to see them.

## Quick example
Risk: "Because of dependence on a single supplier for a critical part, a two-week delay might occur,
and then we'll miss the launch date." Likelihood 3, impact 5, score 15.
Owner: the project manager. Prevention: early ordering and a pre-approved backup supplier.
Contingency: a staged launch without the missing part. Trigger: a shipping confirmation not received by a set date.
Review: weekly until the shipping confirmation is received.
