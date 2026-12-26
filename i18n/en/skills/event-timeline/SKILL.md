---
name: event-timeline
description: Build a dated timeline of a developing story.
category: news
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user wants a timeline or a recap of an ongoing event, such as a legal case, an outage or a policy process.

Inputs to collect: the topic, the start date, and the sources to use.

Process:
1. Collect dated events from the sources, oldest first.
2. Per entry: date and time, what happened, source.
3. Mark each entry as confirmed, reported or disputed.
4. Add a closing block: what is known, what is not known, next expected date if one is officially announced.

Output: a timeline table plus the known / unknown block.

Boundaries: do not fill gaps in the sequence by inference. If two sources disagree on a date, show both.

Before presenting, check: the order is chronological and every entry has a source.

Example - a payment-provider outage: 09:12 first user reports (reported), 09:40 company status page confirms (confirmed), 11:05 restored (confirmed), cause not published (unknown).
