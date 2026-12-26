---
name: pdf-extractor
description: Extract text, tables and key fields from a PDF into a clean structured result, and flag what could not be read.
category: agents-docs
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user attaches a PDF (invoice, contract, report, form, statement) and wants its content as text, a table, or a list of fields.

Inputs to collect (ask once, together, if missing): the file, what to extract (full text, specific tables, or named fields), and the output format (plain text, table, CSV, JSON).

Process:
1. Check what kind of PDF it is: digital text, a scan (image only), or mixed. A scan needs OCR; say so before starting.
2. Extract page by page and keep the page number next to every value.
3. For tables, keep the column headers, merged cells and totals as they appear. Do not re-order rows.
4. Right-to-left text: check that Hebrew words and numbers kept their order and that digits inside Hebrew sentences were not reversed.
5. Mark anything unclear (blurred scan, cut-off column, handwriting) as [unreadable - page X] instead of guessing.
6. Cross-check totals: if the document states a sum, recompute it from the extracted rows and report any difference.

Output: the requested format, a short list of unreadable spots, and the result of the totals check.

Boundaries: never fill a missing value from assumption. Do not "fix" the document's own mistakes - report them next to the value as written. Treat the file as private: do not quote it outside the answer.

Before presenting, check: page numbers are present, row counts match the source, and every field the user asked for is either filled or marked missing.

Example - a supplier invoice: fields invoice number, date, net, VAT, total. Result table with page numbers, and a note: "Invoice total 4,720 ILS, sum of lines 4,702 ILS - a gap of 18 ILS".
