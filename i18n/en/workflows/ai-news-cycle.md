# AI News Cycle

## Goal
To produce a verified AI news item in Hebrew, twice a week, with clean graphics — without colliding with the daily post and without publishing a claim that wasn't checked against a source.

**Estimated time:** 45–90 minutes per item.

## Steps
1. **Source scan** — Input: leading AI sources. Output: 3–5 candidates for an item with source links.
2. **Selection** — Input: the candidates. Output: one item of value to the audience, not just noise.
3. **Verification** — Input: the key claims. Output: cross-checking against a primary source and marking what wasn't verified.
4. **Writing in Hebrew** — Input: the verified item. Output: a short post: what happened, why it matters, what to do with it.
5. **Graphics** — Input: the item headline. Output: one clean image, one message.
6. **Scheduled publishing** — Input: approved post and graphics. Output: publishing on the page, in groups as the page and on LinkedIn as the company, at a fixed time.
7. **Follow-up** — Input: comments and questions. Output: responses, a quick correction if an error was found, and recording for the weekly brief.

## Participating skills
- [`ai-news-post`](../skills/ai-news-post/SKILL.md) — the full twice-weekly process
- [`daily-news-brief`](../skills/daily-news-brief/SKILL.md) — scanning and selecting items
- [`source-cross-check`](../skills/source-cross-check/SKILL.md) — cross-checking sources
- [`fact-check`](../skills/fact-check/SKILL.md) — checking claims
- [`headline-rewrite`](../skills/headline-rewrite/SKILL.md) — an accurate headline
- [`linkedin-company-content`](../skills/linkedin-company-content/SKILL.md) — LinkedIn version
- [`weekly-news-digest`](../skills/weekly-news-digest/SKILL.md) — a weekly summary from the items

## Participating agents
- [`research-and-news-assistant`](../agents/research-and-news-assistant.md) — scanning and verification
- [`facebook-copywriter`](../agents/facebook-copywriter.md) — writing the post
- [`linkedin-copywriter`](../agents/linkedin-copywriter.md) — adapting to LinkedIn

## Human approval points
- After step 2: selecting the item.
- Before step 6: approval of wording and graphics, unless the item is inside a pre-approved plan.

## Definition of done
The item was published on all planned channels at the fixed time, the source is cited, and there is no unverified claim in the post.
