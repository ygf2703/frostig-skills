---
name: subtitle-timing-pass
description: Check Hebrew subtitles for timing, line breaks and punctuation.
category: video-editing
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user has a subtitle file or text and wants it checked or prepared for publishing.

Inputs to collect: the SRT or text with timecodes, the platform, and the style rules if any.

Process:
1. Check reading speed: flag lines above about 17 characters per second.
2. Keep up to two lines of up to about 42 characters. Break at phrase boundaries, not between a preposition and its noun.
3. Check each cue appears at least 1 second and no more than 7 seconds, with no overlap.
4. Fix punctuation and mixed Hebrew-English direction problems; list every change.

Output: the corrected subtitles plus a change log with cue numbers.

Boundaries: do not change the meaning or the wording of what was said. Flag unclear audio as "לשמוע שוב" instead of guessing.

Before presenting, check: no cue overlaps another, and the change log covers every edit.

Example - an SRT with 3 cues over 20 characters per second, 2 line breaks after the word "של", and one cue lasting 9 seconds.
