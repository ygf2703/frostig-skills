---
name: rhythm-game-from-tracks
description: Use when building or extending a rhythm game from an artist's own tracks — grouping tracks into worlds by a shared theme, difficulty, speed and length levels, a branching path with challenge and relief routes, and showing the track name at level end. Triggers on rhythm game, משחק קצב, עולמות, רמות קושי, שביל, טראקים למשחק.
category: games
---
# A Rhythm Game from the Artist's Tracks

## When to use
- Building a rhythm game where each level is a real track by the artist.
- Adding tracks, worlds or levels to an existing rhythm game.
- Balancing difficulty, speed and level length after playtesting.
- Planning a progress path with challenge and relief branches.

## The worlds principle
- A world groups tracks by a clear common denominator: atmosphere, energy or theme.
- The common denominator is stated in the world's name and its visual, not just in an internal list.
- Inside a world there is a rising order: an accessible opening, a warming middle, a peak ending.
- A track that does not fit any world waits for its own world; do not force it in.
- The number of tracks in a world is fixed and known in advance, so the path is readable.

## Steps
1. List all the available tracks with BPM, duration, energy and theme.
2. Group into worlds by a common denominator, and present the grouping for approval before building.
3. For each track define a difficulty level: note density, speed and level length.
4. Build a beatmap from the real track, not from an estimated rhythm.
5. Check synchronization: the notes fall on the beat, with no drift accumulating over the level.
6. Sketch a progress path: a node for each level, a clear connection to the next level.
7. Add branches: a hard, rewarding challenge route, and an accessible relief route.
8. Make sure both routes converge back to the main path with no dead end.
9. At the end of each level show a results screen with the exact track name and the artist's name.
10. Add a listening link to the full track from the end screen, if approved.
11. Play each level end to end on a real device, not just in an emulator.
12. Tune difficulty by testing: a level you always lose is not "challenging", it is broken.
13. Present a version for testing with a list of changes, and get approval before publishing.
14. Report closure: what was built, what was tested, what is waiting and what was not published.

## Difficulty, speed and length
- Difficulty rises gradually inside a world and between worlds; no sharp step up.
- Note speed is derived from the BPM and the level, and is shown to the player before a level.
- Level length is adapted to mobile: a strong segment of the track, not necessarily all of it.
- A level that is long and fast together is reserved for world peaks or a challenge route.
- Repeated failure at the same point marks a map problem, not a player problem.

## Iron rules
- The tracks are the artist's real ones; a real asset is the material, not substitute background music.
- The artist's logo is not touched, and the track name at the end is exact letter for letter.
- Approval before publishing a version, before changing worlds and before adding paid content.
- Check before handover: play each level to the end on a real device.
- No bullshitting: do not promise downloads, a rating or income from the game.
- No red in designs at all; failure is marked with another color and clear text.
- Team colors when relevant: yellow for Maccabi Tel Aviv, blue for Maccabi Kfar Saba.

## What counts as done (verification)
- Each level loads, plays in sync, ends and shows a correct track name.
- The path is readable: it is clear what is open, what is locked and how to progress.
- Challenge and relief branches work and converge without getting stuck.
- Difficulty was tested in real play, not just in numbers in a table.
- A closing report was sent: what was done, what was not published, and how it was verified.

## Traps
- A beatmap built from one listen; check synchronization at the end of the level too.
- A world with no real common denominator feels like a random song list.
- A relief route that feels like a punishment or a lesser version; it is a legitimate way.
- A wrong track name on the end screen harms exactly the exposure the game is meant to give.
- A first level that is too hard burns players before they have heard the second track.
- Audio that loads slowly on mobile and starts before the notes are ready.
- An update that resets player progress without warning and without backup.

## Maintenance and expansion
- A new track enters an existing world only if it shares its common denominator.
- Changing a beatmap after publication requires checking existing records and rankings.
- A new world is presented on the path map before it opens to players.
- Every expansion is tested on both a new player and existing saved progress.
