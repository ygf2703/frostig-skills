---
name: netlify-deploy
description: Deploy a static site or small web tool to Netlify by manual ZIP deploy. Use for creating a named Netlify site, uploading a deploy ZIP with or without Functions, verifying the public URL, or updating an existing preview site without touching other sites.
category: web
---
# Manual Netlify Deploy

## When to use
- When uploading a small web tool, preview page or static site to public hosting on Netlify.
- When updating an existing preview site with a fixed version.
- When the tool needs server-side Functions, for example resolving a link or a download the browser can't perform directly.

## Before starting
- Verify access to Noam's Netlify account in the way he approved for this task. Don't assume an existing connection and don't ask for a password in chat.
- Check whether the site already exists and under what name. A new site gets a clear, agreed name; don't create a duplicate site for the same tool without need.
- Don't touch other sites in the account: don't delete, don't change settings, don't move a domain, without explicit specific approval.

## Steps
1. Build the final output locally and check it as it will be hosted: static files, relative paths, and a correct entry page. A hosting export is a separate build — run it before uploading.
2. If there are Functions, place them in the structure the ZIP expects alongside the static files, and check that every function path is called from the interface at the right path. Limit each fetch function to the hosts, file types and size the tool needs; user input is untrusted.
3. Package a clean deploy ZIP: only the site and function files, without unnecessary source files, without secrets, keys or environment files. Check the ZIP contents before uploading.
4. Create a new site with the agreed name, or choose the existing preview site to update. Verify twice that it's the right site before deploying — deploying to the wrong site overwrites a live site.
5. Perform a manual deploy of the ZIP and wait for the deploy to finish, not just the upload. A build or function error is a failure, even if the files went up.
6. Verify publicly at the site address: open the URL as an external visitor, run the main flow with real input including downloading an output and opening it, and check on mobile and on desktop.
7. Check at least one failure input at the public address, not only locally. What works locally and is blocked in hosting is a delivery failure.
8. If the deploy failed or verification failed, fix and redeploy to the same site, then verify the same flow again at the public address.
9. Report to Noam: site name, public address, what was deployed, what was verified at the live address, and what wasn't checked. Publishing the address onward or distributing — only with specific approval.

## Iron rules
- Don't touch other sites in the account. The deploy scope is one named site.
- End-to-end check before handover: a public address that wasn't run with real input is not "live and ready".
- No bluffing: a deploy that finished without error doesn't prove the tool works; verification at the live address proves it.
- No secrets in the ZIP: no keys, no tokens, no environment files. If a function needs a secret, it is set in the site settings with Noam's approval, not packaged in a file.
- Site name and address are reported exactly as they are, without shortening or guessing.

## What counts as done (verification)
- The deploy finished successfully on the right site, and the public address opens.
- The main flow was run at the live address with real input, and the output was downloaded and opened.
- Functions, if any, respond at the live address and not only locally.
- Other sites in the account were not changed.
- Closing report: what was done, what was not sent/not distributed, and how it was verified.

## Traps
- Deploying to the wrong site and overwriting another tool's live site.
- Packaging a whole project folder with secrets and source files instead of a clean output.
- Declaring "live" based on a deploy message without opening the public address.
- Functions that work locally but whose path in the ZIP is wrong, so in hosting they're 404.
- Creating a new site at every fix instead of updating the existing preview site, and losing the address Noam is already checking.
- Sharing the address outward before Noam's specific approval.

## Deploy checklist
- [ ] Account access verified in the way Noam approved for the task.
- [ ] The right site identified: new with an agreed name or existing to update.
- [ ] Other sites in the account will not be touched.
- [ ] The output checked locally as it will be hosted, including entry page and paths.
- [ ] Functions in the correct structure in the ZIP and their paths match the interface.
- [ ] Server fetching limited to required hosts, types and size.
- [ ] ZIP contents checked: only site and function files, no secrets and no unnecessary source.
- [ ] The deploy finished successfully, not just the upload.
- [ ] The public address opens as an external visitor.
- [ ] The main flow run at the live address with real input.
- [ ] The output downloaded from the live address, opened and checked.
- [ ] A failure input checked at the live address and returns a clear message.
- [ ] Checked on mobile and desktop.
- [ ] Report ready: site name, exact address, what was verified, what was not distributed.

## Handling a deploy failure
1. Read the deploy or function error as it is, without guessing.
2. Fix the cause in the output or the ZIP structure.
3. Redeploy to the same site only.
4. Verify the same flow again at the public address before reporting success.
