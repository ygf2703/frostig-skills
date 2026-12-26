---
name: ai-data-safety
description: "Decide what data is safe to put into AI tools and chatbots: secrets, passwords, API keys, customer and employee data, financial and medical records, anonymization, redaction, and choosing approved enterprise AI tools. Use when the user wants to paste a document, spreadsheet, code, contract or customer list into ChatGPT/Claude/Gemini or asks if sharing data with AI is safe."
category: security
---

# Data Safety When Working with AI

## When to use
- Before pasting a document, table, code, contract, or correspondence into an AI tool.
- A "can I put this in the chat?" question about customer/employee/financial data.
- Building a team procedure: which AI tool is approved, and for which type of data.
- Working with sensitive data that needs to be analyzed, summarized, or rewritten.
- Choosing a tool: public, business/enterprise, or local - according to the sensitivity of the data.

## Before you start
- Classify the data: public, internal, sensitive, secret - before pasting anything.
- Check whether there is an approved enterprise tool with a privacy agreement and no training on the data.
- Identify identifiers: names, ID numbers, phone numbers, emails, account numbers, addresses.
- If you are not sure about the classification, treat it as sensitive and stop to clarify.

## Steps
1. Ask: would this data be allowed to be sent to an external party? If not, do not paste it into a public tool.
2. Hunt for secrets: passwords, API keys, tokens, private keys - always remove them, without exception.
3. Remove or replace personal identifiers: name to "Client A", numbers to ranges, exact dates to month/year.
4. Reduce to the minimum the task requires: the relevant paragraph, not the whole file.
5. Check file metadata: author, edit history, hidden sheets, comments.
6. Match the tool to the sensitivity: public tools only for public data; sensitive data only in an approved enterprise or local tool.
7. Check the tool's settings: training on data, conversation history, sharing, and retention.
8. Phrase the request without exposing unnecessary identifying context about the client/organization.
9. Check the output before using it: hallucinations, leakage of removed details, sensitive quotes.
10. If a secret was pasted by mistake, rotate/revoke it immediately - do not just delete the conversation.
11. Document a short decision: what was entered, into which tool, with what anonymization.
12. For a team: publish a "forbidden / allowed / enterprise tool only" list with examples.

## Iron rules
- Secrets never go into AI: passwords, keys, tokens, verification codes - never.
- Identifying customer data never goes into a public tool, even "just for a moment."
- Real anonymization: deleting a name is not enough if unique identifying details remain.
- Approval before an external action: uploading a file to an external service requires the data owner's approval.
- No bluffing: if you do not know the tool's policy, check it or do not upload.
- Test before handover: scan the pasted text once more before sending.
- AI output can be wrong; do not rely on it for numbers/contracts without verifying at the source.

## What counts as done
- [ ] The data was classified and the tool chosen according to its sensitivity.
- [ ] Secrets and identifiers were removed or replaced, and metadata was checked too.
- [ ] Only the required minimum was entered.
- [ ] The output was checked before use or onward sending.
- [ ] If a secret was exposed, it was rotated/revoked and documented.
- [ ] Closure report: what was done, what was not uploaded, and how it was verified.

## Traps
- A screenshot containing names, notifications, or identifying tabs in the margins.
- An "anonymous" table with one unique row that identifies the person immediately.
- Code with an API key in a config file or in version history.
- A "free" tool that trains on the input; check the settings and terms, do not assume.
- Pasting a full contract when only one clause is needed.
- Sharing a link to a conversation containing sensitive data with someone who does not need to see it.
- Deleting a conversation after exposing a secret instead of revoking the secret itself.

## Closure report template
- Done: what was checked and what was decided.
- Not sent/not changed: what remains for the user's decision.
- Verified by: the source, the check, or the recalculation.
