---
name: verify-before-handover
description: Use before delivering any tool, website, game, file, post image, video, presentation, or build to Noam for review — end-to-end testing with real input, download checks, mobile width, links and buttons, and explicit disclosure of what was not verified. Never hand over untested work as ready.
category: workflow
---
# Verify Before Handover

"Ready for review" means we already checked, not that the checking starts with Noam.
A tool handed over unchecked that fails for him costs more than the checking time itself.
Check like a real user, with real input, through to the final result.

## When to use

- Before handing over a web tool, website, landing page, or preview.
- Before handing over a game, store package, download file, or installer.
- Before presenting a post image, video, presentation, or document to a client.
- Before pushing to main, publishing to a live site, or sending a version to a partner.
- After every fix, even a small one, before saying "fixed".
- When swapping material, a font, an image, or a link in an existing version.
- When working on a copy or preview, before comparing it with the live version.

## Checking principles

- Real input, not an invented example that is convenient for the code.
- End to end: from the first click through to the result the user takes away.
- Including actually downloading the file, not just a button that looks fine.
- Including opening the downloaded file and checking it is complete and valid.
- Checking at mobile width and on desktop, because both are in real use.
- Checking every button and link, not a representative sample when it is a website.
- Checking in the identity and environment in which the user will actually encounter it.

## Steps

1. Define what the user is supposed to do and what the expected result is.
2. Run the main scenario with real, up-to-date input.
3. Check edge scenarios: empty, long, wrong, or missing input.
4. Click every button and link on the page or screen being handed over.
5. Download every file the tool produces and open it.
6. Check the mobile view: scrolling, cropping, overlapping text, and buttons.
7. Check Hebrew text: directionality, font, line breaks, and punctuation.
8. Check images and video: sharpness, cropping, aspect ratio, and loading.
9. Run again after the last fix; do not rely on an earlier check.
10. Record what was checked, with what input, and in what environment.
11. Record explicitly what was not checked or could not be checked.
12. Only then hand over, with a working link and known limitations stated.

## Checks by deliverable type

- Website: every link, form, mobile menu, loading speed, and action links.
- Conversion tool: a real link, output at the promised size and format, download.
- Game: start, end, scoring, state saving, and end screen.
- Post image: readability on mobile, a correct Hebrew font, no cropped message.
- Video: full viewing, sound, subtitles, opening and closing frames.
- Presentation and document: reopening, complete pages, links, and current version.
- Store package: the file builds, the signature is valid, and the version details are correct.

## Iron rules

- Do not hand a tool over for Noam's review before our own end-to-end check.
- Do not say "it works" based on code that looks right.
- Whatever was not verified is said explicitly, in the same handover message.
- No bluffing: if real input or access is missing, ask for it and do not skip.
- Do not promise a capability that was not verified before an account or habit change.
- A fix without a re-check is not a finished fix.
- "Cancel that" stops both checks and handover, immediately.

## What counts as done (verification)

- The main scenario passed with real input, from start to output.
- The download was actually checked and the file opens validly.
- Mobile and desktop views were checked, with no cropping or overlap.
- Every button and link in the deliverable was clicked, or what was not clicked is stated.
- The "not verified" list is written explicitly, even if it is empty.
- The link handed over was opened and checked after upload, not before it.

## Pitfalls

- Checking only on a wide screen and discovering the breakage on mobile at Noam's.
- Checking with an example link instead of the real link from the channel.
- Assuming a download button works because no error appeared.
- Fixing a font in one image and forgetting another scheduled image.
- Handing over an old preview link after the version was updated.
- Presenting the partial as complete because "most things work".
- Skipping a re-check after a small last change.
