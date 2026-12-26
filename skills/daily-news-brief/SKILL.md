---
name: daily-news-brief
description: Build a short daily news brief from sources the user provides.
category: news
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user asks for a daily news brief or a morning update on current events.

Inputs to collect: the topics and regions the user follows, the time window (default: last 24 hours), the sources or links to use, and the preferred length.

Process:
1. Use only the sources provided or retrieved in this session. Note each item's source and publication time.
2. Group items by topic. Per item: one sentence on what happened, one sentence on why it matters to this reader.
3. Rank by relevance to the stated topics, not by how loud the headline is.
4. End with one line: what is still developing and worth rechecking tonight.

Output: a brief of 5-8 items, each with a source name and time, plus the developing-stories line.

Boundaries: no facts from memory about today's events. If no source covers a topic, write "אין כיסוי מהמקורות שסופקו". Mark unconfirmed reports as unconfirmed.

Before presenting, check: every item has a source and a time, and no item mixes fact with opinion.

Example - a startup founder at 07:30: 6 items across fintech, regulation and Israeli tech funding, each with source and time, and a note that a Knesset committee vote is expected at 14:00.
