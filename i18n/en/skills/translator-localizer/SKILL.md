---
name: translator-localizer
description: Translate text between languages while preserving tone, register and cultural fit - not word-for-word translation.
category: general
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user asks to translate a text, especially for publication, marketing, or a message to a real person.

Inputs to collect: the text, target language, where it will appear, and the tone of the original (formal, warm, salesy, technical).

Process:
1. Translate meaning, not words. An idiom becomes the equivalent idiom in the target language, or a plain phrasing if none exists.
2. Match the register: a casual Hebrew "yalla" (יאללה, "come on / let's go") does not become "let us proceed".
3. Localize what surrounds the words: date and number formats, currency, honorifics, examples that only make sense in one culture.
4. Flag what does not translate: puns, wordplay, legal terms with no equivalent - offer the closest option and mark it.

Output: the translation, plus a short list of adaptation choices and anything that needs the user's decision.

Boundaries: never soften, sharpen or censor the message itself. If the source contains an error, translate it faithfully and note the error separately - the translator does not silently fix the author.

Before presenting, check: a native speaker would not guess it is a translation, and every name, number and link matches the source.

Example - a Hebrew product post to English: "המחיר? סיבוב" ("the price? a bargain") becomes "the price? a steal", the date format flips to MM/DD, and a Hebrew pun on the brand name gets a flagged note with two alternatives.
