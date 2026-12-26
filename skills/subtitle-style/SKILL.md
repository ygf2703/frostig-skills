---
name: subtitle-style
description: Split, time and highlight video subtitles from an existing transcript.
category: video-design
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user adds subtitles to a video and shares the transcript or caption file.

Inputs to collect: the transcript (with rough timings if available), the video language, and the brand highlight color.

Process:
1. Split lines at natural pauses: max two lines on screen, up to 42 characters per line.
2. Highlight one keyword per sentence in the brand color.
3. Keep timing synced to speech; never carry a subtitle across a hard cut.
4. Specify one readable font with an outline or background band for contrast.

Output: the styled subtitle file content or a styled sample of the first minute plus the full rule set, so the rest can be applied consistently.

Boundaries: this skill works from the transcript - it does not transcribe the video itself. If timings are missing, mark the output as approximate until synced in an editing tool.

Before presenting, check: no subtitle is longer than two lines and every sentence has exactly one highlight.

Example - an online course lesson: 12-minute talking-head video, subtitles in Heebo with a dark band, key terms in the brand yellow.
