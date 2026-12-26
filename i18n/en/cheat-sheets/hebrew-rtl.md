# Cheat Sheet: Hebrew and RTL

## The basics in HTML/CSS

```html
<html lang="he" dir="rtl">
```
```css
/* Prefer logical properties — they work in both directions */
margin-inline-start: 16px;   /* instead of margin-left */
padding-inline-end: 12px;    /* instead of padding-right */
inset-inline-start: 0;       /* instead of left */
text-align: start;           /* instead of left/right */
border-inline-start: 2px solid #ccc;
```

| Instead of (physical) | Write (logical) |
|---|---|
| `margin-left/right` | `margin-inline-start/end` |
| `padding-left/right` | `padding-inline-start/end` |
| `left/right` | `inset-inline-start/end` |
| `text-align: left` | `text-align: start` |
| `float: left` | Flexbox/Grid with the correct `dir` |

## Mixed text: Hebrew + English + numbers

- Numbers and English words inside a Hebrew sentence "jump around" — that is the bidi algorithm, not your bug.
- Wrap an English/numeric unit in `<bdi>...</bdi>` or put `dir="ltr"` on the element.
- Phone, email, URL, code: always `dir="ltr"` and left-aligned.
- Punctuation at the end of a Hebrew sentence whose last word is English — check visually, that is the classic breakage spot.
- Date: `12.1.2026` is clear; `01/12/2026` is confusing. Write the month as a word when possible.

## Icons and directions

| Flips in RTL | Does not flip |
|---|---|
| Back / forward arrow, send arrow | Clock, logo, media (play), time chart |
| Progress from right to left | Checkmark, search, settings |

## Hebrew fonts

| Use | Recommended fonts |
|---|---|
| Interface / website | Heebo, Assistant, Rubik |
| Headlines with character | Frank Ruhl Libre, David Libre |
| Official documents | David, Narkisim (system) |
| Code with Hebrew | Avoid; code in English, short comments |

Rule: Hebrew type needs to be slightly larger than English at the same weight — the letters are lower. `line-height: 1.6` at minimum for running text.

## Clean Hebrew writing

- Full, consistent spelling: "תוכנית" or "תכנית" — pick one and stick with it.
- A Hebrew maqaf ־ between compound words (בית־ספר) or a regular hyphen -, consistently.
- Quotation marks: "כך" in Hebrew, not 'כך'.
- Numbers: up to ten in words in literary text; in interfaces and data — digits.
- Gender: phrase neutrally when possible ("יש ללחוץ" instead of "לחץ/י"); when addressing a specific person — according to what is known.
- No translationese: "בסופו של יום" and "לקחת חלק" are English in disguise. Write "בסוף" and "להשתתף".

## Quick check before release

- [ ] `lang="he" dir="rtl"` on the html
- [ ] No hard-coded `left/right` in layout CSS
- [ ] Phones, emails and numbers did not flip
- [ ] Arrows and carousels point the right way
- [ ] Long text is not cut off or overflowing on mobile
- [ ] Punctuation at sentence ends is in the right place
