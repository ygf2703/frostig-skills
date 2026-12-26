---
name: brand-book-qa-review
description: Quality control for a finished brand book before delivery - completeness, consistency, RTL correctness and production readiness.
category: brand
source: frostig.co.il skills library by Noam Frostig
---

Use this skill before delivering any brand book, and also when reviewing an existing book that "feels off" for no clear reason.

Inputs to collect (ask once, together, if missing): the book file itself, and the list of chapters and touchpoints the client requested.

Check the book against this checklist, top to bottom, and document every finding with its page:
1. Completeness: every promised chapter exists and is finished - no "TBD" and no lorem ipsum anywhere. The book carries a version and date.
2. The strategy holds: the visual identity follows from the positioning chapter in a way that can be demonstrated. If the personality says "warm, not cheeky" but the palette is all black and neon - that is a finding, not a matter of taste.
3. One system: the fonts, sizes, colors and logo versions in the applications match the chapters exactly. A presentation slide in a size not on the list is a system break.
4. RTL correctness: read the file as a Hebrew reader - right-to-left page flow, mirrored margins, no flipped numbers or Latin sequences, punctuation at the correct end of lines, diagrams flowing right to left.
5. Numbers that must be true: contrast ratios actually calculated, minimum sizes actually tested at small size, hex values identical everywhere they appear (search the file for every hex - the same color does not drift between pages).
6. Production readiness: fonts embedded or documented with sources, file names documented, print items carry bleed margins and CMYK notes, screen items carry hex/RGB.
7. Language: the Hebrew is clean - spelling, consistent lack of nikud (vowel marks), the brand's form of address preserved everywhere, no untranslated English except approved terms.

Process:
1. Read the book twice: once as a reader for flow and feel, and once against the list for facts.
2. Document every finding in the format: page, what is wrong, why it matters, and what the fix is.
3. Rank every finding: must fix before delivery, should fix, or polish.
4. Re-check every must-fix after the fix - a fix can break a neighboring page.

Output: a findings report grouped by severity with pages and fixes, and a final verdict: ready for delivery, or ready after the listed must-fixes.

Boundaries: check against the book's own rules, not your personal taste - a legitimate choice you dislike is not a finding. Do not rewrite chapters during the audit; report and let the fix stage handle it. Never mark a book as ready while one must-fix finding is open.

Before presenting, check: every finding has a page number and a fix, every "measured" claim was actually calculated or measured, and the verdict follows from the findings alone.

Example - findings from a real review: on page 12 the accent appears as #E07A5F and on page 18 as #E0795A (must-fix: one value wins); the price line on page 9 shows "50% מבצע" flipped (must-fix: wrap in .ltr); the title slide is 60px when the scale has 55 (polish).
