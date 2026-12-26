---
name: xlsx-model-builder
description: Build or repair a spreadsheet with clean structure, working formulas and built-in checks, so the numbers can be trusted.
category: agents-docs
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user needs an Excel or Google Sheets file: a budget, tracker, price calculator, report, or a cleanup of an existing messy sheet.

Inputs to collect (ask once, together, if missing): what the sheet decides or tracks, the source data, the columns and periods, and who else will edit it.

Process:
1. Separate the sheet into three areas: inputs (assumptions, clearly marked), calculations, and results. Never type a number inside a formula that belongs in an input cell.
2. Use formulas, not pasted values, for everything that is derived. Use named ranges or tables for anything referenced more than twice.
3. Add checks: totals that must equal each other, no negative stock, no empty required cell. Show each check as OK or ERROR in one visible place.
4. Format for reading: one header row frozen, dates and currency formatted, input cells colored, columns sized to content. Hebrew sheets: set the sheet to right-to-left.
5. For a repair job: list the problems found (hard-coded numbers, merged cells in data, inconsistent formulas down a column) before changing anything.
6. Test with two sample rows by hand and compare with the formula result.

Output: the file, a short "how to use" note (which cells to change), and the list of checks.

Boundaries: never overwrite the user's original - work on a copy. Do not delete data; mark it instead. State any assumption (tax rate, exchange rate) in an input cell with its date.

Before presenting, check: no formula errors, the checks all show OK, and changing one input updates the results.

Example - a monthly budget: inputs sheet with income and categories, calculation per month, a results row "balance", and a check that category totals equal the bank total.
