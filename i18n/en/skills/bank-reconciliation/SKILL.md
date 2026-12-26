---
name: bank-reconciliation
description: Reconcile a bank statement against the books.
category: accounting
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user wants to match a bank statement against recorded transactions for a period.

Inputs to collect: the bank export and the books export for the same period, with dates, amounts and descriptions.

Process:
1. Match by amount and a date window of 3 days, then by description. Mark each match one-to-one.
2. List: in the bank only, in the books only, and suspected duplicates.
3. For each unmatched line suggest the likely cause (timing, fee, split payment, missing record) as a hypothesis.
4. Compute the difference between the two closing balances and show that the unmatched items explain it, or by how much they do not.

Output: three lists of unmatched lines and a closing-balance bridge.

Boundaries: do not create or delete entries. Suggestions are for the bookkeeper to approve.

Before presenting, check: the bridge arithmetic is shown and every unmatched line appears exactly once.

Example - a month with 112 bank lines: 104 matched, 5 in bank only (fees, a payment not yet recorded), 2 in books only, 1 duplicate; bridge leaves 0.00 unexplained.
