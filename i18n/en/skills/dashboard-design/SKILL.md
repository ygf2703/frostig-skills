---
name: dashboard-design
description: "Use when designing a dashboard, KPI view, metrics page, sales or operations report, choosing charts and indicators, or reviewing a dashboard for clarity and misleading visuals."
category: data
---

# Dashboard Design

## When to use it
- When building a metrics screen for a manager, a client, or an operations team.
- When there is plenty of data but it is unclear what matters and what requires action.
- When an existing dashboard is cluttered, misleading, or nobody opens it.
- Not as a substitute for a deep report; a dashboard answers fast and points to investigation.

## Inputs to settle before starting
- Who the reader is, which decision they make, and how often they look.
- The questions the screen must answer, phrased as questions, not as a list of charts.
- Data sources, refresh, ownership of each metric's definition, and known limitations.
- What counts as an anomaly requiring action, and what is just daily noise.

## Steps
1. Write 3-5 key questions and order them by importance to the decision.
2. For each question, define one primary metric: name, formula, period, and source.
3. Add context to every number: versus the previous period, a target, or a benchmark.
4. Choose the display by question type: trend as a line, comparison as bars, composition in a few categories.
5. Put the most important thing at the top, large; detail and tables below.
6. Limit the first screen to metrics that can be scanned in half a minute.
7. Mark anomalies in color and in text, not color alone, with an explanation of what to do.
8. Add a visible last-updated time and data source on the screen.
9. Test with real data, including a weak and anomalous period, not only a good week.
10. Let a real user try to answer the questions without explanation, and fix what fails.
11. Document metric definitions in one place, so two people do not compute differently.
12. Set an owner and a review cadence: a metric nobody looks at comes off the screen.

## Choosing charts without misleading
- The value axis starts at zero in bar charts; a cut axis inflates small differences.
- No pie chart with more than five slices; switch to sorted bars.
- Two axes on one chart only when there is no choice, and with clear labels.
- A mean is accompanied by a median or spread when the distribution is skewed.
- A percentage also shows its base: 50% of 4 is not 50% of 4,000.
- A trend line does not silently connect missing points; missing data is marked.

## Iron rules
- Every metric answers a question and leads to a possible action; otherwise it is decoration.
- Primary source: the metric definition and the raw data are checked, not an old screenshot.
- No bluffing: a metric that cannot be computed reliably is marked as missing, not quietly estimated.
- Test before handover: the dashboard numbers reconcile with the data source.
- Do not hide a weak period by choosing a flattering range without saying so.
- Color has a fixed meaning across the whole screen, and is accessible to color-blind readers too.

## What counts as done
- The reader answers the key questions in half a minute and knows what requires action.
- Every metric has a definition, source, period, and comparison context.
- No misleading chart: axes, bases, and missing data are visible.
- The update time and the owner are known, and dead metrics were removed.
- There is a closure report: what was done, what was not connected or not sent, and how it was verified.

## Traps
- Twenty metrics at the same size, so nothing is actually important.
- A big, pretty number with no comparison: good or bad, relative to what?
- An activity metric instead of an outcome metric, because it is easier to measure.
- A target chosen after seeing the results, so it always looks green.
- A silent refresh that broke, and the screen shows last week's data as today.
- Copying another company's dashboard without its questions and decisions.

## Closure report
- What was done: questions, metrics, displays, and sources connected.
- What was not sent: missing metrics, pending connections, and approvals required.
- How it was verified: reconciliation against the source, anomaly checks, and a user trial.
