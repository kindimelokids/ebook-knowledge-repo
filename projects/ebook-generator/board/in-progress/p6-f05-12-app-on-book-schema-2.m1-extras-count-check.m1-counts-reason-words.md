---
id: p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m1-counts-reason-words
title: "Name the counts check in words when an order's attempt fails on it, not as \"other\""
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/orders/order-words.ts, ebook-app/src/modules/languages/catalogue/f02/en.ts, ebook-app/src/modules/languages/catalogue/f02/hi.ts, ebook-app/test/orders-order-words.test.ts]
depends_on: [p6-f05-12-app-on-book-schema-2.m1-extras-count-check]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-31T08:13:48+0530
branch: card/p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m1-counts-reason-words
created: 2026-12-31
---

# p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m1-counts-reason-words — The counts check in the order's failure words

Implementer effort: Opus medium. Reviewer: reviewer-code, Opus medium.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p6-f05-12-app-on-book-schema-2.m1-extras-count-check` added the `counts` free check to `validator.freeChecks`. `orders/order-words.ts`' `CHECKS` does not list it, so an
order whose attempt fails on `counts` tells the user the check was "other". This card names it, in English and Hindi.

Source: review of `p6-f05-12-app-on-book-schema-2.m1-extras-count-check` round 1, finding 1 (Medium), verbatim:

````
| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/orders/order-words.ts:20 (`CHECKS`) | `counts` is not in `CHECKS`, so when an attempt fails on it the user is told the check was "other" (`order.check.other`). The file is in `orders`, which this card did not declare, so the fix belongs in a follow-up card: add `counts` to `CHECKS` and add the f02/f03 catalogue words. | No user sees this today. `writer/schemas.ts:74-75` still requires exactly 5 MCQs and 3 QnA, so a generated book never fails `counts`. Once edits or the put-back loosen the writer, an order that fails every attempt on `counts` shows "a check failed: other" rather than the check's real name. The fallback is graceful: nothing crashes and nothing is lost. |
````

## Acceptance criteria

- [ ] AC1 — Given an attempt failure with `check: 'counts'`, when `failureWords` makes its lines in English or Hindi, then the
      check line carries `order.check.counts`' words (naming the number of quiz questions or questions and answers), never
      `order.check.other`'s.
- [ ] AC2 — `order.check.counts` is in the f02 catalogue in `en` and `hi`, and every other key of `CHECKS` still reads as before.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/orders/order-words.ts` | `CHECKS`, `failureWords` |
| `ebook-app/src/modules/languages/catalogue/f02/en.ts`, `hi.ts` (the `order.check.*` keys, read with a line limit) | where the words go |
| `ebook-app/src/modules/validator/README.md` §free checks (the `counts` bullet) | what the check means |

## Out of scope

- The counts themselves (the validator's), and per-book counts (the practice validator card).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: filed at the close of `p6-f05-12-app-on-book-schema-2.m1-extras-count-check` (round 1, finding 1, Medium), on the
  coordinator's brief. The `order.check.*` words are in f02's catalogue only; f03 holds none of them.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
