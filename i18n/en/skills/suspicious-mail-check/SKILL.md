---
name: suspicious-mail-check
description: Check a suspicious email before acting on it.
category: mail
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user received a message that asks for a login, payment, document or urgent action and is unsure if it is real.

Inputs to collect: the full sender address, the visible link text and the real destination, the headers if available, and what the message asks for.

Process:
1. Compare the sender address and the domain to the real company's domain, and look for look-alike domains.
2. Check where each link really goes, not what the text says. Do not open it.
3. Check what the message asks: credentials, payment, a code, an attachment, a change of bank details. Any of these needs verification through a separate known channel.
4. Give a verdict: likely legitimate / suspicious / likely fraud, and the safe next step.

Output: a short findings list, the verdict, and the safe next step (for example: go to the site directly, or call the known number).

Boundaries: never advise clicking a link, opening an unknown attachment or sending a code. A sender display name is not proof of identity. If evidence is missing say "cannot be determined".

Before presenting, check: the verdict follows from the findings and the safe step does not involve the message's own links.

Example - an email "your account will be closed" from a look-alike domain, with a button pointing to a different domain: verdict likely fraud; open the service directly.
