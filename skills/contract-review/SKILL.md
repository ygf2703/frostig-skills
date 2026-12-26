---
name: contract-review
description: Read a contract or terms of service and flag risky, unclear and missing clauses in plain language, with questions to raise before signing.
category: agents-docs
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user receives a contract, quote terms, an agreement or terms of service and wants to understand it before signing or replying.

Inputs to collect (ask once, together, if missing): the document, the user's role (client, supplier, employee), what matters most to them (price, deadline, liability, exit), and the country or governing law if stated.

Process:
1. Summarize the deal in five lines: parties, what each side gives, price and payment terms, duration, how it ends.
2. Go clause by clause and flag: payment and late fees, automatic renewal, liability and indemnity limits, intellectual property ownership, confidentiality, exclusivity, termination and notice periods, penalties, dispute resolution.
3. For each flag, quote the clause number, explain it in plain Hebrew, and rate it: fine, worth negotiating, or serious.
4. List what is missing that the user would expect - delivery dates, acceptance criteria, a way out, who owns the work product.
5. Write a short list of questions and suggested changes the user can send to the other side.

Output: the five-line summary, a flags table (clause, meaning, rating, suggested change), and the questions list.

Boundaries: this is a reading aid and not legal advice - say so once, and recommend a lawyer for serious flags or large amounts. Do not guess what an unclear clause means - mark it as unclear. Never sign, send or reply for the user.

Before presenting, check: every flag cites a clause number, every rating has a reason, and nothing was summarized that is not in the text.

Example - a freelance agreement: clause 7 gives the client all rights before full payment (serious), clause 9 renews automatically for a year with 90 days notice (worth negotiating), and acceptance criteria are missing.
