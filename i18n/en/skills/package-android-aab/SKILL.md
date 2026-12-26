---
name: package-android-aab
description: Package a single-file HTML5 game as a signed Android App Bundle (AAB) with a lightweight WebView wrapper, correct targetSdk/minSdk, a separate upload keystore per app, and rising versionCode. Use when preparing a Frostig game for Google Play upload or rebuilding it for an update.
category: games
---
# Packaging an Android AAB

## When to use
- When the game was approved in a live preview and Noam approved packaging it for the store.
- When releasing an update version of an already published game.
- When you need to check that the package is signed, valid and ready to upload to Play Console.

## Approach
- A local, lightweight WebView wrapper around the game file, with no unnecessary layers.
- The game itself stays a single file inside the app assets (`assets`).
- If an external packaging tool is blocked (downloads, network, versions), switch to a local wrapper and do not get stuck.
- Do not change the game during packaging; a content fix goes back to the build skill and is re-tested.

## Steps
1. Make sure the game passed headless testing and Noam's feedback before touching packaging.
2. Set a stable, unique package ID for the app. After publishing it cannot be changed.
3. Set a conservative `minSdk` that covers common devices, and an up-to-date `targetSdk` per the store's requirement.
4. Define a human-readable version name (`versionName`) and an integer version number (`versionCode`).
5. Raise `versionCode` on every new upload — even if you only changed text or an icon.
6. Build the WebView wrapper: loading the local file, JavaScript enabled, full screen.
7. Connect only minimal bridges: ads, vibration, saving — every bridge documented and fenced.
8. Icon, app name and splash screen from the real brand, with no red in the design.
9. Create a separate signing key (upload keystore) for each app. Do not share a key between games.
10. Build a signed AAB in release mode, not debug, and check its contents before uploading.
11. Install or run the package as far as the environment allows, and play a full round.
12. Assemble a delivery package: AAB, store graphics, texts, and a release notes file.

## Signing key — the most sensitive handling
- The key is separate for each app, with a strong password that is not written in code or in the repo.
- Back up the key file in two separate places immediately upon creation, before the first upload.
- Do not send a key or password in chat, by email or inside a package that is distributed onward.
- Updates must be signed with the same key; losing the key can block updates.
- In the report, state only that the key was created and backed up — no sensitive paths and no passwords.

## Package checks
- The package is signed with the right key in release mode, and the signature was checked with an official tool.
- `versionCode` is higher than the last uploaded version, and `versionName` matches the notes.
- The game loads from local assets even with no network, and all screens work.
- Android back navigation behaves sensibly and does not close the game mid-level.
- Screen rotation, minimizing to background and returning do not reset progress.
- The package size is reasonable; heavy assets are compressed or removed if unused.

## Iron rules
- End-to-end check before delivery: a package that was not run is not handed over as "ready".
- No bluffing: if a build fails or a tool is missing, say so up front and offer an alternative.
- Uploading to the store is publishing — only after Noam's specific approval.
- A supplied real asset is the material itself; do not replace a logo or music with generated graphics.
- After 17:00, anything not urgent is deferred to tomorrow.
- Closure report: what was done, what was not sent, how it was verified.

## What counts as done (verification)
- A signed AAB file exists, with version and `versionCode` documented in the report.
- The key is backed up in two places, and that was verified — not just planned.
- The game was played from the package or the wrapper, and the result was recorded.
- What was not verified on a real device is stated explicitly as unverified.

## Traps
- Reusing a `versionCode` — the store rejects the upload.
- A `targetSdk` older than the current requirement — the upload is blocked at the last moment.
- One key for all games, or a key with no backup — unnecessary risk to the whole catalog.
- Unnecessary permissions in the manifest that raise questions in review and in Data safety.
- A WebView that loads from the network instead of from assets, and breaks for a player with no connection.
- Changing a package ID after publishing thinking "it is just a name" — that is a new app.
