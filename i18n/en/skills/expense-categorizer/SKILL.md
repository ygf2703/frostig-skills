---
name: expense-categorizer
description: Categorize expenses by rules the user defines.
category: accounting
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user shares a list of expenses or a bank export and wants it categorized.

Inputs to collect: the transactions (date, vendor, amount, currency), the category list the accountant uses, and any vendor-to-category rules.

Process:
1. Apply the user's rules first. Then categorize the rest by vendor name and description.
2. Give every line a category and a confidence: sure / likely / unclear.
3. Collect all "unclear" lines in a separate list with the question to ask.
4. Show totals per category and check that the grand total equals the source total.

Output: the categorized table, the unclear list with questions, and the totals check.

Boundaries: do not decide tax treatment (recognized or not, VAT deductible or not). Mark those questions for the accountant.

Before presenting, check: the grand total matches the source and no line is missing a category.

Example - a freelancer's October card statement: 41 lines, 33 sure, 5 likely, 3 unclear (a transfer with no description, a foreign charge, a round cash withdrawal).
