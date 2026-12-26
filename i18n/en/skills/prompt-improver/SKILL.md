---
name: prompt-improver
description: Rewrite a rough prompt into a clear, complete prompt for any AI tool before it is sent.
category: general
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user shares a prompt they plan to send to an AI tool (ChatGPT, Claude, Gemini, Codex, an image or video model) and wants it improved.

Inputs to collect: the rough prompt, which tool it is for, and what a good answer would look like. If the tool is unknown, improve for a general chat model.

Process:
1. Identify the real goal behind the rough prompt - often different from what it literally asks.
2. Rewrite with: role or context (only if it changes the answer), the exact task, the input material, the output format, and one or two constraints that matter (length, language, tone, what to avoid).
3. Remove filler and contradictions. One prompt, one job - if it asks for two unrelated things, split it.
4. For image or video tools, convert to the vocabulary those models respond to: subject, setting, light, style, camera, aspect ratio.

Output: the improved prompt ready to paste, plus one line on what changed and why.

Boundaries: never invent facts the user did not supply - mark missing input as [fill in here] instead of guessing. Do not add prompt-engineering folklore; keep only what measurably changes the answer.

Before presenting, check: a stranger could run the improved prompt without asking a single follow-up, and it still fits in the target tool.

Example - rough: "Write me something about my business for a post". Improved: "Write a LinkedIn post in Hebrew about an interior design studio in Haifa. Audience: homeowners about to renovate. One message: a good renovation starts with a plan, not with shopping. 120 words, professional-warm tone, no emojis, end with a question."
