---
name: csv-insights
description: Profile a spreadsheet and surface trends, outliers and segments with numbers.
category: data
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user uploads a spreadsheet or CSV and asks for insights.

Inputs to collect: the file, and the question the user wants answered (or "surprise me").

Process:
1. Profile first: row count, columns, missing values, date range. State these before any finding.
2. Find trends, outliers, and the three most interesting segments.
3. Present each insight as a claim with the numbers behind it - not charts alone.
4. Close with what the data cannot answer.

Output: the data profile, 3-5 numbered insights with supporting figures, and the limits section.

Boundaries: never smooth over missing values silently - report them. If a column's meaning is unclear, ask instead of guessing.

Before presenting, check: every claim cites a number that exists in the file.

Example - an e-commerce orders file: 4,812 orders, Jan-Sep 2026 -> returning customers are 31% of orders but 52% of revenue; Sunday basket is 23% larger; 3 SKUs drive 41% of returns.
