---
name: account-security-audit
description: "Audit account security across email, banking, social, cloud and work accounts: connected devices, active sessions, third-party app permissions, recovery options, 2FA status and sharing settings. Use when the user asks to review account safety, check who has access, clean up permissions, find unknown devices, or secure accounts after a scare."
category: security
---

# Account Security Audit

## When to Use
- Periodic review of core accounts: email, bank, cloud, social networks, work.
- Suspicion of unauthorized access, a new-device alert or unfamiliar activity.
- After replacing a phone/computer, an employee leaving or the end of a collaboration.
- Before connecting a new service or granting permission to an external app.
- When the user does not know who has access to what.

## Before Starting
- List accounts by sensitivity; start with the primary email, which is the recovery key.
- Do not ask for passwords or codes; the user signs in themselves and reports what they see.
- Define the scope: which accounts are checked now and which later.
- Keep a findings log without secrets: account, finding, action, status.

## Steps
1. For each account: check that two-factor authentication is active and what type it is; if missing — enable it per the passwords skill.
2. Check connected devices and active sessions; an unknown device — disconnect immediately.
3. Check third-party apps and OAuth permissions; remove what is not in use.
4. Check recovery details: up-to-date email and phone, recovery codes stored safely.
5. Check email forwarding rules/filters — hidden forwarding is a classic sign of a breach.
6. Check sharing: files, folders, calendars and documents shared "to anyone with the link".
7. Check admin/owner permissions in business accounts; remove whoever no longer needs them.
8. Check security alerts and sign-in history: unusual locations and times.
9. Rank findings: critical (unauthorized access), important (no 2FA), maintenance (old permission).
10. Handle critical items immediately: disconnect sessions, change password, enable 2FA, assess damage.
11. Set a date for the next audit and a follow-up list for what was deferred.
12. Summarize in a short table: account, status, actions taken, what remains open.

## Iron Rules
- Approval before an external action: disconnecting a device, removing a permission or changing a setting — only with the user's approval.
- Do not touch an account that is not the user's or that they have no permission to check.
- No bluffing: a finding that was not checked is marked "not checked", not "OK".
- Check before delivery: after a disconnect/removal, verify the change was actually saved.
- No secrets in the log: do not record passwords, codes or recovery links.
- Suspected active breach comes first: stop the audit and handle the incident.
- Do not delete evidence before documenting it if a criminal act is suspected.

## What Counts as Done
- [ ] Every account in scope was checked: 2FA, devices, permissions, recovery, sharing.
- [ ] Unknown devices and permissions were disconnected/removed or flagged for a decision.
- [ ] Findings are ranked with an owner and a handling date.
- [ ] Changes were verified in the settings after being made.
- [ ] A repeat audit date was set.
- [ ] Closing report: what was done, what was not checked/not changed, and how it was verified.

## Pitfalls
- Checking social networks and forgetting the primary email — it controls recovery of everything.
- Removing an app permission that breaks an active business integration; check first.
- Disconnecting the user's own device and locking them out.
- Ignoring email forwarding rules and changed signatures/templates.
- "Anyone with the link" sharing on a sensitive document long forgotten.
- A one-time audit with no follow-up; permissions accumulate again.
- Marking "secure" based on a feeling instead of actually checking the settings.

## Closing Report Template
- Done: what was checked and what was decided.
- Not sent/not changed: what remains for the user's decision.
- Verified by: the source, the check or the repeat account review.
