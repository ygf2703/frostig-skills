---
name: build-html5-game
description: Build a single-file Hebrew RTL HTML5 game with a level trail, chapters, modes, achievements, coins, and headless verification. Use when creating or extending a Frostig browser/mobile game, prototyping a game loop, or preparing a game for WebView packaging.
category: games
---
# Building a Single-File HTML5 Game

## When to Use
- When Noam asks for a new game, new levels, a game mode or an upgrade to an existing game.
- When a live preview is needed for feedback before store packaging — first play, then package.
- When the game is meant for Android WebView wrapping, and therefore must work with no server and no network dependencies.

## Structure Principle
- A single `index.html` file: HTML, CSS and JavaScript in the same file.
- No external libraries and no network calls for the game's core.
- Real assets that were attached (music, logo, images) are the material itself — do not replace them with generated graphics.
- If an asset is missing or weak, say so upfront and ask for better material. Do not bluff a substitute.
- Full Hebrew, `dir="rtl"`, a readable system font, numbers and timers in pinpoint LTR when needed.

## Steps
1. Define the loop in one sentence: what the player does, what wins, what loses, what they get.
2. Sketch the progression structure: a winding level trail, chapters/worlds, a boss every few levels.
3. Set a numeric difficulty curve in advance (reaction time, round length, number of items) from easy to hard.
4. Build screens: home, trail, game, result, achievements, settings. One clear navigation, no dead ends.
5. Add complementary modes only after the core works: quick game, daily challenge, duel.
6. Save progress in `localStorage` with a version key, so an update does not wipe players.
7. Coins: earned in the game, spent on a hint/continue/cosmetics. No economy that pushes toward ads.
8. Achievements: 10–15, measurable, some early for encouragement and some rare. A short toast, not blocking gameplay.
9. Sound and vibration: procedural WebAudio and `navigator.vibrate`, with a mute button that is saved.
10. Mobile first: large touch targets, correct `viewport`, prevent scrolling/zoom during play, test at narrow width.
11. Clean, simple design, the message at the center. No red in designs — except client logos as they are.
12. Prepare hooks for ads and a leaderboard, but the game must work fully without them.

## Content and Difficulty
- Every level is checked to be solvable in the time allotted to it, not just to "look reasonable".
- Too short a timer kills the fun: calibrate against a real player, not the developer.
- Repeated content is marked and recycled wisely; if the pool is small, say so explicitly.
- The artist's/brand's name, logo and music stay as Noam set them, with no "improvements" of your own.

## Headless Testing Before Delivery
- Run automated tests (e.g. Playwright) on the file itself, not on a copy.
- Cover: loading with no console errors, starting a level, winning, losing, saving progress.
- Cover: opening a locked level is forbidden, an achievement unlocks once, coins never drop below zero.
- Cover: the daily challenge changes by date, and quick mode does not change trail progress.
- Screenshot screens at mobile width and check by eye: overlaps, clipped text, buttons off-screen.
- What was not tested on a real device (pace feel, sound, vibration) — state as unverified in the report.

## Iron Rules
- End-to-end testing before delivery: do not hand over "ready for testing" without having played it yourself.
- No bluffing: if something does not work or is missing, say so upfront and ask for what is missing.
- Publishing a live preview or sending it out — only after Noam's specific approval.
- After 17:00, anything non-urgent is deferred to tomorrow.
- Closing report: what was done, what was not sent, how it was verified.

## What Counts as Done (Verification)
- The file loads cleanly, all screens are reachable, and a level can be completed from start to finish.
- Progress, coins and achievements survive a page refresh.
- All headless tests pass, and the result is attached to the report in numbers.
- Noam played the preview and gave feedback, or it is stated explicitly that feedback is still pending.

## Pitfalls
- A pretty level trail that is not readable: the player does not understand what is open and what is locked.
- Difficulty that jumps sharply mid-chapter and causes abandonment.
- Saving without a version: a structure update breaks existing players' progress.
- A network or external-font dependency that breaks inside a WebView with no connection.
- Heavy animations that slow down weak devices — test performance, not just beauty.
- Adding modes before the core loop is fun; another mode does not save a boring core.
