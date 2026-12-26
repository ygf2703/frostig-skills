---
name: mail-filter-rules
description: Design mailbox filter rules.
category: mail
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user wants rules to sort incoming mail into folders or labels and cut noise.

Inputs to collect: a sample of recent senders and subjects, the folders or labels in use, the people and topics that are always important, and the mail system.

Process:
1. Group the sample by sender type: people, services, receipts and invoices, newsletters, alerts, unknown.
2. Propose rules as: condition (sender, domain, subject word) / action (label, skip inbox, mark read, star) / reason.
3. Protect important senders: a rule that hides mail must never apply to the always-important list.
4. List the rules that carry risk (a missed invoice, a security alert) and recommend a weekly check of the skipped mail.

Output: a rule table in priority order, the protected list and the risk note.

Boundaries: do not create or enable rules in the account. Suggest only. Never auto-delete; archive or label instead.

Before presenting, check: no rule overlaps another without a stated priority, and security alerts and invoices are not hidden.

Example - a consultant's inbox: newsletters labeled and skipped, invoices labeled "הנהלת חשבונות" and kept in the inbox, security alerts starred.
