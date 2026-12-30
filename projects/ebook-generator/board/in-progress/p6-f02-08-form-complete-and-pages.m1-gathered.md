---
id: p6-f02-08-form-complete-and-pages.m1-gathered
title: "Form complete and pages: a huge page count kept as Infinity, and the kept order's address lost at sign-in"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/orders/form-model.ts, ebook-app/src/app/new/page.tsx, ebook-app/test/orders-form-complete.test.ts, ebook-app/test/order-form-app.test.ts, ebook-app/test/rendered-words.test.ts, ebook-app/test/helpers/conditionals.ts]
depends_on: [p6-f02-08-form-complete-and-pages, p6-f02-17-local-order-makes-the-book]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-71328593
claimed_at: 2026-12-30T21:20:55+0530
branch: card/p6-f02-08-form-complete-and-pages.m1-gathered
created: 2026-12-30
milestone: side
---

# p6-f02-08-form-complete-and-pages.m1-gathered — Form complete and pages: Lows 4 and 5 of round 1, Mediums 1 and 2 of round 2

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
- [ ] AC3 — Round 2 finding 1 (Medium) — `test/order-form-app.test.ts` ("round 1 Medium 2: a type or a tier left out is named next to its tiles"); `src/modules/orders/order-form.tsx` (`typeError`, `tierError`) — The test leaves type and tier both missing. It then checks only that each tile group has some message and that the notice contains it. It never checks which message sits by which tiles. Concrete failure: Mutant: swap the two (`typeError = errorAt('tier')`, `tierError = errorAt('type')`). It passes `order-form-app`, `rendered-words` and `conditionals`. With the swap, a user who left only the type unset sees "Choose what kind of book you want." next to the tier tiles and nothing next to the type tiles. The notice still names the field, so AC1 holds. A regression here would at worst bring back a Medium-level defect, so this is Medium.
- [ ] AC4 — Round 2 finding 2 (Medium) — `test/rendered-words.test.ts` (AC15 "every conditional that draws words is reached", `wordsOf`); `test/helpers/conditionals.ts` (`props.error` row, `form.error.pages.min`) — With the placeholder loosening, `form.error.pages.min` becomes `/कम से कम[\s\S]*?पन्ने।/`. That pattern matches `form.pages.hint` ("कम से कम 24 पन्ने।"), and the hint is always shown on `/new`. So AC15's reach check for that entry is always met. `[\s\S]*?` also matches across every reading of every page joined together. Concrete failure: Mutant H: drop the "number boxes first" sort in `explore.ts`. The drive then never types a count before a tier, and AC15 still passes. Mutant H2 does the same and also adds " pages" to the Hindi no-range message. The rendered Latin check passes, because the drive no longer reaches that state. The direct tests still catch H2 (`order-form-app` en/hi equality and the `orders-form` unit tests), so the behaviour is covered elsewhere. Only the drive's coverage is overstated.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/src/modules/orders/form-model.ts` | AC1 |
| `ebook-app/src/app/new/page.tsx` | AC2 |
| `ebook-app/test/orders-form-complete.test.ts`, `ebook-app/test/order-form-app.test.ts`, `ebook-app/test/rendered-words.test.ts`, `ebook-app/test/helpers/conditionals.ts` | the tests |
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
- 2026-12-30 implementer: AC3 and AC4 added from `p6-f02-08-form-complete-and-pages` round 2 (PASS), Mediums 1 and 2, verbatim; `modules:` adds `test/order-form-app.test.ts`, `test/rendered-words.test.ts` and `test/helpers/conditionals.ts`, the files the findings name.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: side`. `depends_on` adds `p6-f02-17-local-order-makes-the-book`, the last A card on `src/app` and `orders`, so this hardening runs after A on them (collision check, `plans/milestones.md` §A); its Lows do not change A's behaviour. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-71328593: claimed.
