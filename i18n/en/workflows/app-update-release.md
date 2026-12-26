# App Update Release

## Goal
Ship a safe app update: a focused change, code review, tests, packaging with a rising versionCode, updated declarations and review tracking.

**Estimated time:** half a day to two days, not including store review time.

## Steps
1. **Define the change** — Input: a change request / bug fix. Output: a focused scope and an acceptance criterion.
2. **Develop on a branch** — Input: the scope. Output: code on a separate branch with clean commits.
3. **Code review** — Input: the diff. Output: real issues by severity, fixed before merging.
4. **Testing** — Input: the new version. Output: end-to-end testing with real input, including regression on existing capabilities.
5. **Update declarations** — Input: what changed in data collection. Output: privacy policy and Data safety updated in the same version.
6. **Packaging** — Input: the tested version. Output: a signed AAB with a higher versionCode than the previous one.
7. **Store page and release notes** — Input: the changes. Output: release notes in Hebrew and English and updated screenshots if needed.
8. **Submit and track** — Input: the package. Output: submission for review, a quiet daily check and a report only on change.

## Participating skills
- [`git-workflow`](../skills/git-workflow/SKILL.md) — branches, PRs and merging
- [`code-review`](../skills/code-review/SKILL.md) — code review by severity
- [`systematic-debugging`](../skills/systematic-debugging/SKILL.md) — fixing a bug at the root
- [`webapp-testing`](../skills/webapp-testing/SKILL.md) — structured testing
- [`play-privacy-data-safety`](../skills/play-privacy-data-safety/SKILL.md) — updated declarations
- [`package-android-aab`](../skills/package-android-aab/SKILL.md) — packaging and signing
- [`publish-google-play`](../skills/publish-google-play/SKILL.md) — submission and tracking
- [`daily-status-check`](../skills/daily-status-check/SKILL.md) — quiet tracking

## Participating agents
- [`code-reviewer`](../agents/code-reviewer.md) — code review
- [`play-store-publisher`](../agents/play-store-publisher.md) — packaging and store
- [`quality-reviewer`](../agents/quality-reviewer.md) — testing and readiness

## Human approval points
- Before merging to main: approval after review and tests.
- Before submitting to the store: approval of the release notes and declarations.
- If the review is rejected: a human decision on fixing or appealing.

## Definition of done
The update is published in the store, the live version is verified on a device, and the closure report includes what changed and how it was tested.
