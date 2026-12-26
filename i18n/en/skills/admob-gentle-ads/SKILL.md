---
name: admob-gentle-ads
description: Integrate gentle AdMob ads into a Frostig game — rewarded bonus ads the player chooses and one interstitial at chapter transitions only, no banners, with UMP consent and an AndroidAds WebView bridge. Use when adding, wiring, or checking monetization in a game.
category: games
---
# Gentle AdMob

## When to use
- When adding ads to a new game or wiring ads into an existing game.
- When checking why an ad does not load, does not show, or does not grant a bonus.
- After publishing in the store, when linking the AdMob app to the store page.

## The policy — non-negotiable
- Gentle ads only: a bonus the player chooses + a chapter/world transition. No banner.
- No ad in the middle of a level, in the middle of a track, or in the middle of an action.
- No mandatory ad to keep playing; the game is complete even without watching any ad.
- Limited frequency: a chapter transition is a rare event, not every results screen.

## Ad types
- Rewarded: the player voluntarily taps "Bonus" and receives coins/a hint/a continue in return.
- Interstitial: one only, at a chapter or world transition, at a natural stopping point.
- No banner, no app-open ad, no ad inside menus.

## Steps
1. Create a separate AdMob app for each game, with separate ad units for each type.
2. Clear unit names by role, for example bonus-coins and chapter-transition.
3. Embed the app and unit IDs in the wrapper's configuration, not scattered through the game code.
4. Build an `AndroidAds` bridge between the game and the wrapper: a bonus request, a transition request, and a response back.
5. The game asks whether an ad is ready before showing an active bonus button.
6. A bonus is granted only after a real reward event from the SDK, not on tap and not on early close.
7. Preload the next ad after showing one, without blocking the game in a wait.
8. Load failure or no inventory: the button is quietly disabled or hidden, with no error message to the player.
9. Enable UMP for privacy consent in the required regions, before the first ad request.
10. Test in test mode with test units before any version that goes out.
11. Update the privacy policy and Data safety in the same version in which the ads go in.
12. After publishing in the store, link the AdMob app to the official store page.

## Player experience
- The bonus button explains exactly what you get, before the tap.
- After watching, the bonus lands immediately and is shown clearly on the results screen.
- Closing a transition ad returns exactly to where you left, without losing progress.
- Game sound is muted during an ad and returns after it.
- No deceptive design that causes accidental ad taps.

## Tests
- Test units load and show, and the reward arrives exactly once.
- Closing a Rewarded ad early grants no bonus and does not break the screen.
- A chapter transition shows at most one ad, and not at every level.
- With no network the game works fully, and the bonus button does not get stuck.
- The UMP screen appears where required, and the choice is saved.
- Whatever was not verified on a real device with real inventory is marked as unverified.

## Iron rules
- Gentle ads only: a chosen bonus + a chapter transition, no banner. Always.
- End-to-end testing before handover, including network failure and early close.
- No bluffing: if inventory was not verified, say so and do not promise revenue.
- Changing the ad policy or adding a new type — only with Noam's specific approval.
- Ad IDs and keys do not go into public reports or an open repo.
- Closing report: what was done, what was not sent, how it was verified.

## What counts as done (verification)
- Both ad units work in test mode, and the bonus is granted only on a real reward.
- No banner and no mid-game ad — checked in code and in use.
- UMP, privacy policy, and Data safety are up to date and consistent.
- After publishing: the store link was made and verified in the AdMob console.

## Pitfalls
- Granting a bonus on tap instead of on a reward event — a broken economy and easy faking.
- An Interstitial on every results screen, turning "chapter transition" into a nuisance.
- Tapping your own ad in live tests — a risk to the account.
- Forgetting UMP, or a data declaration that contradicts the actual SDK.
- A bridge that does not respond when the ad fails, and the game waits forever.
- Linking AdMob to the store before the page is live, or to the wrong app.
