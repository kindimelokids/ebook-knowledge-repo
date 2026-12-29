---
id: p6-f05-10-every-type-e2e
title: "End to end: an order of each book type, in English and Hindi, ends delivered with its type's screen PDF"
phase: 6
agent: e2e-tester
reviewer: reviewer-code
status: todo
modules: [ebook-app/tests/f05-e2e]
depends_on: [p6-f05-09-attempt-makes-every-type, p6-f03-16-every-order-ends-e2e]
milestone: M4
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f05-10-every-type-e2e — Every type, ordered and delivered, end to end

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

On this Mac, with the fake text AI, placeholder pictures and the fake payment provider, an order of each of the four
types in English and in Hindi goes from the form through payment to delivered, and its version's screen PDF has its
type's parts, page size, page count and pictures. A failing case ends refunded, never delivered with cut text. Tests
only, in `ebook-app/tests/f05-e2e`, reusing `p6-f03-16`'s harness without editing it.

## Why these dependencies

`p6-f05-09` (every type made in an attempt). `p6-f03-16` (the end-to-end harness, and through its chain the order,
payment, refund and worker cards).

## Acceptance criteria

- [ ] AC1 — Given case and picture books put on sale in the run's own fixture through `catalog.setTypeForSale` (as the
  owner would; `p6-f05-11`), and a 24-page Basic order of each type in English and in Hindi with every extra its type
  offers, when it runs to the end, then each order is delivered and its screen PDF has the type's page size (A4, A4, 6×9 in, 8.5×8.5 in),
  N to N+2 pages, its parts in feature-05 AC1's order (read from the PDF's text) and m pictures, each a placeholder.
- [ ] AC2 — Given a case book ordered on a medical topic and one on another topic, in each language, then the first's
  cases carry the medical headings and the second's the general ones, in the book's language (feature-05 AC13; the
  order's heading set, plan Risk 7).
- [ ] AC3 — Given a picture book with extras and one without, then the first has "Let's talk and play" once after the
  last part and the answer key after it, the second neither, and neither has the checklist (AC16, AC17, AC20).
- [ ] AC4 — Given 300-page Premium case and picture books (R ≈ 287 and 294 pictures) and a 50-page Basic one of each,
  when each runs on the fakes, then it is delivered in N to N+2 pages within N2's 30 minutes on this Mac, the time and
  the renders taken are in the test report (`known-issues-adr.md` §ADR 0005 round 1, finding 4; §ADR 0003 round 1,
  finding 5).
- [ ] AC5 — Given a fake writer whose case part overflows its box on every try, when the order runs, then each attempt
  fails, the order ends refunded (feature-05 AC28 → F3, through `p6-f02-15`), and no version is saved.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/e2e-tester.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Phase table, §Feature criteria covered, §Risks rows 4, 7, 11 | what this suite proves |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §Acceptance criteria | the contract |
| `projects/ebook-generator/specs/SPEC.md` §Non-functional requirements (N2, N3) | time and page count |
| `projects/ebook-generator/board/done/p6-f03-16-every-order-ends-e2e.md` §Acceptance criteria, §Handoff log | the harness and how to run it |
| `projects/ebook-generator/board/done/p6-f05-11-case-and-picture-off-sale.md` §Acceptance criteria | turning a type on in a fixture |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0005 round 1, findings 3-6; §ADR 0003 round 1, findings 2-7 | AC4 |
| `projects/ebook-generator/specs/features/known-issues-f05.md` INDEX only | accounted in the plan |

Known-issues lists by the rule: the suite is no module; the two sections above are those its criteria cite.

## Out of scope

- Real text AI or image calls (plan Risk 11). Downloads from My Library → `p5-06`'s cards. The disclaimer page in an
  order → `p5-03`'s cards. Print files → feature 08's later slice.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `e2e-tester`, Sonnet 5.5 at `medium` (tests, HANDOFF §Decisions 2026-12-27).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-04-plan-f05-book-types` (plan `plans/feature-05-book-types.md`). Not claimed.
