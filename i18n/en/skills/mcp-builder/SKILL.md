---
name: mcp-builder
description: Design a small, safe MCP server - which tools to expose, how to describe them, and how to test them with a model.
category: agents-docs
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user wants to connect an AI tool to a service, system or database through MCP (Model Context Protocol), or to build their own MCP server.

Inputs to collect (ask once, together, if missing): the service and its API, the three to five things the model should be able to do with it, the language and SDK, and whether it only reads or also writes.

Process:
1. Start from the tasks, not from the API. Design tools around what a person wants done ("find open invoices for a client"), not one tool per endpoint.
2. For each tool define: a precise name, a one-paragraph description that tells the model when to use it, input fields with types and examples, and a short, readable result. Return only what the model needs; trim long payloads.
3. Separate read tools from write tools. Every tool that changes, sends or deletes something is marked as such, and the server asks for explicit confirmation before running it.
4. Plan errors: a clear message that tells the model what to try next (not a stack trace), rate limits, and timeouts.
5. Plan authentication with the smallest scope that works. Keep tokens in environment variables, never in the code or the tool output.
6. Test with real questions: for each tool write three prompts a user might type and check that the model picks the right tool with the right arguments.

Output: a tool list (name, description, inputs, read or write), the server skeleton, and the test prompts with results.

Boundaries: do not expose a tool that can delete or pay without a confirmation step. Do not return secrets or personal data the task does not need. Do not connect to a service the user has no permission to use.

Before presenting, check: no two tools do almost the same thing, every write tool needs confirmation, and each description would let a model choose correctly without seeing the code.

Example - an invoices service: tools "search_invoices" (read), "get_invoice" (read), "send_payment_reminder" (write, needs confirmation) - and not twelve raw endpoint wrappers.
