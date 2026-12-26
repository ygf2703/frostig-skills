---
name: small-web-tool
description: Build and ship a small single-purpose web tool end to end. Use for a focused utility page, converter or downloader, verifying it with real input including the downloaded output, hosting it, and writing a personal-voice launch text.
category: web
---
# A Small Web Tool, End to End

## When to use
- When Noam asks for a small, focused tool: a converter, downloader, generator or single service page that does one thing well.
- When an existing tool fails for Noam and needs to be reproduced, fixed and re-verified.
- When preparing a tool for public hosting and a launch text for it.

## Guiding principle
- First version: one source Noam chose, one central action. Every additional source brings its own blocking, sign-in and format problems. A narrow tool that works beats a broad one that fails on the main path.
- Small options Noam is likely to ask for later (output length, copy link) are added only after the main flow passed testing on the delivery surface.

## Steps
1. Define the delivery surface before building: a standalone static site, a preview, or a page Noam hosts. The surface's network rules determine where external fetching can happen.
2. Treat client-side fetching from another site as unproven until it runs on the surface itself. An API that answers from the shell, or a polite error message on a blocked page, is a failure — not a pass.
3. If the surface blocks direct egress, move resolution and downloading to the server side or an approved route, and serve the browser a copy from that source. Limit server fetching to the hosts, file types and size the tool truly needs; a pasted link is untrusted input.
4. If no route can fetch from the chosen surface — say so before building and offer a different surface or hosting form, instead of delivering a tool whose central action does not run where Noam opens it.
5. Build the full flow: paste input, confirm, preview, choose format and options, convert, and download or copy the result.
6. Test the actual delivered build with real, representative input, through every step Noam will go through. Open the output and check it is what it claims: an animated file is truly animated, at the stated size and length. A download button clicked without error does not prove the file is correct.
7. Test failure inputs too: a link with no usable media, a malformed link, an unsupported source. Each gets a clear message in the interface language, not a hang and not a raw error.
8. A step the test environment cannot run counts as unverified, never as passed. Either verify it another way on the same surface, or present the tool as unverified and state exactly which step was not tested.
9. A standalone export for static hosting is a different build if its wiring changes. Run the exact export as it will be hosted, or state explicitly that it was not run. Keep export instructions matching the current source.
10. Verify the publishing target before promising an upload: a connected account does not prove permission to create a new site or repo. Prepare a fallback in advance — the single step Noam needs to do, and a ready packaged bundle — so the work does not get stuck.
11. After the tool works, write a launch text in a personal storytelling voice, not a technical announcement: "Someone asked me for this, so I built a simple tool..." Sending and publishing only with specific approval.

## Iron rules
- End-to-end check before delivery, with real input including downloading and opening the output. "Ready for testing" without such a check fails.
- When Noam reports a failure, reproduce it on the delivery surface before changing anything, fix the cause, and run the same input end to end again.
- No bluffing: distinguish between a tested version and a version intended for hosting, and state what was not tested.
- Publishing and distribution only with specific approval, and only within the approved scope.

## What counts as done (verification)
- The full flow was run on the delivery surface with real input, and the output was opened and checked.
- Failure inputs were tested and return a clear message.
- The hosting export was run as it will be hosted, or it was stated that it was not run.
- Closure report: what was verified, on which surface, what remains untested, and what was not sent/not published.

## Traps
- Building on browser fetching that will be blocked on the delivery surface and discovering it at Noam's end.
- Testing in the lab and assuming it will work in public hosting.
- Adding sources and options before the core works.
- Promising an upload to a target without checking creation permission.
- A dry, technical launch text instead of a short personal story.

## Delivery checklist
- [ ] The delivery surface was defined before building and its network rules are known.
- [ ] External fetching was proven on the surface itself, not only locally.
- [ ] Server fetching is limited to the required hosts, types and size.
- [ ] Real input was run end to end: paste, confirm, preview, choose, convert, download.
- [ ] The output was downloaded, opened and checked against the promise (format, size, length, animation).
- [ ] Every format and every option was tested, not just the default.
- [ ] A malformed link returns a clear message in the interface language.
- [ ] A link with no usable media returns a clear message, not a hang.
- [ ] An unsupported source returns a clear message, not a raw error.
- [ ] The copy-link button, if there is one, truly copies the right link.
- [ ] The hosting export was run as it will be hosted, or it was stated that it was not run.
- [ ] The publishing target and creation permission were verified before promising an upload.
- [ ] A packaged fallback bundle exists if creation is blocked.
- [ ] A launch text in a personal voice is ready, waiting for specific approval.

## Launch text example
- A personal opening: "Someone asked me for this, so I built a simple tool that..."
- One sentence on what the tool does and whose time it saves.
- One clear link, with no technical feature list.
- Close with an invitation to try it and say what is missing, with no unverified promises.
