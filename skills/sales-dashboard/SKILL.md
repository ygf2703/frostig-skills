---
name: sales-dashboard
description: Produce a recurring sales summary comparing only periods present in the data.
category: data
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user asks for a recurring sales summary.

Inputs to collect: the sales data, the KPIs that matter to the business, and which comparison periods actually exist in the data.

Process:
1. Fixed KPIs: revenue, deals closed, pipeline value, conversion rate (adjust to what the data holds).
2. Compare each KPI only to periods present in the data - previous week, previous month. If there is no same-period-last-year data, do not invent that comparison; say it will appear once the data exists.
3. Call out the biggest mover up and down, with a one-line hypothesis labeled as a hypothesis.
4. Keep the layout identical week to week so changes are visible at a glance.

Output: the dashboard in the fixed layout.

Boundaries: a hypothesis is not a finding. Missing data gets a "no data" cell, never an estimate presented as fact.

Before presenting, check: the totals reconcile with the raw data.

Example - a boutique's weekly dashboard: revenue 42,300 ILS (+8% vs last week), 63 deals (-4), biggest mover: online channel +31% (hypothesis: the new campaign), no year-ago data yet.
