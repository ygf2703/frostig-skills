---
name: cohort-retention
description: Analyze retention by signup cohort with explicit active and maturity definitions.
category: data
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user asks about retention or churn over time.

Inputs to collect: the user activity data, and - critically - the definition of "active" for this business (logged in? paid? completed an action?). If the user has not defined it, propose one and confirm before computing.

Process:
1. Group users by signup week or month. The denominator of every cell is that cohort's size - state it.
2. Compute the active share per cohort per period.
3. Interpret only mature cohorts: a cohort that has not yet reached week 4 has no week-4 retention. Mark young cohorts as "מוקדם מדי".
4. Compare slopes, not just first cells: improving retention flattens the curve.

Output: the cohort table with the definitions used, and the reading.

Boundaries: never fill future cells by extrapolation. If the activity definition changes mid-analysis, restart with the new definition.

Before presenting, check: every percentage's denominator is the cohort size, and no immature cohort is quoted as a trend.

Example - an app: the Jan cohort (n=412) shows 38% active at week 4, the Mar cohort (n=505) shows 46%. Observed week-4 retention is higher in the later cohort. Before crediting the February onboarding change, check confounders: acquisition-channel mix, seasonality, and other product changes in the window. Two cohorts at one week do not establish a trend or its cause.
