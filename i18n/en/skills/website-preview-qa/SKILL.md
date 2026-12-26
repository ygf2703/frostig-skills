---
name: website-preview-qa
description: Audit a website preview before presenting it for judgment or replacement. Use for systematic click-through QA on desktop and mobile, broken links, dead buttons, hover/tap reveals, forms, downloads, and defect reporting.
category: web
---
# Website Preview Check (QA Before Judgment)

## When to use
- Before presenting a website preview to Noam for judgment, for comparison against another version or for approval to replace a live site.
- After building a new page, changing navigation, or adding buttons and links.
- When Noam says "check every button and link before I judge" — this is the skill.
- A preview that looks finished but has dead buttons in it wastes the judgment that was asked for. Check before, not after.

## Steps
1. Map all the interactive elements on every page in scope: navigation, buttons, cards, logos, images that act as a link, filters, menus, forms, downloads, media players, and hover/tap reveals.
2. Actually click every element in the rendered preview, at desktop width and at phone width. Reading code alone does not prove a button works — layers, scripts and responsive layout break a link that looks fine.
3. Verify that every button reaches the destination its label promises: internal pages and anchors, external sites, product pages, documents, videos and contact actions (email, phone, message).
4. Forms and contact links are checked by destination, not by sending. Send only with test data that Noam approved for that destination. A form that was not sent counts as "destination checked only", not "delivery checked".
5. Check numbers and headings against the content: a heading that promises a number of items, stages or products must match what is shown.
6. Check hover reveals on desktop and their tap equivalent on mobile. Content that appears only on hover must be accessible by touch, and a tap must not accidentally activate the link underneath.
7. While clicking, mark anything cut off, overlapping, unrelated or visually broken at either width. A visual defect found in testing is part of the result, not a separate task.
8. Fix every fault within the approved scope, then click the fixed buttons again. Elements Noam marked as do-not-touch (third-party logos and their colors) are not changed — report a fault there instead of fixing it.
9. If the preview is meant to replace a live site, compare button by button against the live one. A button that worked live and broke in the preview is a regression, even if the design is better.
10. Make sure the page's main call to action is visible and clickable from every section, not just from the header.

## Iron rules
- End-to-end checking before handover. Do not hand a preview over for Noam's check before we have checked it ourselves.
- No bullshitting: do not claim "everything works" from a partial check. State pages, widths or buttons that were not checked and why.
- Work on a copy/preview only; do not touch the live site without specific approval.
- Sending a form, message or email as part of a check — only with specific approval and with test data.

## What counts as done (verification)
- A report in numbers that can be relied on: how many buttons were clicked, how many failed, what was fixed and rechecked, what still fails or could not be checked.
- Every button was checked at both widths, or it is explicitly stated where not.
- Broken links, wrong destinations and hover/tap reveals were documented and fixed or reported as open.
- A closing report: what was done, what was not sent, and how it was verified.

## Traps
- Settling for reading HTML and declaring the links fine.
- Checking only on desktop and missing a menu, hover or table overflow on mobile.
- Sending a real form to a client as a "test".
- Fixing a client's logo or his brand color to "align" a design.
- Reporting "checked" on a page that did not open, or counting a button that was seen but not clicked.
- Forgetting downloads and files: a download button clicked without error does not prove the file is right — open it.

## Click checklist
- [ ] Main menu: every item, including sub-menus, on desktop and mobile.
- [ ] Action buttons: every button in every section reaches the destination its label promises.
- [ ] Cards and link-images: clicking the whole card area, not just the text.
- [ ] Logos: hover on desktop, tap on mobile, without activating a link underneath.
- [ ] Filters and search: every option returns content or a clear empty state.
- [ ] Forms: destination checked, required fields marked, a clear error in Hebrew.
- [ ] Downloads: the file downloads, opens, and is the file the label promises.
- [ ] Email, phone and message links: correct destination, without actually sending.
- [ ] Internal anchors: scrolling to the right section, without being hidden under a fixed header.
- [ ] External links: open at the right destination and not on an error page.
- [ ] Numbers in headings match the number of items shown.
- [ ] No cut-off text, overlap or horizontal overflow on mobile.
- [ ] Comparison against the live site when the preview is meant to replace it.

## Report template
- Checked: X buttons and links, on Y pages, on desktop and mobile.
- Failed: Z — a short detail for each one.
- Fixed and rechecked: detail.
- Still open or could not be checked: detail and reason.
- Not sent: forms and messages that were not sent as part of the check.
