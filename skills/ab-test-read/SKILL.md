---
name: ab-test-read
description: Read A/B test results with unit-of-analysis, denominator and maturity checks.
category: data
source: frostig.co.il skills library by Noam Frostig
---

Use this skill when the user shares A/B test results.

Inputs to collect: the metric per variant, sample size per variant, the primary metric decided before the test, and how users were assigned.

Process:
1. Check the unit of independence: if the same user appears in both variants or many times in one, per-pageview numbers overstate the evidence. Flag it.
2. Check denominators: conversion of what - visitors, sessions, clicks?
3. Check maturity: was the test stopped at a planned point or peeked at until it looked good? Early wins regress.
4. Compute the significance calculation from the counts, or request the success counts if they are missing. Without a calculation, no winner can be declared - state that as a limitation, not as a verdict.

Output: the evidence summary, what can and cannot be concluded, and the options (ship / iterate / drop / keep running) - "keep running" only after the design checks above pass, and only up to the planned sample, not beyond it.

Boundaries: never declare a winner from raw percentages alone. There is no universal minimum test length - maturity depends on traffic, effect size, and cycles of the business.

Before presenting, check: the conclusion follows from the computed evidence, not from the direction the user hoped for.

Example - a signup-button test: A = 96 signups / 1,200 visitors (8.0%), B = 105 / 1,180 (8.9%). Independence and denominators check out, but the difference is about z=0.78 - not significant at common levels. Conclusion: with this data no winner can be declared. If the design is sound and the planned sample has not been reached, the option is to continue to the plan; if it has, the honest verdict is no detectable difference.
