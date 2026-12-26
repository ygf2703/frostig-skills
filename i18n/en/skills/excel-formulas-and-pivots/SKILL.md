---
name: excel-formulas-and-pivots
description: "Use when the user needs Excel or Google Sheets formulas, pivot tables, lookups, conditional sums, Hebrew or English function names, fixing formula errors, or summarizing spreadsheet data."
category: data
---

# Excel Formulas and Pivot Tables

## When to use
- When a formula is needed: lookup, conditional sum, counting, dates or text cleanup.
- When a summary by category, month or salesperson is needed — a pivot table.
- When a formula returns an error, or a result that looks right but is not.
- When the user works in Hebrew and needs the correct function name, direction and separator.

## Input to settle before starting
- The data structure: headers, ranges, value types and where the result should be.
- What exactly is being calculated, in words, before writing a formula.
- Version and language: Excel or Sheets, Hebrew or English, comma or semicolon separator.
- Whether the data will grow; a formula for a fixed range breaks on the next row.

## Steps
1. Check the data itself: duplicate headers, spaces, numbers stored as text and wrong dates.
2. Phrase the calculation in words and compute one example manually as a check anchor.
3. Choose a tool: a formula for a row calculation, a pivot table for a summary, XLOOKUP or INDEX/MATCH for a lookup.
4. Write a formula with clear ranges, and prefer a structured table over a hard-coded range.
5. Lock references with $ only where dragging is needed, and check dragging across a row and a column.
6. Handle expected errors: IFERROR with meaning, not to hide a problem.
7. For a pivot table: rows, columns, values and filters, and check the summary type — sum or count.
8. Make sure the pivot's grand total matches a direct sum over the raw data.
9. Check edge cases: empty, duplicate, negative, a boundary date and a new category.
10. Format numbers: currency, percent and date, without changing the value itself.
11. Refresh the pivot after a data change and make sure the range includes new rows.
12. Explain the formula in simple words so the user can maintain it.

## Hebrew, English and directionality
- Function names in Hebrew Excel may appear in Hebrew, but the file stores them in English.
- The argument separator depends on regional settings: comma or semicolon; check before copying.
- A right-to-left sheet changes the look, not the logic; check arrows and references by cell address.
- Hebrew text with numbers and symbols may flip in display; check the value, not just the look.
- Hebrew sheet names with a space require quotes in a reference.

## Iron rules
- Check before handover: one result calculated manually and compared with the formula.
- No bullshitting: a formula not tested on the real data is reported as a draft.
- Primary source: the raw data; a summary that does not reconcile with it is wrong.
- Do not overwrite source data with a formula; calculate in a separate column or sheet.
- An error hidden with IFERROR without justification is a future fault.
- Leave a short note on what the formula does and what its assumptions are.

## What counts as done
- The formula or pivot returns a result that was compared with a manual calculation or a control sum.
- Edge cases were checked: empty, duplicate, a new row and a new category.
- The user understands what each part does and how to refresh or extend it.
- The source data was not overwritten, and the file keeps a clean structure.
- There is a closing report: what was done, what was not checked or not sent, and how it was verified.

## Traps
- A VLOOKUP searching in the wrong column or without FALSE for an exact match.
- A sum that includes a header row or a subtotal and counts twice.
- Numbers stored as text that do not sum, with no visible error.
- A pivot table that was not refreshed and presents yesterday with full confidence.
- A percentage calculated on the wrong base, or an average of averages.
- Dragging a formula without locking a reference, quietly shifting a range.

## Closing report
- What was done: formulas and pivots that were built, and where they are in the file.
- What was not sent: what is waiting for data or approval before replacing an existing file.
- How it was verified: manual calculation, control sum and edge cases checked.
