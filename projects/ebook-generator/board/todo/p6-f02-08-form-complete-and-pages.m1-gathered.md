---
id: p6-f02-08-form-complete-and-pages.m1-gathered
title: "Form complete and pages: a huge page count kept as Infinity, and the kept order's address lost at sign-in"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/orders/form-model.ts, ebook-app/src/app/new/page.tsx, ebook-app/test/orders-form-complete.test.ts]
depends_on: [p6-f02-08-form-complete-and-pages]
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-30
milestone: M1
---

# p6-f02-08-form-complete-and-pages.m1-gathered — Form complete and pages: Lows 4 and 5 of round 1

Implementer effort: Sonnet medium. Reviewer: reviewer-code, Opus medium.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p6-f02-08-form-complete-and-pages` round 1 (FAIL on High 1, fixed on that card), Lows 4 and 5, verbatim from the
reviewer. Findings 1 to 3 are fixed on that card.

## Acceptance criteria

- [ ] AC1 — Finding 4 (Low) — `src/modules/orders/form-model.ts:207-210` (`withPagesIn09`), `readPages` — Every page count that is a whole number is stored as `String(Number(text))`. 309 or more digits are kept as "Infinity". 17 or more digits lose precision: "12345678901234567890" is kept as "12345678901234567000". Concrete failure: Probe: 400 nines on a Hindi page are stored as "Infinity", and `/new?order=<id>` shows "Infinity" in the pages box. That is a Latin word, and not the count as entered. The input is unrealistic.
- [ ] AC2 — Finding 5 (Low) — `src/app/new/page.tsx:20` — A signed-out user is sent to `redirect('/sign-in?next=/new')`, which drops `?order=<id>`. Concrete failure: A user who follows the address of their kept order while signed out lands on an empty form after signing in. Today only the local stand-in exists; it matters once feature 01 adds real sign-in.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/src/modules/orders/form-model.ts` | AC1 |
| `ebook-app/src/app/new/page.tsx` | AC2 |
| `ebook-app/test/orders-form-complete.test.ts` | the tests |
| `board/done/p6-f02-08-form-complete-and-pages.md` (or `review/`) | §Review round 1, findings 4, 5 |

## Out of scope

- Findings 1 to 3 of round 1: fixed on `p6-f02-08-form-complete-and-pages`.
- A new test file or a helper not named in `modules:`: stop and re-cut.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 implementer: filed from `p6-f02-08-form-complete-and-pages` round 1 Lows 4 and 5 (coordinator instruction), verbatim.
