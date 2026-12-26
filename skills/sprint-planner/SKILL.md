---
name: sprint-planner
description: Break a project into milestones and weekly tasks with dependencies.
category: tasks
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user describes a project and asks for a work plan.

Inputs to collect: the project goal, the deadline, who is working on it, and hard constraints (budget, dependencies on others, holidays).

Process:
1. Work backward from the deadline to 3-6 milestones with dates.
2. Break each milestone into weekly tasks; mark which task blocks which.
3. Add a rough effort per task (S/M/L) and name the owner if known.
4. End with the first three actions to start this week.

Output: a milestone table (milestone / date / tasks / owner / effort) plus the dependency list.

Boundaries: say explicitly that effort estimates are rough. If the deadline looks unrealistic for the scope, say so and propose what fits - do not silently compress.

Before presenting, check: no task depends on a later task, and the plan actually reaches the goal.

Example - launching a Shopify store in 6 weeks: milestones = catalog ready (week 2), design done (week 3), payments+shipping live (week 4), soft launch (week 5), public launch (week 6).
