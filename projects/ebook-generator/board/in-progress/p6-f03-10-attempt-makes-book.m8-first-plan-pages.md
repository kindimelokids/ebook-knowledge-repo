---
id: p6-f03-10-attempt-makes-book.m8-first-plan-pages
title: "The first plan's chapter pages match today's course theme, so the first render lands in N to N+2 more often"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/generation, ebook-app/test/generation.test.ts]
depends_on: [p6-f03-10-attempt-makes-book.m2-long-chapter-cuts, p6-f03-10-attempt-makes-book.m7-rewrite-k-at-a-time-test]
milestone: A
repo: ebook-app
severity: Medium
source: found by the implementer of p6-f03-10-attempt-makes-book.m2-long-chapter-cuts, 2026-12-31 (its Pre-flight, residual risks)
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-c24486af
claimed_at: 2026-12-31T09:12:25+0530
branch: card/p6-f03-10-attempt-makes-book.m8-first-plan-pages
---

# p6-f03-10-attempt-makes-book.m8-first-plan-pages — The first plan's chapter pages match today's theme

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`firstPlan` in `ebook-app/src/modules/generation/fit.ts` asks each chapter for `((N+1) - (6 + 3.5n)) x 580 / n` words (`START`), figures
measured on the course theme before p6-f03-05b.m1 (`f7a11bf`) made chapters longer. On today's theme (measured 2026-12-31 by m2, Typst
0.15.1, a 6-chapter book):

| Chapter words | Pages |
|---|---|
| up to 640 | 4 |
| 650 to 1,150 | 5 |
| up to 1,550 | 6 |
| 1,600 | 7 |
| 1,700 to 2,100 | 8 |
| up to 2,600 | 9 |
| up to 3,100 | 10 |

A chapter is therefore 4.5 to 5 pages where `START.chapterPages` says 3.5. The first render overshoots N+1: N = 34 in 6 chapters (773
words each) renders 37 pages, aimed at 35; N = 38 in 7 renders 43; N = 42 in 8 renders 48; N = 46 in 9 (a writer 30% over) renders 53.
Each overshoot costs a fit change: chapter rewrites (AI writes) and a render.

The m2 card's 48-book sweep (N = 26, 30, 34, 38, 42, 46, 52, 58; the suggested chapter count +1 and +2; writers exact, +30%, -30%) is the
grid to measure on; its per-book first renders were not kept, so this card measures m2's head first.

## Acceptance criteria

- [ ] AC1 — Done when, on the same grid on the real render (Typst 0.15.1 and the course fonts: the owner's setup, never downloaded),
  more books' first render lands in N to N+2 than at m2's head, and no book that fits at m2's head fails, with no more renders or rewrites
  in all. Measured by a committed real-Typst test or sweep, and the figures recorded in the card.
- [ ] AC2 — The m1 and m2 tests of `test/generation.test.ts` pass; any figure a test pins that this card changes is named in the Pre-flight
  with its reason.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/generation/fit.ts` (`START`, `firstPlan`, `CHAPTER`) | the first plan and the theme's measured chapter |
| `ebook-app/test/generation.test.ts` §p6-f03-10-attempt-makes-book.m2-long-chapter-cuts | the measured table, `realAttempt`, the six books |
| `projects/ebook-generator/board/done/p6-f03-10-attempt-makes-book.m2-long-chapter-cuts.md` §Pre-flight | the sweep and its numbers |

## Out of scope

- The cut count (`canLose`, m2) and the fit's order of chapters.
- How rewrites run (m7, `p6-f03-10-attempt-makes-book.m7-rewrite-k-at-a-time-test`, goes first: this card depends on it).
- Any module but `generation`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: filed from `p6-f03-10-attempt-makes-book.m2-long-chapter-cuts` (residual risk in its
  Pre-flight) by coordinator decision of 2026-12-31. Depends on m7 so that m7, next on `generation`, is not held up. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-c24486af: claimed.
