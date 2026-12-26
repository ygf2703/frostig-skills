---
name: api-integration
description: "Use when connecting to an external API or webhook: reading API documentation, authentication and API keys, endpoints, error handling, retries, pagination and rate limits, or debugging a failed integration."
category: dev
---

# API Integration

## When to use
- When connecting an external service: payments, mailing, maps, AI, CRM or any other API.
- When an existing connection breaks, returns errors or hits a rate limit.
- Before choosing a vendor, to check whether its API really does what is needed.
- Not when there is a built-in, approved connection that already does the job; prefer that.

## Inputs to lock down before starting
- What actually needs to happen: read, write, sync or notify, and how often.
- The vendor's official documentation, API version and a test environment if one exists.
- How you authenticate: key, OAuth or signature, and who owns the account.
- Limits: expected volume, cost per call, and what must not be sent out.

## Steps
1. Read the official documentation for the relevant endpoints, not just examples from the web.
2. Check authentication, permissions and the sandbox environment before touching real data.
3. Make one small test call and read the full response, including headers.
4. Map the fields: what is sent, what comes back, what is required, and what happens when a field is missing.
5. Handle pagination to the end; the first page is not all the data.
6. Build error handling by type: authentication, bad input, not found, server, rate limit.
7. Read the rate limits from the documentation and respect them: queue, wait, and retry with backoff.
8. On a 429, stop and wait as the vendor instructs; do not retry immediately or faster.
9. Log without secrets: time, endpoint, status and request ID.
10. For external writes, add an idempotency key where possible, to avoid duplicates.
11. Test end to end with real input in a test environment, including edge and failure cases.
12. Document the connection: endpoints, limits, costs and what to do when it goes down.

## Keys and secrets
- A key is stored only in the approved secrets mechanism or environment variables, never in code.
- Do not paste a key in chat, in a log, in a screenshot or in a file that gets sent on.
- A separate key per environment, with only the minimum permissions required.
- A leaked key is rotated immediately; deleting it from the code is not enough.
- No secret key on the client side; a sensitive call goes through a server.

## Iron rules
- Primary source: the official documentation and the actual response, not an old post or memory.
- No bluffing: an endpoint that was not tested is reported as not tested.
- Check before handover: a real call, a simulated error and a rate limit have been tested.
- Do not send user data to a vendor without an explicit need and approval.
- Never swallow an error quietly; the user gets a clear message and the log gets the details.
- Cost and limits are checked before going live, not after the invoice.

## What counts as done
- The connection works end to end in the right environment, with real input and failure cases.
- Errors, pagination and rate limits are handled and documented.
- No secret in code, log or document; the key is only in the approved place.
- It is clear what it costs, what the limit is and what happens when the vendor goes down.
- There is a closure report: what was done, what was not sent or not activated, and how it was verified.

## Traps
- Building on a web example from an old API version that has already been deprecated.
- Ignoring pagination and discovering half the data is missing only at the client.
- Aggressive retry on a 429 that makes a block worse and endangers the account.
- Assuming a field always comes back; vendors change responses without asking.
- Testing only success and not failure, token expiry or partial input.
- Putting a key on the client side because "it is only for testing" and leaving it there.

## Closure report
- What was done: endpoints connected, environment and tests that passed.
- What was not sent: what was not activated in production and what is waiting for approval or a key.
- How it was verified: test calls, errors tested and a log without secrets.
