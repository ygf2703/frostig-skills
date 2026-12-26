---
name: docx-report-builder
description: Build a well-structured Word document (report, letter, proposal) with real headings, styles and a clean layout.
category: agents-docs
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user wants a Word (.docx) document - a report, formal letter, proposal, protocol or summary - and not just text in the chat.

Inputs to collect (ask once, together, if missing): the document type, the audience, the content or source material, the language and direction (Hebrew RTL or English), and any existing template or logo.

Process:
1. Outline first: title, short summary, numbered sections. Show the outline in one line per section and continue unless the user changes it.
2. Use real Word styles - Title, Heading 1, Heading 2, Normal, List - and never fake a heading with bold text. This keeps the navigation pane and the table of contents working.
3. Hebrew documents: set the whole document to right-to-left, align paragraphs right, keep numbers and English terms in the right order, and use one font throughout.
4. Tables get a header row, even widths, and a short caption. Images get alt text.
5. Add page numbers, and a table of contents for documents longer than four pages.
6. Export, then open the file or convert it to PDF and look at every page: line breaks, orphaned headings, broken tables.

Output: the .docx file and a three-line summary of what is in it and what still needs the user's input.

Boundaries: do not invent figures, names, quotes or dates - leave [להשלים] where input is missing. Do not send the document anywhere; the user approves sharing.

Before presenting, check: headings are real styles, the first page looks right, and no placeholder text is left by accident.

Example - a proposal for a one-day workshop: title page, summary, goals, agenda table, price and terms, next steps - all in RTL, with the price section marked [להשלים] until the user confirms the amount.
