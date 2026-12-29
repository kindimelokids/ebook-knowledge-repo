---
id: p6-f02-03-quote-tests
title: "Write failing tests for a quote's price by tier and page range, and how long it holds"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: review
modules: [ebook-app/tests/f02-quote]
depends_on: [p6-f02-01-order-form.f1-no-word-outside-t]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T13:27:52+0530
branch: card/p6-f02-03-quote-tests
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f02-03-quote-tests — Write failing tests for a quote's price, and how long it holds

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

A test-first card: a failing suite in `ebook-app/tests/f02-quote/` that pins down the price a user sees and pays,
before `catalog` (`p6-f02-06`) and the summary (`p6-f02-09`) exist. The invariants are not obvious (a seen price
holds only while the order is open and unchanged; extras and language never change it), so they are written first.

## Why these dependencies

`p6-f02-01-order-form`: it sets up the app's test runner. The suite is written against module-map's interfaces of
`catalog` and `orders`, which do not exist yet; that is the point.

## Acceptance criteria

- [ ] AC1 — Given the criteria of `p6-f02-06` and `p6-f02-09`, when the suite runs, then each has a test named after
  it and the f02 AC it checks (AC14, AC15, AC16, AC17), and each fails with a message naming the missing behaviour,
  not an import error.
- [ ] AC2 — Given fixtures of two orders differing only in extras or only in book language, page counts at each range's
  lower and upper bound and one past, a tier change, and both currencies, when the suite runs, then they assert one
  price per tier and page range, the same for the first two, and a new one across a range or tier (f02 AC15).
- [ ] AC3 — Given the invariants, then the suite states and asserts them: a stored quote never changes after an admin
  price change; a price is `{minor, currency}` with whole minor units (map rule 5); a quote is stored with its user;
  Standard has no quote while catalog has no maximum pages or price for it (plan Risk 2); the seed holds G5's prices
  (Basic ₹23 / $0.96, Premium ₹122 / $2.14) and no app source file contains them.
- [ ] AC4 — Given an order priced and unchanged, when the admin changes the price and the user goes on to pay, then the
  held quote is the one seen; given the order changed, or the form left and reopened, then a new quote at the current
  price is shown first (f02 AC16, AC17; integration tests for `p6-f02-09`, with an injected clock).
- [ ] AC5 — Given the finished suite, then the exact command to run it and the expected failures are in this card's
  handoff log.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `factory/standards/definition-of-done.md` §Code — a test-first card | the gate |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table, §Risks rows 2, 3 | the cards these tests are for |
| `projects/ebook-generator/board/todo/p6-f02-06-catalog-quote.md` §Acceptance criteria | criteria to test |
| `projects/ebook-generator/board/todo/p6-f02-09-price-shown-and-held.md` §Acceptance criteria | criteria to test |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC14-AC17), §Open questions (Q5, Q6) | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `catalog`, `orders`), §Rules every module keeps (4, 5) | the interfaces under test |
| `projects/ebook-generator/architecture/cost-model.md` §Prices the owner could set | G5's planning prices |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0004 round 1 (finding 8 only) | loaded by the rule (`catalog`); dropped in the plan, read for context |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |

## Out of scope

- Making them pass → `p6-f02-06`, `p6-f02-09`. The price in credits and the $ quote by billing country → later (plan
  §Feature criteria covered, AC14).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 0 items fixed (no implementation written; AGENTS.md untouched; no paid call, no key read).

### AC to evidence

| AC | Evidence (ebook-app `card/p6-f02-03-quote-tests` e727163) |
|---|---|
| AC1 | `tests/f02-quote/catalog-quote.test.ts`, `price-held.test.ts`: tests named by f02 AC14-AC17; all 23 fail with `X is not implemented yet: src/modules/... does not exist (p6-f02-06/09 makes this pass)`, an assertion, not an import error |
| AC2 | extras-only, language-only, bounds 23/24/50/51 and 24/300/301, tier change, INR and USD, malformed pages |
| AC3 | invariants: stored quote immutable, whole minor `{minor,currency}`, user stored, Standard not for sale, seed G5 and no price in source |
| AC4 | `price-held.test.ts` with injected clock: held after admin change, reshown after change or leave |
| AC5 | handoff log below; contract in `tests/f02-quote/VERIFY.md` |

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `test-writer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: `depends_on` now names `p6-f02-01-order-form.f1-no-word-outside-t`, the open card of the split chain, in place of the closed `p6-f02-01-order-form` (split-code-cards.md §The held scope step 2). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: tests written, ebook-app e727163 on `card/p6-f02-03-quote-tests` (pushed, not merged). Command: `cd ebook-app && node --test tests/f02-quote/*.test.ts` (`npm test` globs `test/` only). Expected now: 23 tests, 0 pass, 23 fail, each "catalog ... is not implemented yet: src/modules/catalog/index.ts does not exist (p6-f02-06 makes this pass)". After p6-f02-06 the `price-held` tests then fail on "orders does not export priceHold" until p6-f02-09. Assumed interfaces (createCatalog({now}), seedLocal, quoteById, priceHold) are in `tests/f02-quote/VERIFY.md`; the card's db is not yet in the app, so the implementer may adapt the factory shape with a note. The seed data file location is not fixed; the source scan allows no price in any .ts/.tsx/.js file. Released to review.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). 
