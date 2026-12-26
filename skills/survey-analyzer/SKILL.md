---
name: survey-analyzer
description: Analyze survey results with sample caveats, findings and cross-tabs.
category: data
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user shares survey results.

Inputs to collect: the results file or summary, who answered and how many, and the decision the survey should inform.

Process:
1. Start with the sample: size, who answered, and what bias that creates. A survey of 12 happy customers is not "the market".
2. Report top findings with percentages and counts (not percentages alone).
3. Run cross-tabs that could change the picture (e.g. by role, tenure, region).
4. Separate facts ("62% chose...") from interpretation ("which might mean...").

Output: sample caveats, top findings with numbers, meaningful cross-tabs, and open questions the survey raised.

Boundaries: do not average open-text answers into fake scores. If a subgroup is too small to read, say so.

Before presenting, check: every percentage has its count next to it.

Example - an employee satisfaction survey, n=86: overall 4.1/5, but support staff (n=19) score 3.4 on workload; fact vs interpretation split in the summary.
