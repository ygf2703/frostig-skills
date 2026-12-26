---
name: goodraise-ui-ux
description: Work on GoodRaise UI/UX and interface layer for nonprofit fundraising campaigns. Use for campaign builder flows, ambassador/rewards/donation campaign types, analytics screens, status reports, and interface fixes pushed for review.
category: product
---
# GoodRaise — UI/UX and Interface Layer

## When to use
- When working on the GoodRaise interface: campaign builder, control and analytics screens, donor page, or UI/UX fixes.
- When a product review, status report, or interface improvement suggestions are needed.
- When touching the differences between campaign types or payment and trust wording in the interface.

## What the product is and what the message is
- GoodRaise is a smart system for managing nonprofit fundraising campaigns, built by Noam and Ran.
- The core message: all campaign management in one place, in front of the campaign manager's eyes — from design through personalization and data tracking to analytical decision support, with operational support if needed.
- Three campaign types: ambassadors, rewards and a donation page. The manager chooses a type, and the values and analytics change accordingly. The outputs and analytics of ambassadors and rewards differ from each other, and the connection between the types needs to be checked, not assumed.
- The type is chosen in the builder and locked after a draft is created; there is no switching between types. The ambassador side is distinguished by ambassador attribution, ranking, groups, prizes and ambassador analytics with no rewards metrics.

## Division of work
- Ran is on the backend and will connect the platform to AWS when it is ready. Noam and Lehav are on UI/UX and the interface layer.
- Do not build or promise a backend layer (donors, receipts, permissions, password reset) within interface work; mark a backend dependency explicitly.
- Data that does not come from the backend is not invented in the interface. Show an empty state or "not enough data" instead of an invented number.

## Steps
1. Read the current product state before changing anything: what is live, what is disabled, what awaits the backend. A database disabled against the app produces contradictory statuses and local saving — these are not necessarily product defects, and are not reported as such without checking with Noam.
2. Read-only review when that is the request: no creating, editing, publishing or paying. Temporary access details are kept in secure storage only; a password sent in chat is not used, and replacing it is recommended.
3. Every interface change derives from the core message: does the campaign manager see and manage everything in one place, in front of their eyes, inside their campaign?
4. Check each campaign type separately: fields, KPIs, analytics and edge states (a reward that ran out, a campaign that ended, too few donations for a health score).
5. Payment and trust wording: secure payment directly to the nonprofit, in generic wording with no provider name, unless Noam has approved a provider that is actually connected. Do not invent a payment connection that does not exist, and do not show a provider logo as proof of a connection.
6. Trust fields (Section 46, fees, cancellation) are shown when they are filled with data, not as an empty promise. A pricing model with no invented numbers.
7. Check mobile: table overflow, long forms, and an accessible action button. Fix, then check again on the same screen.
8. Push to main only within the scope Noam approved. After a push: the build passes, and live verification of what can be verified live; what was verified in code only is marked as such.
9. Report only within the scope Noam asked for: when he asks for a current-status report only — without stating what was done, without expansions. When he narrows it to "only our part" — only our part.

## Iron rules
- No bluffing about connections: a payment connection, backend or live data that was not verified — say it was not verified.
- A real campaign example is presented in exact wording: if the campaign did not run on GoodRaise, do not claim it ran on it.
- Specific approval before sending, publishing or pushing beyond the approved scope.
- Check before handover: a fixed screen is checked again, including mobile and the empty state.
- No red in designs, except existing logos that are not touched.

## What counts as done (verification)
- The change is visible in the interface, in the three relevant campaign types, or it is stated where it was not checked.
- No payment provider name or unapproved connection claim; the wording is generic and secure-direct-to-the-nonprofit.
- The build passes; live verification was done for what is possible, and the rest is marked "verified in code only".
- A closure report within the scope Noam asked for: what was done, what was not sent, how it was verified — or a current-status report only, if that is what he asked for.

## Traps
- Reporting a product bug that is actually a disabled database or a campaign Noam has not closed yet.
- Showing rewards analytics in an ambassador campaign or vice versa.
- Leaving an old payment provider name on one screen after removing it from others — scan all surfaces.
- Promising live verification of the rewards side without a live rewards campaign; it depends on a first client with a rewards list.
- Expanding a report beyond the scope Noam narrowed it to.

## Checklist for every interface change
- [ ] The current state has been read: what is live, what is disabled, what awaits the backend.
- [ ] The change serves the core message: everything in one place in front of the manager's eyes.
- [ ] Checked in an ambassador campaign: attribution, ranking, groups, prizes, analytics.
- [ ] Checked in a rewards campaign: rewards list, a reward that ran out, revenue from rewards.
- [ ] Checked on a donation page: amounts, trust, a generic and secure payment step.
- [ ] Empty state checked: no campaigns, a campaign that ended, few donations.
- [ ] The health score shows "not enough data" when there is no basis, not an invented number.
- [ ] Section 46, fees and cancellation fields are shown only when filled.
- [ ] Mobile checked: tables do not overflow, the form is usable, the button is accessible.
- [ ] No payment provider name or unapproved connection claim on any screen.
- [ ] No red in the design, except existing logos.
- [ ] The build passes; what was verified live and what only in code are separated in the report.
- [ ] The report is within the scope Noam asked for only, with no expansions.

## Status wording
- Correct: "Verified in code and build; live verification awaits a first client's rewards campaign."
- Incorrect: "The rewards side works" when it was not checked on a live campaign.
- Correct: "The data does not come from the backend, so the label is not shown."
- Incorrect: inventing a value in the interface so the screen looks full.
