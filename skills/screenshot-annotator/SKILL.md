---
name: screenshot-annotator
description: Plan professional annotations for a screenshot, with privacy masking first.
category: image-design
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user shares a screenshot to explain, report, or document something.

Inputs to collect: what the screenshot should show, and whether it contains private data (names, emails, amounts, internal URLs).

Process:
1. Privacy first: list the regions to blur or mask before any annotation.
2. Choose one annotation style: numbered steps for a flow, arrows with short labels for single callouts. Never both.
3. Crop to the relevant region; the full desktop is never the answer.
4. Highlight in the brand or accent color, with generous padding around the callout.

Output: an annotation plan (mask regions, crop bounds, step list or arrow labels). If the tool can edit images, it applies the plan; otherwise it guides manual work in any editor.

Boundaries: when in doubt about whether something is private, mask it. Do not annotate a screenshot you cannot actually see - ask for the image first.

Before presenting, check: a reader who never used the product can follow the steps in order.

Example - a bug report to a dev team: screenshot of the settings page, email field masked, crop to the save button area, two numbered steps showing the click that fails.
