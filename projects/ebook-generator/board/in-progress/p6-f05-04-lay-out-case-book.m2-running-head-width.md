---
id: p6-f05-04-lay-out-case-book.m2-running-head-width
title: "Case book running heads: a width rule for each side, and an overflow mark when a head cannot fit one line"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/render, ebook-app/src/modules/layout, ebook-app/test/render-case.test.ts, ebook-app/test/layout-case.test.ts]
depends_on: [p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page]
milestone: B
repo: ebook-app
severity: Medium
source: review of p6-f05-04-lay-out-case-book round 2, 2026-12-31 (findings 2)
claimed_by: s-Prashants-MacBook-Pro-865e0122
claimed_at: 2027-01-02T03:54:49+0530
branch: card/p6-f05-04-lay-out-case-book.m2-running-head-width
created: 2026-12-31
---

# p6-f05-04-lay-out-case-book.m2-running-head-width — Case book running heads: a width rule for each side, and an overflow mark when a head cannot fit one line

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 2 finding 2 of `p6-f05-04-lay-out-case-book`. Depends on `p6-f05-04-lay-out-case-book.f1-case-table-shape`, the last card of the split chain, so it starts from the merged case layout.

## Acceptance criteria

- [ ] AC1 — Finding 2 (Medium), verbatim: "| 2 | Medium | book.typ:168-172 (`part-page` header, `left`/`right` grid) | The case book's running head gives each side half the width and has no overflow mark. It wraps much sooner than the card says. The Pre-flight residual says it happens "with the 180-character title only". | Real Typst: a 61-character English chapter title fits on one line. At 62 characters and more ("…in adults, including asthma,") the right running head takes two lines and climbs above the head line, to about 0.28 in from the top edge (style-spec: 0.42 in). The band holds about 91 to 104 characters, so every title between those lengths passes with no overflow and a broken head on every page of its chapter. Hindi behaves the same. A book title longer than about 60 characters on the left side does the same, and is not covered at all. Nothing is cut. Follow-up card. |"
  Done when each side of a case book's running head has a width rule (a share of the head line, or the other side's measured
  width) and a head that cannot fit its side on one line is shortened by a stated rule (an ellipsis, or a smaller size) so it
  stays on the head line, 0.42 in from the top edge on screen; and any head still shortened writes an overflow mark that `render`
  returns, or the card states with evidence why a shortened head is not an overflow. Tests under real Typst: a 62- and a
  104-character English chapter title and a Hindi one, and a book title of 70 characters on the left, each drawn on one line inside
  the head area, each failing on the code as it is.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f05-04-lay-out-case-book.md` | §Review: the round 2 verdict |
| `ebook-app/src/modules/render/adapters/typst/book.typ` (`part-page`, the `left`/`right` header) | the head |
| `projects/ebook-generator/design/book-themes/reference-case-book/style-spec.md` §Running heads | where the head sits |

## Out of scope

- The band's title and its overflow attribution (`p6-f05-04-lay-out-case-book.m3-chapter-title-overflow-target`).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: filed from `p6-f05-04-lay-out-case-book` round 2 finding(s) 2 (rule 6, code card; coordinator's instruction).
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: claimed.
