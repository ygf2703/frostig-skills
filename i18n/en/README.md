# Frostig Skills — the Frostig skills and agents library


**Languages:** [עברית](../../README.md) · English (here) · [Русский](../ru/README.md) · [Español](../es/README.md) · [Français](../fr/README.md)
![Skills](https://img.shields.io/badge/skills-175-blue) ![Agents](https://img.shields.io/badge/agents-30-yellow) ![Prompts](https://img.shields.io/badge/prompts-80-blue) ![Workflows](https://img.shields.io/badge/workflows-16-yellow) ![Packs](https://img.shields.io/badge/profession%20packs-8-blue) ![Templates](https://img.shields.io/badge/templates-12-yellow) ![MCP](https://img.shields.io/badge/MCP%20servers-18-blue) ![English](https://img.shields.io/badge/language-English-yellow)

**175 skills, 30 agents, 80 prompts, 16 workflows, 8 profession packs, 12 templates, 8 cheat sheets and 18 MCP servers** — all in English, in the open Agent Skills format (`SKILL.md`), by Noam Frostig, Frostig Knowledge Transfer.
The library unifies the libraries from Noam's website (frostig.co.il — skills and agents) with skills and agents from real production work, and covers every area of working with AI.

## What is in the repo — content map

| Part | What is inside | Count |
|---|---|---|
| [`skills/`](skills/) | Skills in the open format, catalogued by topic | 175 |
| [`agents/`](agents/) | Ready-made agents with a role, personality and recommended skills | 30 |
| [`prompts/`](prompts/README.md) | Copy-ready prompts in Hebrew + English, 8 categories | 80 |
| [`workflows/`](workflows/README.md) | End-to-end workflows with steps and approval points | 16 |
| [`packs/`](packs/README.md) | Packs by profession: lecturer, entrepreneur, developer, marketer, manager, teacher, freelancer, nonprofit | 8 |
| [`templates/`](templates/README.md) | Ready templates: price quote, syllabus, post, email, business plan and more | 12 |
| [`cheat-sheets/`](cheat-sheets/README.md) | Quick cheat sheets: prompts, Claude Code, Codex, RTL, Git and more | 8 |
| [`mcp/`](mcp/README.md) | Recommended MCP servers with installation and config examples | 18 |
| [`adapters/`](adapters/) | AGENTS.md, CLAUDE.md, Instinct paste file, JSON index | — |
| `install.sh` / `install.ps1` | One-command installation for Claude Code / Codex / Muse, including a profession pack | — |

```bash
./install.sh --target all # everything, for all agents
./install.sh --pack lecturer # lecturer pack only
./install.sh --list # what is available
```

## Installation by agent

| Agent | Skills | Agents |
|---|---|---|
| Claude Code | Copy from `skills/` to `~/.claude/skills/` or `.claude/skills/` | Copy from `agents/` to `.claude/agents/` |
| Codex | Copy to `~/.codex/skills/` or reference from `AGENTS.md` | Paste the definition into `AGENTS.md` |
| Muse | Copy to `~/workspace/custom-skills/` | Role instruction for a subagent |
| Instinct | Paste — `adapters/instinct-paste.md` | Paste the agent definition at the start of a conversation |

Machine index: `adapters/index.json`. Validation check: `python3 scripts/validate.py`.

## Coverage map — every area of working with AI

| Area | Skills | Leading agents |
|---|---|---|
| Writing and content | 33 | [hebrew-literary-editor](agents/hebrew-literary-editor.md), [facebook-copywriter](agents/facebook-copywriter.md), [instagram-content-creator](agents/instagram-content-creator.md), [linkedin-copywriter](agents/linkedin-copywriter.md) |
| Research and analysis | 8 | [research-and-news-assistant](agents/research-and-news-assistant.md), [code-reviewer](agents/code-reviewer.md), [elisha-the-doubter](agents/elisha-the-doubter.md), [quality-reviewer](agents/quality-reviewer.md) |
| Code and development | 16 | [code-reviewer](agents/code-reviewer.md), [elisha-the-doubter](agents/elisha-the-doubter.md), [quality-reviewer](agents/quality-reviewer.md) |
| Data and Excel | 7 | [data-analyst](agents/data-analyst.md) |
| Marketing and social | 30 | [facebook-copywriter](agents/facebook-copywriter.md), [instagram-content-creator](agents/instagram-content-creator.md), [linkedin-copywriter](agents/linkedin-copywriter.md), [marketing-manager](agents/marketing-manager.md) |
| Sales and customers | 4 | [facebook-copywriter](agents/facebook-copywriter.md), [instagram-content-creator](agents/instagram-content-creator.md), [linkedin-copywriter](agents/linkedin-copywriter.md), [marketing-manager](agents/marketing-manager.md) |
| Operations and projects | 15 | [bookkeeping-manager](agents/bookkeeping-manager.md), [customer-service-manager](agents/customer-service-manager.md), [office-manager](agents/office-manager.md), [project-manager](agents/project-manager.md) |
| Finance and invoicing | 6 | [bookkeeping-manager](agents/bookkeeping-manager.md), [customer-service-manager](agents/customer-service-manager.md), [office-manager](agents/office-manager.md), [project-manager](agents/project-manager.md) |
| Legal and contracts | 3 | [legal-assistant](agents/legal-assistant.md) |
| HR and recruiting | 4 | [hr-recruiter](agents/hr-recruiter.md) |
| Education and training | 13 | [educator](agents/educator.md), [ai-lecturer-assistant](agents/ai-lecturer-assistant.md) |
| Design and media | 30 | [brand-book-designer](agents/brand-book-designer.md), [promo-media-producer](agents/promo-media-producer.md), [music-release-manager](agents/music-release-manager.md) |
| Productivity, email and calendar | 13 | [bookkeeping-manager](agents/bookkeeping-manager.md), [customer-service-manager](agents/customer-service-manager.md), [office-manager](agents/office-manager.md), [project-manager](agents/project-manager.md) |
| Information security | 4 | [security-analyst](agents/security-analyst.md) |
| Customer service | 3 | [bookkeeping-manager](agents/bookkeeping-manager.md), [customer-service-manager](agents/customer-service-manager.md), [office-manager](agents/office-manager.md), [project-manager](agents/project-manager.md) |
| Entrepreneurship and business | 10 | [startup-advisor](agents/startup-advisor.md) |
| Personal and home | 4 | [personal-assistant](agents/personal-assistant.md) |
| Games and stores | 8 | [game-studio-agent](agents/game-studio-agent.md), [play-store-publisher](agents/play-store-publisher.md) |

## Skill catalog by topic

<a id="content"></a>

### Content and social — 12 skills

| Skill | Description |
|---|---|
| [`ai-news-post`](skills/ai-news-post/SKILL.md) | Use for Frostig twice-weekly AI news posts — sourcing and verifying an AI story, writing it with a clean graphic, and publishing to the Facebook Page, groups as Page, and LinkedIn as company without colliding with the daily post. Triggers on AI news, AI, AI, Monday Wednesday post. |
| [`blog-article`](skills/blog-article/SKILL.md) | Write a structured blog article where every factual claim has a source. |
| [`case-study`](skills/case-study/SKILL.md) | Write a customer case study using only real numbers and quotes. |
| [`fan-community-content`](skills/fan-community-content/SKILL.md) | Use for fan community content around a sports team — matchday posts and stories, tagging official bodies like the league, federation and police, verifying kickoff time and venue from the source, and keeping a passionate tone without incitement. Triggers on fan content. |
| [`frostig-facebook-content`](skills/frostig-facebook-content/SKILL.md) | Use for Frostig Knowledge Transfer Facebook professional content — daily Page post, drafting, scheduling, clean image design, performance measurement, and weekly growth brief with drafts for approval. Triggers on Facebook post, daily post, Page content, weekly brief, post performance. |
| [`instagram-account-recovery`](skills/instagram-account-recovery/SKILL.md) | Use when a Noam/Frostig/NFAZTIC Instagram account is disabled, suspended, locked, or access is lost — official recovery route, escalation letter, evidence timeline, no circumvention, no replacement account, no paid support without explicit decision. Triggers on Instagram disabled, account suspended. |
| [`landing-copy`](skills/landing-copy/SKILL.md) | Write landing page copy: outcome headline, benefits with proof, repeated CTA, objection handling. |
| [`launch-post-personal-voice`](skills/launch-post-personal-voice/SKILL.md) | Use for Noam/Frostig launch posts announcing a new tool, product, game, or feature — personal story voice instead of technical announcement, exact user wording preserved, distribution scope agreed first. Triggers on launch post, announcement. |
| [`linkedin-company-content`](skills/linkedin-company-content/SKILL.md) | Use for Frostig Knowledge Transfer LinkedIn company-page content only — adapting Facebook/AI-news posts to LinkedIn tone, drafting for approval, scheduling as the company, never from the personal profile. Triggers on LinkedIn post, company page. |
| [`linkedin-post-writer`](skills/linkedin-post-writer/SKILL.md) | Write a LinkedIn post in a configurable house style. |
| [`newsletter-writer`](skills/newsletter-writer/SKILL.md) | Write a newsletter issue: subject line, personal opening, three items, one CTA. |
| [`social-distribution-scope`](skills/social-distribution-scope/SKILL.md) | Use before any wide social distribution for Frostig/Noam — one post to many destinations (Page, groups, languages, networks). Scopes the destination list, approval burden, identity per destination, pending-admin tracking, and stop rules. Triggers on publish everywhere, all groups, distribution. |

<a id="landing-pages"></a>

### Landing pages — 10 skills

| Skill | Description |
|---|---|
| [`artisan-workshop-landing`](skills/artisan-workshop-landing/SKILL.md) | Design a landing page with a warm artisan workshop feel. |
| [`bauhaus-poster-landing`](skills/bauhaus-poster-landing/SKILL.md) | Design a landing page as a geometric Bauhaus poster. |
| [`botanical-organic-landing`](skills/botanical-organic-landing/SKILL.md) | Design a landing page with a calm botanical, organic feel. |
| [`brutalist-raw-landing`](skills/brutalist-raw-landing/SKILL.md) | Design a landing page with a raw, honest brutalist look. |
| [`candy-playful-landing`](skills/candy-playful-landing/SKILL.md) | Design a landing page with a playful pastel candy look. |
| [`editorial-magazine-landing`](skills/editorial-magazine-landing/SKILL.md) | Design a landing page with a magazine-cover editorial look. |
| [`hand-drawn-notebook-landing`](skills/hand-drawn-notebook-landing/SKILL.md) | Design a landing page that feels like a living sketchbook page. |
| [`neon-night-landing`](skills/neon-night-landing/SKILL.md) | Design a landing page with a dark, glowing neon night look. |
| [`retro-groove-landing`](skills/retro-groove-landing/SKILL.md) | Design a landing page with a warm 1970s retro groove. |
| [`street-collage-landing`](skills/street-collage-landing/SKILL.md) | Design a landing page as a loud street-art collage. |

<a id="general"></a>

### General skills — 10 skills

| Skill | Description |
|---|---|
| [`decision-matrix`](skills/decision-matrix/SKILL.md) | Compare options against weighted criteria so a decision is made on reasons, not on mood. |
| [`faq-builder`](skills/faq-builder/SKILL.md) | Turn existing content into a FAQ of questions people actually ask, with short honest answers. |
| [`gift-finder`](skills/gift-finder/SKILL.md) | Find gift ideas matched to the person, the occasion and the budget - with reasoning, not generic lists. |
| [`hebrew-language-editing`](skills/hebrew-language-editing/SKILL.md) | Edit, proofread and punctuate Hebrew text (language editing, proofreading and punctuation) while preserving the author's meaning and voice. |
| [`learning-plan`](skills/learning-plan/SKILL.md) | Build a step-by-step self-study plan for any topic, with milestones and practice at every stage. |
| [`name-generator`](skills/name-generator/SKILL.md) | Generate name candidates for a product, business or course, grouped by style, with first-availability checks. |
| [`prompt-improver`](skills/prompt-improver/SKILL.md) | Rewrite a rough prompt into a clear, complete prompt for any AI tool before it is sent. |
| [`text-summarizer`](skills/text-summarizer/SKILL.md) | Summarize a long text faithfully - every key fact kept, nothing invented, at the length the user chooses. |
| [`tone-rewriter`](skills/tone-rewriter/SKILL.md) | Rewrite a text in a different tone - formal, friendly, firm, warm - without changing a single fact. |
| [`translator-localizer`](skills/translator-localizer/SKILL.md) | Translate text between languages while preserving tone, register and cultural fit - not word-for-word translation. |

<a id="games"></a>

### Games and stores — 8 skills

| Skill | Description |
|---|---|
| [`admob-gentle-ads`](skills/admob-gentle-ads/SKILL.md) | Integrate gentle AdMob ads into a Frostig game — rewarded bonus ads the player chooses and one interstitial at chapter transitions only, no banners, with UMP consent and an AndroidAds WebView bridge. Use when adding, wiring, or checking monetization in a game. |
| [`app-store-aso`](skills/app-store-aso/SKILL.md) | Use for app store optimization in Google Play and the App Store — app name and subtitle, short and full description, keywords, screenshots that sell, icon, and store listing updates. Triggers on ASO. |
| [`build-html5-game`](skills/build-html5-game/SKILL.md) | Build a single-file HTML5 game with a level trail, chapters, modes, achievements, coins, and headless verification. Use when creating or extending a Frostig browser/mobile game, prototyping a game loop, or preparing a game for WebView packaging. |
| [`multiplayer-leaderboard`](skills/multiplayer-leaderboard/SKILL.md) | Add no-login multiplayer and leaderboards to a Frostig game — nickname identity, Netlify Functions plus Blobs backend, weekly and all-time global boards, friend challenge links, and silent network failure. Use when adding scores, rankings, or challenge-a-friend features without accounts. |
| [`package-android-aab`](skills/package-android-aab/SKILL.md) | Package a single-file HTML5 game as a signed Android App Bundle (AAB) with a lightweight WebView wrapper, correct targetSdk/minSdk, a separate upload keystore per app, and rising versionCode. Use when preparing a Frostig game for Google Play upload or rebuilding it for an update. |
| [`play-privacy-data-safety`](skills/play-privacy-data-safety/SKILL.md) | Write and maintain a privacy policy and Google Play Data safety declarations for a Frostig game, covering advertising ID, nickname and scores, Netlify hosting, and updating declarations in the same release as a feature. Use when preparing store submission, adding ads or leaderboards, or auditing data collection. |
| [`publish-google-play`](skills/publish-google-play/SKILL.md) | Publish a Frostig game to Google Play Console with store listings, graphics, declarations, content rating, review submission, automatic publishing, and daily status checks. Use when uploading a new app or update, completing store presence, or tracking a review. |
| [`rhythm-game-from-tracks`](skills/rhythm-game-from-tracks/SKILL.md) | Use when building or extending a rhythm game from an artist's own tracks — grouping tracks into worlds by a shared theme, difficulty, speed and length levels, a branching path with challenge and relief routes, and showing the track name at level end. Triggers on rhythm game. |

<a id="brand"></a>

### Brand books — 8 skills

| Skill | Description |
|---|---|
| [`brand-applications-suite`](skills/brand-applications-suite/SKILL.md) | Applies a finished brand identity to real touchpoints - business card, email signature, presentation, social and stationery - in Hebrew RTL. |
| [`brand-book-qa-review`](skills/brand-book-qa-review/SKILL.md) | Quality review of a finished brand book before handover - completeness, consistency, RTL correctness and production readiness. |
| [`brand-book-rtl-layout`](skills/brand-book-rtl-layout/SKILL.md) | Structure and design of the brand book document itself in full RTL - chapter order, grid, cover and specimen pages. |
| [`brand-color-palette-builder`](skills/brand-color-palette-builder/SKILL.md) | Builds or chooses a complete brand color palette with Hebrew names, hex values, usage ratios and contrast rules - including five ready palettes. |
| [`brand-positioning-hebrew`](skills/brand-positioning-hebrew/SKILL.md) | Builds the strategic foundation of a Hebrew brand book - positioning, promise, values, audience and brand personality. |
| [`brand-voice-hebrew`](skills/brand-voice-hebrew/SKILL.md) | Defines how the brand writes and speaks in Hebrew - emotion, form of address, vocabulary and rewriting examples. |
| [`hebrew-brand-typography`](skills/hebrew-brand-typography/SKILL.md) | Builds a Hebrew typographic system for a brand book - Heebo and Assistant roles, scale, weights and rules for mixing Latin type. |
| [`logo-usage-rules`](skills/logo-usage-rules/SKILL.md) | Writes the logo chapter of a brand book - clear space, minimum sizes, color versions, backgrounds and misuse rules. |

<a id="data"></a>

### Data and Excel — 7 skills

| Skill | Description |
|---|---|
| [`ab-test-read`](skills/ab-test-read/SKILL.md) | Read A/B test results with unit-of-analysis, denominator and maturity checks. |
| [`cohort-retention`](skills/cohort-retention/SKILL.md) | Analyze retention by signup cohort with explicit active and maturity definitions. |
| [`csv-insights`](skills/csv-insights/SKILL.md) | Profile a spreadsheet and surface trends, outliers and segments with numbers. |
| [`dashboard-design`](skills/dashboard-design/SKILL.md) | Use when designing a dashboard, KPI view, metrics page, sales or operations report, choosing charts and indicators, or reviewing a dashboard for clarity and misleading visuals. |
| [`excel-formulas-and-pivots`](skills/excel-formulas-and-pivots/SKILL.md) | Use when the user needs Excel or Google Sheets formulas, pivot tables, lookups, conditional sums, function names, fixing formula errors, or summarizing spreadsheet data. |
| [`sales-dashboard`](skills/sales-dashboard/SKILL.md) | Produce a recurring sales summary comparing only periods present in the data. |
| [`survey-analyzer`](skills/survey-analyzer/SKILL.md) | Analyze survey results with sample caveats, findings and cross-tabs. |

<a id="agents-docs"></a>

### Agents and documents — 7 skills

| Skill | Description |
|---|---|
| [`agent-handoff-brief`](skills/agent-handoff-brief/SKILL.md) | Write a self-contained handoff brief so that one AI agent can pass a task to another agent, or to a person, without losing context. |
| [`contract-review`](skills/contract-review/SKILL.md) | Read a contract or terms of service and flag risky, unclear and missing clauses in plain language, with questions to raise before signing. |
| [`docx-report-builder`](skills/docx-report-builder/SKILL.md) | Build a well-structured Word document (report, letter, proposal) with real headings, styles and a clean layout. |
| [`mcp-builder`](skills/mcp-builder/SKILL.md) | Design a small, safe MCP server - which tools to expose, how to describe them, and how to test them with a model. |
| [`pdf-extractor`](skills/pdf-extractor/SKILL.md) | Extract text, tables and key fields from a PDF into a clean structured result, and flag what could not be read. |
| [`skill-creator`](skills/skill-creator/SKILL.md) | Turn a repeated workflow into a new, tested SKILL.md that any AI tool can follow. |
| [`xlsx-model-builder`](skills/xlsx-model-builder/SKILL.md) | Build or repair a spreadsheet with clean structure, working formulas and built-in checks, so the numbers can be trusted. |

<a id="workflow"></a>

### Ways of working — 7 skills

| Skill | Description |
|---|---|
| [`agent-handover`](skills/agent-handover/SKILL.md) | Use when taking over work from another agent or assistant, preparing a handover file, running shadow mode, splitting channels between agents, or coordinating through Noam when there is no direct agent-to-agent channel. Handover transfers knowledge, not permissions; prove added value, not duplication. |
| [`approval-before-publishing`](skills/approval-before-publishing/SKILL.md) | Use before sending, publishing, posting, scheduling, sharing, ordering, inviting, or distributing anything externally for Frostig — Facebook Page or groups, LinkedIn, Instagram, WhatsApp, email, client materials, store submissions, or file sharing. Requires explicit point approval unless the action is inside a clearly approved defined task. |
| [`daily-status-check`](skills/daily-status-check/SKILL.md) | Use for a quiet daily status check of things waiting on others — app store review, approvals, deliveries or pending replies — checking each morning and reporting only when something changed or action is required, then closing the follow-up when resolved. Triggers on daily check. |
| [`honest-limits`](skills/honest-limits/SKILL.md) | Use when a task hits a known limitation — weak source photos, face likeness, missing assets, unavailable permissions, uncertain identification, or a mistake already made. Say the limit early, ask for better material, stop producing versions on weak input, and correct errors fast without defensiveness. |
| [`research-and-recommend`](skills/research-and-recommend/SKILL.md) | Use for product, travel, tool, or service research for Noam — thorough search, total price including required accessories, one clear recommendation with its main downside, nearby physical stock when asked, and updated constraints mid-search. Interest is not purchase intent; never open checkout or wallet connection unasked. |
| [`task-closure-report`](skills/task-closure-report/SKILL.md) | Use at the end of every Frostig task, distribution, build, fix, or research assignment to report what was done, what was not sent or not done, and how it was verified — with links, pending items, and next decision needed. Never present partial work as complete. |
| [`verify-before-handover`](skills/verify-before-handover/SKILL.md) | Use before delivering any tool, website, game, file, post image, video, presentation, or build to Noam for review — end-to-end testing with real input, download checks, mobile width, links and buttons, and explicit disclosure of what was not verified. Never hand over untested work as ready. |

<a id="accounting"></a>

### Finance and invoicing — 6 skills

| Skill | Description |
|---|---|
| [`accountant-handoff-pack`](skills/accountant-handoff-pack/SKILL.md) | Prepare a handoff package for the accountant. |
| [`bank-reconciliation`](skills/bank-reconciliation/SKILL.md) | Reconcile a bank statement against the books. |
| [`expense-categorizer`](skills/expense-categorizer/SKILL.md) | Categorize expenses by rules the user defines. |
| [`invoice-and-quote`](skills/invoice-and-quote/SKILL.md) | Prepare price quotes and invoices — required fields, line items, totals, payment terms, validity, and payment follow-up tracking. Use when asked to write a quote, proposal pricing document, invoice details, payment reminder, or track who has not paid. Not tax or legal advice. |
| [`invoice-data-check`](skills/invoice-data-check/SKILL.md) | Check an invoice before recording it. |
| [`monthly-close-checklist`](skills/monthly-close-checklist/SKILL.md) | Monthly close checklist with an owner and date per item. |

<a id="frostig-business"></a>

### Lectures, courses and consulting — 6 skills

| Skill | Description |
|---|---|
| [`ai-consulting-discovery`](skills/ai-consulting-discovery/SKILL.md) | Use for Frostig AI consulting and implementation discovery in an organization — mapping processes, finding AI opportunities, scoping a pilot, assessing risks and data readiness, and defining success metrics. Triggers on AI consulting, AI implementation, AI, AI, AI, discovery, AI readiness. |
| [`client-testimonials`](skills/client-testimonials/SKILL.md) | Use to collect, edit, and publish Frostig client testimonials and recommendations — first name or initials plus organization only, authentic wording, and explicit approval before publishing on the website or social channels. Triggers on testimonial, recommendation, social proof. |
| [`course-curriculum`](skills/course-curriculum/SKILL.md) | Use to build a Frostig course or workshop curriculum — learning objectives, session sequence, exercises and practice, materials, homework, and measuring learning outcomes. Triggers on course curriculum, syllabus, workshop design. |
| [`lecture-design`](skills/lecture-design/SKILL.md) | Use to design a fully customized Frostig lecture or keynote tailored 100/100 to a specific audience — audience diagnosis, narrative structure, examples, interaction moments, timing, and frontal vs Zoom delivery. Triggers on lecture design, keynote, talk outline, audience diagnosis. |
| [`network-security-training`](skills/network-security-training/SKILL.md) | Use to design and deliver Frostig training in communications, networking, and information security — labs, attack/defense scenarios, and level-appropriate content for technicians, engineers, or managers. Triggers on network training, security training, Information security, TCP/IP, firewall training. |
| [`proposal-pricing`](skills/proposal-pricing/SKILL.md) | Use to write a Frostig proposal and flexible pricing for lectures, courses, training, consulting, or implementation — priced by length, type, location, and audience, with clear terms and pressure-free follow-up. Triggers on proposal, quote, pricing, follow-up. |

<a id="media"></a>

### Media and design — 6 skills

| Skill | Description |
|---|---|
| [`design-no-red`](skills/design-no-red/SKILL.md) | Use for any design for Noam Frostig — post image, banner, cover, logo layout, game or site visual. No red at all, clean and simple, message in the center, client logos untouched, another version without argument when he dislikes it. Trigger on design for Noam, post image, banner, cover, visual design, color palette, he said he does not like it. |
| [`game-launch-video`](skills/game-launch-video/SKILL.md) | Use when making a launch/exposure video for a mobile game going to Google Play or App Store — real gameplay capture in motion, hook in first seconds, voiceover and subtitles, store logo ending, launch post text with store-link placeholder, pronunciation check with the user before final. Trigger on game launch video, store release clip, exposure video, gameplay trailer. |
| [`human-or-ai-images`](skills/human-or-ai-images/SKILL.md) | Use when building an image pack for a human-or-AI guessing game — half real photos from free-license sources with credit and license recorded, half super-realistic AI images on the same subjects, honest explanation per image, compression for app size. Trigger on human or AI images, real vs AI pack, free stock with license, AI-generated realistic photos for game. |
| [`real-asset-promo-media`](skills/real-asset-promo-media/SKILL.md) | Use when creating promo video, post image, story or reel from real assets the user attached — screenshots, logos, photos, app screens or data tables. Trigger on promo media, real screenshot, attached image must be used, logo on transparent background, face likeness, glyph check, narration over music, final frames review. |
| [`sports-promo-video`](skills/sports-promo-video/SKILL.md) | Use when making a sports match promo video or story/reel — verify match and league-table data from source before scripting, judge player face likeness honestly and ask early for better photos, use team colors. Trigger on match promo, fixture video, league table stats, player likeness, team colors. |
| [`tiktok-campaign-pack`](skills/tiktok-campaign-pack/SKILL.md) | Use when packaging a TikTok campaign for handoff or publishing — 7 vertical videos, covers, ready captions with hashtags, weekly posting order, one unified ZIP. Trigger on TikTok campaign pack, seven videos, captions and hashtags ready to post, ZIP for handoff to another agent or person. |

<a id="literary"></a>

### Literary editing and critique — 6 skills

| Skill | Description |
|---|---|
| [`hebrew-book-typesetting`](skills/hebrew-book-typesetting/SKILL.md) | Hebrew book typesetting, RTL, and preparation for screen or print |
| [`hebrew-literary-orthography`](skills/hebrew-literary-orthography/SKILL.md) | Checking spelling, orthography and linguistic consistency in literary Hebrew |
| [`literary-developmental-editing`](skills/literary-developmental-editing/SKILL.md) | Literary and structural editing while preserving the author's voice |
| [`literary-final-proof`](skills/literary-final-proof/SKILL.md) | Final proofreading, continuity and quality control after typesetting |
| [`literary-punctuation-dialogue`](skills/literary-punctuation-dialogue/SKILL.md) | Literary punctuation, dialogue and reading rhythm |
| [`senior-literary-critique`](skills/senior-literary-critique/SKILL.md) | Senior literary critique, reasoned and text-based |

<a id="dev"></a>

### Code and development — 5 skills

| Skill | Description |
|---|---|
| [`api-integration`](skills/api-integration/SKILL.md) | Use when connecting to an external API or webhook: reading API documentation, authentication and API keys, endpoints, error handling, retries, pagination and rate limits, or debugging a failed integration. |
| [`code-review`](skills/code-review/SKILL.md) | Review code or a pull request and report real problems by severity - bugs, security, readability and missing tests. |
| [`git-workflow`](skills/git-workflow/SKILL.md) | Use when working with Git or GitHub: branches, commits, pull requests, merges, rebases, conflicts, releases, reviewing diffs, or preparing changes for approval before pushing. |
| [`systematic-debugging`](skills/systematic-debugging/SKILL.md) | Find the root cause of a bug step by step - reproduce, form hypotheses, test them one at a time, then fix and verify. |
| [`webapp-testing`](skills/webapp-testing/SKILL.md) | Plan and run structured tests for a web page or app, and write clear bug reports with steps to reproduce. |

<a id="video-editing"></a>

### Video editing — 5 skills

| Skill | Description |
|---|---|
| [`audio-cleanup-checklist`](skills/audio-cleanup-checklist/SKILL.md) | Audio cleanup checklist before export. |
| [`export-delivery-spec`](skills/export-delivery-spec/SKILL.md) | Export and delivery spec per platform. |
| [`pacing-and-hook-review`](skills/pacing-and-hook-review/SKILL.md) | Review a video's pacing and opening. |
| [`rough-cut-plan`](skills/rough-cut-plan/SKILL.md) | Plan a rough cut from raw footage or a transcript. |
| [`subtitle-timing-pass`](skills/subtitle-timing-pass/SKILL.md) | Check subtitles for timing, line breaks and punctuation. |

<a id="image-design"></a>

### Image design — 5 skills

| Skill | Description |
|---|---|
| [`brand-social-post`](skills/brand-social-post/SKILL.md) | Compose a specification for a branded social media image. |
| [`infographic-builder`](skills/infographic-builder/SKILL.md) | Turn a dataset into a one-message infographic plan. |
| [`linkedin-carousel`](skills/linkedin-carousel/SKILL.md) | Draft a slide-by-slide specification for a LinkedIn carousel. |
| [`presentation-deck`](skills/presentation-deck/SKILL.md) | Draft a presentation outline with one idea per slide. |
| [`screenshot-annotator`](skills/screenshot-annotator/SKILL.md) | Plan professional annotations for a screenshot, with privacy masking first. |

<a id="guides"></a>

### Professional guides — 5 skills

| Skill | Description |
|---|---|
| [`checklist-template`](skills/checklist-template/SKILL.md) | Turn a guide into a checklist or template. |
| [`concept-explainer`](skills/concept-explainer/SKILL.md) | Explain a complex professional concept simply. |
| [`guide-outline`](skills/guide-outline/SKILL.md) | Plan the outline of a professional how-to guide. |
| [`guide-review`](skills/guide-review/SKILL.md) | Review an existing guide for clarity, completeness and freshness. |
| [`step-by-step-howto`](skills/step-by-step-howto/SKILL.md) | Write clear step-by-step instructions. |

<a id="news"></a>

### News and current affairs — 5 skills

| Skill | Description |
|---|---|
| [`daily-news-brief`](skills/daily-news-brief/SKILL.md) | Build a short daily news brief from sources the user provides. |
| [`event-timeline`](skills/event-timeline/SKILL.md) | Build a dated timeline of a developing story. |
| [`headline-rewrite`](skills/headline-rewrite/SKILL.md) | Rewrite headlines to be accurate and not inflated. |
| [`source-cross-check`](skills/source-cross-check/SKILL.md) | Check a news claim against several independent sources. |
| [`weekly-news-digest`](skills/weekly-news-digest/SKILL.md) | Write a weekly news digest for a professional topic. |

<a id="tasks"></a>

### Task management — 5 skills

| Skill | Description |
|---|---|
| [`decision-log`](skills/decision-log/SKILL.md) | Record project decisions with context, options and rationale. |
| [`inbox-triage`](skills/inbox-triage/SKILL.md) | Classify a list of emails by urgency and suggest next actions. |
| [`meeting-notes`](skills/meeting-notes/SKILL.md) | Summarize meeting notes or a transcript into decisions, action items, owners and due dates. |
| [`sprint-planner`](skills/sprint-planner/SKILL.md) | Break a project into milestones and weekly tasks with dependencies. |
| [`weekly-report`](skills/weekly-report/SKILL.md) | Write a weekly status report in a fixed structure. |

<a id="mail"></a>

### Mail — 5 skills

| Skill | Description |
|---|---|
| [`mail-filter-rules`](skills/mail-filter-rules/SKILL.md) | Design mailbox filter rules. |
| [`mail-followup-tracker`](skills/mail-followup-tracker/SKILL.md) | Track emails waiting for a reply or action. |
| [`mail-reply-draft`](skills/mail-reply-draft/SKILL.md) | Draft a reply for the user to review. |
| [`mail-weekly-cleanup`](skills/mail-weekly-cleanup/SKILL.md) | Weekly mailbox cleanup plan. |
| [`suspicious-mail-check`](skills/suspicious-mail-check/SKILL.md) | Check a suspicious email before acting on it. |

<a id="video-design"></a>

### Video design — 5 skills

| Skill | Description |
|---|---|
| [`short-video-script`](skills/short-video-script/SKILL.md) | Write a script for a short vertical video with hook, points and one CTA. |
| [`storyboard-planner`](skills/storyboard-planner/SKILL.md) | Plan an ordered shot list before a video production. |
| [`subtitle-style`](skills/subtitle-style/SKILL.md) | Split, time and highlight video subtitles from an existing transcript. |
| [`video-edit-brief`](skills/video-edit-brief/SKILL.md) | Write a structured editing brief for a video editor or an editing tool. |
| [`webinar-recap-clip`](skills/webinar-recap-clip/SKILL.md) | Select highlight moments from a webinar transcript as clip candidates. |

<a id="security"></a>

### Information security — 4 skills

| Skill | Description |
|---|---|
| [`account-security-audit`](skills/account-security-audit/SKILL.md) | Audit account security across email, banking, social, cloud and work accounts: connected devices, active sessions, third-party app permissions, recovery options, 2FA status and sharing settings. Use when the user asks to review account safety, check who has access, clean up permissions, find unknown devices, or secure accounts after a scare. |
| [`ai-data-safety`](skills/ai-data-safety/SKILL.md) | Decide what data is safe to put into AI tools and chatbots: secrets, passwords, API keys, customer and employee data, financial and medical records, anonymization, redaction, and choosing approved enterprise AI tools. Use when the user wants to paste a document, spreadsheet, code, contract or customer list into ChatGPT/Claude/Gemini or asks if sharing data with AI is safe. |
| [`password-and-2fa-hygiene`](skills/password-and-2fa-hygiene/SKILL.md) | Set up password hygiene: unique passwords, a password manager, passkeys and two-factor authentication (2FA/MFA), recovery codes and safe code handling. Use when the user asks about weak or reused passwords, choosing a password manager, enabling 2FA, authenticator apps, SMS codes, passkeys, or securing an account after a breach. |
| [`phishing-check`](skills/phishing-check/SKILL.md) | Check a suspicious email, SMS, WhatsApp message, bank alert, delivery notice or link for phishing, scam and fraud signs; verify the sender through an independent channel and decide safe next steps without clicking. Use when the user asks if a message is legit, real, safe, a scam, or whether to click, pay, reply or enter a code. |

<a id="entrepreneurship"></a>

### Entrepreneurship and business — 4 skills

| Skill | Description |
|---|---|
| [`business-idea-validation`](skills/business-idea-validation/SKILL.md) | Validate a business or product idea before building: define the problem, target customer, evidence, riskiest assumptions and a cheap experiment with clear success criteria. Use when the user has a startup idea, new service, product or course and asks if it will work, who will pay, how to test demand, or whether to build it. |
| [`business-model-canvas`](skills/business-model-canvas/SKILL.md) | Build a one-page business model canvas with real numbers: customer segments, value proposition, channels, revenue streams, pricing, costs, key resources, partners and unit economics. Use when the user wants a business plan summary, model canvas, revenue model, pricing structure, break-even check, or to explain how the business makes money. |
| [`pitch-deck-builder`](skills/pitch-deck-builder/SKILL.md) | Build an investor, partner or customer pitch deck: story arc, problem, solution, market size, traction, business model, numbers, team and a clear ask. Use when the user needs a pitch presentation, fundraising deck, partner proposal slides, demo day pitch, or to shorten and sharpen an existing deck. |
| [`pricing-experiment`](skills/pricing-experiment/SKILL.md) | Design and run a controlled pricing experiment: choose price points, segments, duration, success metrics, guardrails and analysis of conversion, revenue and churn. Use when the user wants to raise prices, test a new price, discount, bundle, subscription tier, paywall, or decide what to charge for a product, service or course. |

<a id="hr"></a>

### HR and recruiting — 4 skills

| Skill | Description |
|---|---|
| [`cv-screening`](skills/cv-screening/SKILL.md) | Screen, rank and shortlist CVs or resumes against declared criteria with a reasoned score per candidate, evidence quotes, and a human decision — no discrimination, no automated rejection. Use when reviewing applications for a role, building a shortlist, or comparing candidates fairly. |
| [`employee-onboarding-plan`](skills/employee-onboarding-plan/SKILL.md) | Build a 30/60/90 day employee onboarding plan — pre-boarding checklist, first week schedule, buddy and manager roles, access and equipment, learning goals, milestones and check-in meetings. Use when a new hire starts, a role changes hands, or onboarding is improvised and people get lost. |
| [`interview-kit`](skills/interview-kit/SKILL.md) | Build a structured interview kit for a role — behavioral STAR questions mapped to criteria, a practical work-sample task with a rubric, scoring table, interviewer roles and candidate communication. Use when preparing interviews, hiring panels, or replacing gut-feel interviews with comparable evidence. |
| [`job-description-writer`](skills/job-description-writer/SKILL.md) | Write or rewrite a job description, job posting, vacancy ad or role profile — real must-have requirements, responsibilities, unbiased inclusive language, salary range when provided, work model and how to apply. Use when hiring, opening a position, or fixing a posting that attracts the wrong candidates. |

<a id="personal"></a>

### Personal and home — 4 skills

| Skill | Description |
|---|---|
| [`family-calendar-coordination`](skills/family-calendar-coordination/SKILL.md) | Coordinate a shared family calendar — events, pickups, appointments, reminders and conflict detection. Use when the user asks to schedule family activities, coordinate between household members, set reminders or alerts, resolve calendar clashes, plan a weekly family schedule, or track recurring commitments. |
| [`home-budget`](skills/home-budget/SKILL.md) | Build and track a monthly household budget — income, fixed and variable expenses, savings goals and spending reviews. Use when the user asks for a home or family budget, expense tracking, cutting costs, saving for a goal, reviewing bank or card statements, or checking whether a purchase fits the budget. |
| [`meal-and-grocery-plan`](skills/meal-and-grocery-plan/SKILL.md) | Plan weekly meals and build a grocery shopping list. Use when the user asks what to cook, for a weekly menu, meal prep, a shopping or supermarket list, recipes from ingredients on hand, dietary or budget-friendly meal planning, or reducing food waste. |
| [`trip-planner`](skills/trip-planner/SKILL.md) | Plan a trip end to end — itinerary, budget, flights, hotels, transport and activities. Use when the user asks to plan a vacation, holiday, weekend getaway, honeymoon, family trip or business travel, compare destinations, build a day-by-day route, estimate travel costs, or find flights and lodging within a budget. |

<a id="web"></a>

### Websites and tools — 4 skills

| Skill | Description |
|---|---|
| [`frostig-website`](skills/frostig-website/SKILL.md) | Build, revise or compare the Frostig Knowledge Transfer website. Use for Frostig site copy, layout, client logos, testimonials, call-to-action buttons, preview versions, or deciding whether a new version replaces the live site. |
| [`netlify-deploy`](skills/netlify-deploy/SKILL.md) | Deploy a static site or small web tool to Netlify by manual ZIP deploy. Use for creating a named Netlify site, uploading a deploy ZIP with or without Functions, verifying the public URL, or updating an existing preview site without touching other sites. |
| [`small-web-tool`](skills/small-web-tool/SKILL.md) | Build and ship a small single-purpose web tool end to end. Use for a focused utility page, converter or downloader, verifying it with real input including the downloaded output, hosting it, and writing a personal-voice launch text. |
| [`website-preview-qa`](skills/website-preview-qa/SKILL.md) | Audit a website preview before presenting it for judgment or replacement. Use for systematic click-through QA on desktop and mobile, broken links, dead buttons, hover/tap reveals, forms, downloads, and defect reporting. |

<a id="productivity"></a>

### Productivity, email and calendar — 3 skills

| Skill | Description |
|---|---|
| [`calendar-scheduling`](skills/calendar-scheduling/SKILL.md) | Schedule meetings across people and time zones — find slots, send invites with agenda and prep, protect focus time, handle rescheduling and buffers. Use when asked to book a meeting, coordinate calendars, find a time that works, or plan a week. |
| [`email-inbox-zero`](skills/email-inbox-zero/SKILL.md) | Run a sustainable inbox-zero system — processing routine, folders and labels, reply templates, follow-up tracking and unsubscribe hygiene. Use when asked to organize email, clear a backlog, set up inbox rules, templates, or stop missing follow-ups. Complements inbox-triage, which sorts a single batch. |
| [`meeting-follow-up`](skills/meeting-follow-up/SKILL.md) | Turn meeting outcomes into follow-through — decision recap, action items with owners and due dates, reminder cadence, and tracking until closure. Use after a meeting when asked to send a recap, chase action items, or make sure decisions actually happen. Complements meeting-notes, which summarizes the meeting itself. |

<a id="research"></a>

### Research and analysis — 3 skills

| Skill | Description |
|---|---|
| [`competitor-analysis`](skills/competitor-analysis/SKILL.md) | Use when the user asks for competitor analysis, competitive landscape, benchmarking rivals, comparing offerings, pricing, positioning or messaging, using only public and lawful sources. |
| [`deep-research-report`](skills/deep-research-report/SKILL.md) | Use when the user asks for a deep research report, thorough investigation, literature or market review, evidence synthesis, or a well-sourced answer to a complex question with sources, cross-checking and stated uncertainty. |
| [`fact-check`](skills/fact-check/SKILL.md) | Use when the user asks to fact-check, verify, debunk or confirm a claim, quote, statistic, screenshot, forwarded message or viral post, and wants a reasoned verdict from the original source and context. |

<a id="customer-service"></a>

### Customer service — 3 skills

| Skill | Description |
|---|---|
| [`complaint-handling`](skills/complaint-handling/SKILL.md) | Handle customer complaints and retain unhappy customers — de-escalation, root cause, fair remedy and follow-up. Use when the user faces an angry customer, a formal complaint, a bad review, a refund or compensation demand, churn risk, or needs a complaint response and retention plan. |
| [`customer-support-reply`](skills/customer-support-reply/SKILL.md) | Draft and send customer support replies with empathy, a clear solution and proper escalation. Use when the user asks to answer a customer, reply to a support ticket, email or chat, handle a question or problem, write a helpdesk response, or decide when to escalate a case. |
| [`support-faq-from-tickets`](skills/support-faq-from-tickets/SKILL.md) | Turn recurring support tickets into an FAQ, help-center articles and reply macros. Use when the user asks to analyze support tickets, find common questions, write FAQ content, create canned responses or macros, reduce repetitive support load, or build a knowledge base from past cases. |

<a id="legal"></a>

### Legal and contracts — 3 skills

| Skill | Description |
|---|---|
| [`contract-review-assistant`](skills/contract-review-assistant/SKILL.md) | Practical contract review workflow — extract parties, payment, deadlines, renewal and exit terms into a dates table, flag risk clauses with severity, draft negotiation points and a lawyer handoff brief. Complements contract-review (plain-language reading); use when a contract must be acted on, negotiated, tracked or escalated, not just understood. |
| [`nda-and-terms-drafter`](skills/nda-and-terms-drafter/SKILL.md) | Draft an NDA (non-disclosure / confidentiality agreement) or website/app terms of use from a template, filling parties, scope, duration and exceptions, and marking every open decision point instead of guessing. Use when a confidentiality agreement or terms document is needed before sharing information or launching a service. |
| [`privacy-policy-writer`](skills/privacy-policy-writer/SKILL.md) | Write or update a privacy policy for a website or app based on data actually collected — forms, accounts, analytics, cookies, ads, payments and third-party processors — with retention, user rights and contact. Use before launch, when adding a feature or SDK that collects data, or when a store or regulator requires an accurate policy. |

<a id="product"></a>

### Product and sales — 3 skills

| Skill | Description |
|---|---|
| [`goodraise-ui-ux`](skills/goodraise-ui-ux/SKILL.md) | Work on GoodRaise UI/UX and interface layer for nonprofit fundraising campaigns. Use for campaign builder flows, ambassador/rewards/donation campaign types, analytics screens, status reports, and interface fixes pushed for review. |
| [`nonprofit-fundraising-campaign`](skills/nonprofit-fundraising-campaign/SKILL.md) | Use when planning or running a nonprofit fundraising campaign — ambassadors, rewards and perks, a donation page, personalization per donor or ambassador, data tracking and analytics, direct payment to the nonprofit with a receipt, and transparent costs. Triggers on fundraising campaign. |
| [`nonprofit-sales-materials`](skills/nonprofit-sales-materials/SKILL.md) | Create sales materials for a nonprofit fundraising product, such as a sales deck, one-pager for an association, or promo video. Use when building a presentation around a core message, a hand-off page, or a video with real app screenshots. |

<a id="operations"></a>

### Operations and projects — 3 skills

| Skill | Description |
|---|---|
| [`project-plan`](skills/project-plan/SKILL.md) | Use when building a project plan, roadmap, delivery timeline, milestones, owners, risks and dependencies, or setting up weekly status reporting for a project or initiative. |
| [`risk-register`](skills/risk-register/SKILL.md) | Build or update a project or organization risk register — identify risks, score likelihood and impact, assign owners, mitigation and contingency plans, triggers and review dates. Use when asked about project risks, risk assessment, what could go wrong, mitigation plan, or risk review. |
| [`sop-writer`](skills/sop-writer/SKILL.md) | Write a standard operating procedure (SOP) people will actually read and follow — purpose, scope, step-by-step instructions, roles, exceptions, and checklists. Use when asked to document a process, write a procedure, work instructions, onboarding guide, or turn tribal knowledge into a written workflow. |

<a id="education"></a>

### Education and training — 2 skills

| Skill | Description |
|---|---|
| [`lesson-plan`](skills/lesson-plan/SKILL.md) | Design a lesson plan with measurable learning objectives, opening hook, explanation, guided and independent practice, checks for understanding, differentiation and timing. Use when asked to plan a lesson, class, workshop session, training module, or teach a topic to a specific audience. |
| [`quiz-and-assessment-builder`](skills/quiz-and-assessment-builder/SKILL.md) | Build fair quizzes, tests and assessments with a blueprint, varied question types, answer key, scoring rubric and difficulty balance aligned to learning objectives. Use when asked to write exam questions, a quiz, multiple choice test, grading rubric, or evaluate learners fairly. |

<a id="sales"></a>

### Sales and customers — 1 skill

| Skill | Description |
|---|---|
| [`crm-pipeline-hygiene`](skills/crm-pipeline-hygiene/SKILL.md) | Keep a sales CRM pipeline clean and follow up leads without spam — stages, next steps, stale deals, deduplication and forecasts. Use when the user asks to clean a CRM, manage a sales pipeline, prioritize leads, plan follow-ups, review open deals, or prepare a sales forecast. |

<a id="music"></a>

### Music — 1 skill

| Skill | Description |
|---|---|
| [`nfaztic-music-release`](skills/nfaztic-music-release/SKILL.md) | Use when releasing an NFaztic electronic music track — single, EP or album cover art, metadata, distributor upload, streaming release date, pre-save, and launch exposure content for socials. Triggers on track release, pre-save. |

## Agent catalog by topic

### Marketing and social — 6 agents

| Agent | Skills | Agents |
|---|---|
| [`facebook-copywriter`](agents/facebook-copywriter.md) | Write Facebook posts in the brand's voice with a clear call to action. |
| [`instagram-content-creator`](agents/instagram-content-creator.md) | Create Instagram ideas, captions, Reels scripts and carousels. |
| [`linkedin-copywriter`](agents/linkedin-copywriter.md) | Write professional LinkedIn posts with a sharp opening and no filler. |
| [`marketing-manager`](agents/marketing-manager.md) | Plan marketing: audience, messages, channels, calendar and measurement. |
| [`sales-manager`](agents/sales-manager.md) | Manage the sales pipeline: leads, follow-ups, proposals and forecast. |
| [`social-media-manager`](agents/social-media-manager.md) | Plan and manage social channels: content calendar, responses and performance review. |

### Operations and projects — 4 agents

| Agent | Skills | Agents |
|---|---|
| [`bookkeeping-manager`](agents/bookkeeping-manager.md) | Organize expenses, invoices and reconciliations and prepare material for the accountant. |
| [`customer-service-manager`](agents/customer-service-manager.md) | Manage customer inquiries: triage, reply drafts and a knowledge base of common answers. |
| [`office-manager`](agents/office-manager.md) | Run the daily operations of a small office: calendar, tasks, documents and follow-ups. |
| [`project-manager`](agents/project-manager.md) | Project manager for planning, risks, sprints and reports |

### Quality and review — 3 agents

| Agent | Skills | Agents |
|---|---|
| [`code-reviewer`](agents/code-reviewer.md) | Review code changes for bugs, security risks and missing tests, and return findings by severity with a concrete fix for each. |
| [`elisha-the-doubter`](agents/elisha-the-doubter.md) | Challenges your thinking before a decision, exposes hidden assumptions, asks tough questions and exhausts the discussion, then ends with a clear, useful conclusion. |
| [`quality-reviewer`](agents/quality-reviewer.md) | Check another agent's output against the brief and the sources, and report what is correct, what is wrong and what is unsupported. |

### Games and stores — 2 agents

| Agent | Skills | Agents |
|---|---|
| [`game-studio-agent`](agents/game-studio-agent.md) | Builds store games end to end, from idea to a review-ready build |
| [`play-store-publisher`](agents/play-store-publisher.md) | App store owner: store listings, declarations, review and daily status tracking |

### Lectures, courses and consulting — 1 agent

| Agent | Skills | Agents |
|---|---|
| [`ai-lecturer-assistant`](agents/ai-lecturer-assistant.md) | AI lecturer and consultant assistant: tailored lectures, courses, training and price quotes |

### Design — 1 agent

| Agent | Skills | Agents |
|---|---|
| [`brand-book-designer`](agents/brand-book-designer.md) | Builds a positioned, complete Hebrew brand book, from strategy to handover, with a dedicated design skill set. |

### Data and Excel — 1 agent

| Agent | Skills | Agents |
|---|---|
| [`data-analyst`](agents/data-analyst.md) | Data analyst for insights, surveys, Excel and dashboards |

### Education and training — 1 agent

| Agent | Skills | Agents |
|---|---|
| [`educator`](agents/educator.md) | Educator and instructor for lessons, exams and learning plans |

### Content and social — 1 agent

| Agent | Skills | Agents |
|---|---|
| [`hebrew-literary-editor`](agents/hebrew-literary-editor.md) | Hebrew literary editor combining editing, spelling and orthography, punctuation, senior literary critique, typesetting and proofreading, while preserving the author's voice. |

### HR and recruiting — 1 agent

| Agent | Skills | Agents |
|---|---|
| [`hr-recruiter`](agents/hr-recruiter.md) | Recruiter for a small business — job descriptions, CV screening, interview kits and employee onboarding. |

### Legal and contracts — 1 agent

| Agent | Skills | Agents |
|---|---|
| [`legal-assistant`](agents/legal-assistant.md) | Legal assistant who prepares and flags — contract review, NDAs, terms of use and privacy policies. Not a lawyer. |

### Music — 1 agent

| Agent | Skills | Agents |
|---|---|
| [`music-release-manager`](agents/music-release-manager.md) | Electronic music release manager: distribution, rhythm game and promotional content |

### Product and sales — 1 agent

| Agent | Skills | Agents |
|---|---|
| [`nonprofit-campaign-manager`](agents/nonprofit-campaign-manager.md) | Fundraising campaign manager for a nonprofit, from planning to data tracking and decisions |

### Agent orchestration — 1 agent

| Agent | Skills | Agents |
|---|---|
| [`orchestrator-planner`](agents/orchestrator-planner.md) | Break a large task into steps, assign each step to the right agent or person, and combine the results into one answer. |

### Personal and home — 1 agent

| Agent | Skills | Agents |
|---|---|
| [`personal-assistant`](agents/personal-assistant.md) | Personal assistant for managing your day, family, travel and shopping |

### Media and design — 1 agent

| Agent | Skills | Agents |
|---|---|
| [`promo-media-producer`](agents/promo-media-producer.md) | Produces promo videos and promotional content from real assets only |

### Research and analysis — 1 agent

| Agent | Skills | Agents |
|---|---|
| [`research-and-news-assistant`](agents/research-and-news-assistant.md) | Research topics and follow current events: gather sources, verify claims and summarize with citations. |

### Information security — 1 agent

| Agent | Skills | Agents |
|---|---|
| [`security-analyst`](agents/security-analyst.md) | Defensive security analyst — phishing checks, passwords and 2FA, account audits and AI data safety. |

### Entrepreneurship and business — 1 agent

| Agent | Skills | Agents |
|---|---|
| [`startup-advisor`](agents/startup-advisor.md) | Startup advisor — idea validation, business model, investor deck and pricing experiments. |

---

## About

**Frostig Skills** — 175 skills and 30 agents in the open Agent Skills format, by Noam Frostig, Frostig Knowledge Transfer.
Combines the frostig.co.il skills and agents libraries with skills distilled from real production work, covering every area of working with AI: writing, research, code, data, marketing, sales, operations, finance, legal, HR, education, design and media, productivity, security, customer service, entrepreneurship, personal life, and store games.
Install: copy from `skills/` into your agent's skills directory and from `agents/` into its agents directory, or paste any file into a chat agent. Machine index: `adapters/index.json`.
