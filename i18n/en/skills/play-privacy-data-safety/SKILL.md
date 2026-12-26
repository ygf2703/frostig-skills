---
name: play-privacy-data-safety
description: Write and maintain a privacy policy and Google Play Data safety declarations for a Frostig game, covering advertising ID, nickname and scores, Netlify hosting, and updating declarations in the same release as a feature. Use when preparing store submission, adding ads or leaderboards, or auditing data collection.
category: games
---
# Privacy Policy and Data Safety

## When to Use
- Before a first submission to Google Play, when a public policy URL is required.
- In every version that adds ads, a leaderboard, analytics or any data collection.
- When checking that the store declarations match what the app actually does.

## Core Principle
- The declaration describes reality, not intent. First check what is collected, then write.
- A policy and Data safety update goes in the same version as the feature that requires it.
- If you are not sure what an SDK collects — check official documentation. Do not guess and do not bluff.

## Data Mapping Before Writing
1. List every data source: the game itself, the ads SDK, the scores server, local storage.
2. For each source: what data, why, whether it leaves the device, to whom, and how long it is kept.
3. Advertising ID: collected by the ads SDK for advertising and measurement — declare it.
4. Nickname and scores: sent to the leaderboard server and displayed publicly — declare them.
5. Local-only progress, coins and achievements: do not leave the device; state that.
6. Check permissions in the manifest; a permission that is not needed is removed, not explained.

## Writing the Policy
- A simple public page, in Hebrew and English, accessible with no sign-in.
- Hosted on Netlify as a separate static site for each game, with a stable URL that does not change.
- Clear structure: who we are, what is collected, why, sharing with third parties, retention, rights, contact.
- Relevant supplier names (ads, hosting) with no account IDs and no keys.
- A last-updated date at the top of the page, updated with every material change.
- Plain human language, not copied legal text that does not match the game.

## Filling in Data Safety in the Console
1. Answer according to the mapping: collection, sharing, purpose, required or optional, encryption in transit.
2. Advertising ID is marked as collected and shared for advertising purposes, as the SDK actually does.
3. Nickname and scores are marked as in-game activity/user content, if the leaderboard is active in the version.
4. Data deletion request: a clear contact route, and real handling of requests that arrive.
5. Compare the form to the written policy line by line; a contradiction is a bug.
6. Keep a screenshot or record of the declarations submitted with each version.

## Timing with Versions
- A new feature that collects data does not go out without an updated policy and form in the same submission.
- Removing a feature also updates declarations; do not leave collection that no longer exists.
- Changing the ads SDK requires re-checking the mapping, even if the code did not change.
- Before submitting for review, go through a checklist: policy live, link valid, form matching.

## Iron Rules
- No bluffing in declarations: what was not verified is not declared, and what is collected is not hidden.
- End-to-end check before delivery: the link opens publicly, with no sign-in, on mobile and computer.
- Publishing a new policy or changing declarations — with Noam's specific approval.
- No unnecessary personal details in the policy: business contact details only.
- After 17:00, anything non-urgent is deferred to tomorrow.
- Closing report: what was done, what was not sent, how it was verified.

## What Counts as Done (Verification)
- The policy URL is live and public, in Hebrew and English, with a correct update date.
- The mapping covers ads, nickname and scores, and every SDK in the package.
- The Data safety form matches the policy and the mapping, with no contradictions.
- The link in the console and on the store page points to the correct URL for the correct game.

## Pitfalls
- Declaring "nothing is collected" when there is an ads SDK with an advertising ID.
- One game's policy linked to another game with different features.
- Updating a feature in one version and the declarations "in the next version" — a gap that invites rejection.
- A policy link that requires sign-in or breaks after a hosting change.
- Promising deletion or non-sharing that the system does not actually uphold.
- Copying a generic policy with clauses about data the game does not collect at all.
