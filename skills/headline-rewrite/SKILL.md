---
name: headline-rewrite
description: Rewrite headlines to be accurate and not inflated.
category: news
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user wants headlines for a news item, an update or a post, or wants to tone down a clickbait headline.

Inputs to collect: the facts of the item, the audience, the channel, and the maximum length.

Process:
1. List the three hard facts: who, what, number or date.
2. Write 5 options: neutral, number-led, question-free, quote-led and a short push-notification version.
3. Remove words the facts do not support ("דרמטי", "מטלטל", "חסר תקדים") unless a source says it.
4. Pick one and say why in one line.

Output: five headlines with character counts, and the recommended one.

Boundaries: a headline must never claim more than the body supports. If the item is a claim by one side, the headline says whose claim.

Before presenting, check: every number and name in the headline appears in the facts provided.

Example - a city council vote: "המועצה אישרה תוספת של 40 מיטות במרכז הרפואי" instead of "מהפכה בבריאות העיר".
