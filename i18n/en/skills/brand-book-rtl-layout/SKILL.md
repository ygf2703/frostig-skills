---
name: brand-book-rtl-layout
description: The structure and design of the brand book document itself in full RTL — chapter order, grid, cover and specimen pages.
category: brand
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when assembling the brand book document after the strategy, color, typography and logo chapters are ready, or when an existing brand book looks like a translation of an English template.

Inputs to collect (ask once, together, if missing): the approved chapters (positioning, voice, color, typography, logo), the final format (PDF for email, print, or a web page), and the page size (landscape A4 is the recommended default for screen reading).

Chapter order (the standard flow — deviate only with a reason):
1. Cover: the brand name, the logo, a one-line promise, the brand colors — and nothing else.
2. Opening spread: the brand story in 5-7 lines, in the brand's own voice.
3. Strategy: positioning, promise, values, personas, personality.
4. Logo: versions, clear space, minimum sizes, misuse.
5. Color: palette roles, ratios, a contrast table.
6. Typography: font roles, a scale specimen, the Hebrew rules.
7. Additional visual language: photography style, illustration rules or a graphic pattern, icons.
8. Voice: tone rules and before/after rewrites.
9. Applications: the identity at work on real touchpoints.
10. Closing page: contact details, a file list, version and date.

RTL building rules (the heart of the skill):
- Direction is not an alignment setting. Build the document with dir="rtl" / right-hand binding from the first page: the logo on the cover sits where the Hebrew reader's eye lands first (top right), the story is read right to left, and spreads open from the left side.
- The grid mirrors LTR conventions: the outer margins in a Hebrew book are on the left, the binding margins on the right. Use logical properties in CSS (margin-inline-start, padding-inline-end) or mirrored rulers in the layout software — never a flipped English file.
- Page numbers, running headers and reading flow move right to left; the chapter tabs sit on the outer (left) edge.
- Diagrams, timelines and arrows inside the book flow in the Hebrew direction: a process diagram starts on the right and flows left.
- On pages with mixed content (hex codes, English file names, font names) keep the Latin sequences in LTR inside the Hebrew flow — isolate them in a span with .ltr or in a bdi so the values do not flip.

Designing the book itself: the book must wear the brand it describes. Design it in the brand's fonts and palette, but with restraint — the book is a showcase window, not a carnival: one accent element per spread, generous white space, and specimens larger than the interpretation.

Specimen pages: the color pages present swatches at real size with hex/RGB/Hebrew name; the typography pages present each level at its real size with a real brand sentence; the logo pages present the clear-space diagram with the measured x.

Export: a PDF with embedded fonts, RGB for a screen document (record CMYK values separately if the brand prints), a file name in the pattern brand-book-<brand>-v1.pdf, and the version and date on the closing page.

Output: the assembled brand book in the chosen format, full RTL, wearing the brand, with the ten chapters in order.

Limits: no decorative elements that are not part of the brand language itself. Do not shrink specimens to cram in more text — shorten the text. If a chapter is not yet approved, leave it out and mark the book as a draft instead of sending a placeholder.

Before presenting, check: open the exported file and page through it as a reader — every spread reads right to left, no Latin value flipped, every specimen at its real size, and the book uses only the brand's own fonts and colors.

Example — a coffee-house brand book cover: the icon at the top right, "Good-morning coffee" as the promise line in the brand's Heebo 800, a single terracotta strip at the bottom, and the version number small on the back page.
