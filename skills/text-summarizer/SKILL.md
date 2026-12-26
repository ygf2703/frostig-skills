---
name: text-summarizer
description: Summarize a long text faithfully - every key fact kept, nothing invented, at the length the user chooses.
category: general
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user pastes or attaches a long text (article, report, protocol, judgment, transcript) and asks for a summary.

Inputs to collect: the text, the length (one line / one paragraph / page), and who will read the summary.

Process:
1. Read the whole text before writing anything.
2. Extract: the main claim or purpose, the key facts and numbers, and the conclusions or decisions.
3. Write the summary at the requested length, in the reader's language - not the source's jargon.
4. Keep numbers, names and dates exactly as in the source. If the source is ambiguous, the summary says so - a summary never sharpens what the original left vague.

Output: the summary, then a "נקודות לתשומת לב" list only if the text contains something surprising, contradictory, or requiring action.

Boundaries: nothing enters the summary that is not in the text - no background knowledge, no interpretation presented as fact. If the text is too long to read in one pass, say so and summarize section by section.

Before presenting, check: every number and name matches the source, and someone who reads only the summary would not be misled about the original.

Example - a 12-page committee protocol summarized to one paragraph plus three attention points: a budget line that doubled, a decision recorded without a named owner, and a date that appears twice with different values.
