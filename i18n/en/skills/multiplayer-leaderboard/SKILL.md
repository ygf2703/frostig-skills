---
name: multiplayer-leaderboard
description: Add no-login multiplayer and leaderboards to a Frostig game — nickname identity, Netlify Functions plus Blobs backend, weekly and all-time global boards, friend challenge links, and silent network failure. Use when adding scores, rankings, or challenge-a-friend features without accounts.
category: games
---
# No-Login Multiplayer and Leaderboard

## When to use
- When adding a global leaderboard, a friend challenge or score comparison to a game.
- When competition is needed without accounts, without passwords and without entry friction.
- When the game lives as a single file and needs a small, cheap server behind it.

## Principles
- No login: the player picks a nickname once, and it is saved on the device.
- The game is complete and works offline; the network adds competition, it does not block play.
- Silent network failure: no errors, no eternal spinner, no loss of progress.
- Collect the minimum data: nickname and score. No email, no real name, no location.

## Steps
1. Define what is ranked: score, time, highest level or streak — one clear measure per board.
2. Build a small server on Netlify Functions with storage in Netlify Blobs.
3. A score-submission endpoint: nickname, score, timestamp, and game ID.
4. A board-reading endpoint: weekly leaders and all-time leaders.
5. The week resets by a fixed calendar week, and all-time is kept separately.
6. Server-side validation: reasonable score bounds, nickname length, basic offensive-language filtering.
7. Simple rate limiting against flooding, without punishing a normal player.
8. In the game: a one-time nickname screen, with an option to change the nickname in settings.
9. Submit the score only at the end of a round, in the background, without stopping the results screen.
10. Show the board with the player's row and position highlighted, even if they are not in the top ten.
11. Friend challenge: a link that encodes a score/challenge levels, opening straight into play against the target.
12. At the end of a challenge, show a clear comparison: yours versus your friend's, and a rematch button.

## Nickname and identity
- A free nickname with length and character limits, saved locally and changeable.
- No password and no account recovery — explain this simply if asked.
- The same nickname can appear for several players; that is acceptable in a light game.
- Do not show a device ID or personal data on the public board.

## Silent network failure
- A failed submission is saved to a local queue and sent again at the next opportunity.
- A board that does not load shows the last saved board, or a short calm message.
- A short timeout for every request; the game never waits for the network to continue.
- Test explicitly: airplane mode, server down, malformed response.

## Privacy and declarations
- Nickname and scores are collected data — update the privacy policy and Data safety.
- The update goes in the same version as the feature, not "later".
- Do not add tracking, analytics or identifiers without Noam's specific approval.

## Iron rules
- End-to-end check before handover: submission, reading, weekly reset, friend challenge.
- No bluffing: if the server was not tested live, say so explicitly.
- Publishing to a live server or changing the data structure — only with Noam's specific approval.
- No red in the board and challenge design, except client logos as they are.
- After 17:00, anything not urgent is deferred to tomorrow.
- Closure report: what was done, what was not sent, how it was verified.

## What counts as done (verification)
- A score is submitted and appears on the weekly board and the all-time board.
- A challenge link opens on another device and shows the friend's target correctly.
- Without a network the game works, and the score is sent when the network returns.
- An outlier score or an offensive nickname is rejected server-side.
- The privacy policy and Data safety are updated for the feature.

## Traps
- Full trust in the client: fake scores flood the board on day one.
- A weekly reset by device clock instead of a uniform server time.
- A board that shows only the top ten and the player cannot find themselves — motivation dies.
- A long challenge link, or one that breaks when copied to WhatsApp.
- A network error that blocks the results screen or erases progress.
- Collecting data beyond nickname and score without a matching declaration.
