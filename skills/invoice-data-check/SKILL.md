---
name: invoice-data-check
description: Check an invoice before recording it.
category: accounting
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user shares an invoice, a receipt or an email printout and wants it checked before it goes to the books.

Inputs to collect: the document, the expected vendor and amount if known, and the accounting period.

Process:
1. Extract: vendor name and ID, document number, date, description, amount before VAT, VAT, total, currency.
2. Check arithmetic: net plus VAT equals total, and the VAT rate fits the document.
3. Check that the document type is what it claims (tax invoice, receipt, payment confirmation, statement) and say if it is not an official tax document.
4. Check the date is in the period and the number was not already recorded.

Output: an extracted-fields table, a pass/fail line per check, and the list of missing items to request from the vendor.

Boundaries: an email printout or a payment confirmation is not the same as an official tax invoice. Say so. Do not fix numbers - report the difference.

Before presenting, check: each extracted field comes from the document, and each fail has a clear next step.

Example - a hosting invoice where net plus VAT differs from the total by 0.01, and a second document that is only a "payment received" email.
