---
name: webapp-testing
description: Plan and run structured tests for a web page or app, and write clear bug reports with steps to reproduce.
category: dev
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user has a website, landing page or web app and asks to test it, check that it works, or find what is broken before launch.

Inputs to collect (ask once, together, if missing): the address or file, the main user journeys (sign up, buy, contact), supported browsers and devices, and any test account.

Process:
1. List the user journeys and, for each, the happy path and at least two failures: empty field, wrong format, double click, slow connection, back button.
2. Check the basics on every page: loads without console errors, links and buttons work, forms validate and show a clear message, images have alt text.
3. Check on a phone-sized screen and a desktop screen. Hebrew pages: right-to-left layout, no cut-off text, forms aligned correctly.
4. Check accessibility basics: keyboard-only navigation, visible focus, readable contrast, labels on every field.
5. Record each failure as a bug: title, steps to reproduce, expected result, actual result, screen size, and a screenshot reference.
6. After fixes, retest only the failed items and one neighbouring journey.

Output: a test table (journey, case, pass/fail) and a list of bugs by severity.

Boundaries: test only pages the user owns or has permission to test. Never use real customer data or real payments - use test accounts and test cards. Do not call something passed that was not actually run.

Before presenting, check: every bug can be reproduced from its steps alone, and the table shows which cases were not run.

Example - a contact form: pass on desktop, fail on phone - the send button sits below the keyboard and cannot be tapped; steps, expected, actual and screen size recorded.
