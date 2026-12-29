---
id: p6-f02-03-quote-tests.m1-gathered
title: "Quote tests follow-ups: the type of a quote's time"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: todo
modules: [ebook-app/tests/f02-quote]
depends_on: [p6-f02-03-quote-tests.f1-suite-matches-map]
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f02-03-quote-tests.m1-gathered — Quote tests follow-ups

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f02-03-quote-tests` round 2, 2026-12-29 (Low 5).

## Acceptance criteria

- [ ] AC1 — Low 5, `catalog-quote.test.ts:143` (`assert.equal(q.at, clock.now())`): "requires `Quote.at` to be a number of milliseconds. The map gives `at` no type (compare KI p6-f02-map-sync finding 7 on `metering`'s `at`)." Concrete failure: "An implementer who returns the `timestamptz` as a `Date` fails 'a stored quote holds the user, tier, page range, price and time'. The value agrees with rule 4's `now: () => number`, so this is about wording." Done when either the map states `at`'s type (an architect row), or the test accepts a number or a `Date` of the same instant.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/tests/f02-quote/catalog-quote.test.ts` | the line |
| `projects/ebook-generator/architecture/module-map.md` row `catalog` | what `at` is |

## Out of scope

- Anything else in the suite.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`.
- Round 1: pending
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: written from `p6-f02-03-quote-tests` round 2 Low 5. Not claimed.
