---
name: hebrew-brand-typography
description: Builds a Hebrew typographic system for a brand book - Heebo and Assistant roles, scale, weights and rules for mixing in Latin text.
category: brand
source: frostig.co.il skills library by Noam Frostig
---

Use this skill for the typography chapter of a Hebrew brand book, or whenever a brand's materials mix fonts, sizes and weights with no system.

Inputs to collect (ask once, together, if missing): where the brand mainly appears (website, print, presentations, social), whether there are long reading texts (articles, reports), and any font the owner loves or hates.

Font roles (the default system - change only with a documented rationale):
- Heebo is the headline and display font: weights 700-900 for headlines, 500 for subheadlines. It is geometric, stable, and reads with authority at large sizes.
- Assistant is the text font: 400 for body, 600 for emphasis, 300 only for large, quiet text. Its light, humanist forms stay readable in long paragraphs and at small sizes.
- Both fonts cover Hebrew and Latin, so a bilingual sentence sits in the same family with no visible seam. Keep the Latin in the same family, unless the brand book sets a deliberate Latin pairing.
- Load both from Google Fonts with a Hebrew subset; in CSS define fallbacks: font-family:'Heebo',Arial,sans-serif.

Size scale - one ratio for the whole brand. Default: a modular scale of 1.25 from an 18px body: caption 14px, body 18px, H4 at 22px, H3 at 28px, H2 at 35px, H1 at 44px, display 55px and up. Document the chosen scale in the book with a live example for each level, in the brand's real words - never lorem ipsum.

Hebrew-specific rules (this is where most Hebrew brands break):
- Line height: 1.6-1.75 for running text, 1.15-1.25 for headlines. Hebrew letters are dense and compact; tight lines in running text turn into stripes.
- Never letter-space Hebrew. Spacing that looks refined in Latin breaks Hebrew word forms. Need air? Increase size or weight.
- Bold exists - use Heebo 700/900 or Assistant 600/700. Never fake bold with an outline or double printing.
- Numbers and Latin sequences inside Hebrew text stay LTR: wrap them in a span with the class .ltr (direction:ltr; unicode-bidi:embed) or in bdi, so "מבצע 50% עד 30.11" ("50% sale until 30.11") does not flip.
- Punctuation belongs to the Hebrew sentence: a period at the end of a sentence sits at the left end of the line in RTL, Hebrew-style quotation marks, and the dash between numbers - decide and document in the book.
- Alignment: Hebrew text is right-aligned or centered - never justified with large word gaps, and never left-aligned running text on an RTL page.

Process:
1. Assign the font roles and document them in a table: level / font / weight / size / line height.
2. Build the scale specimen with real brand sentences.
3. Write the Hebrew-specific rules as the brand's do/don't list, with a small visual example for each rule.
4. Add the mixed-text examples the brand actually needs: prices, dates, phone numbers, English product names.

Output: the typography chapter - a roles table, a full scale specimen, the Hebrew rules with examples, and a CSS snippet implementing the system (dir="rtl", logical properties such as margin-inline-start, and the .ltr class).

Boundaries: at most two font families in the system. Every size in the book must come from the documented scale - no one-off sizes. If a particular medium truly cannot use Heebo or Assistant (an email client, a closed platform), define the fallback alternative (Arial Hebrew or system sans) in the book instead of letting it drift.

Before presenting, check: every level in the table appears in the specimen, no Hebrew text is letter-spaced, and at least one example line mixes Hebrew with numbers and an English word without breaking direction.

Example - a financial consulting brand: H1 "הכסף שלך, בסדר" ("Your money, in order") in Heebo 800 at 44px with line height 1.2, body in Assistant 400 at 18px with line height 1.7, and the number "12.4%" wrapped in .ltr inside the Hebrew sentence.
