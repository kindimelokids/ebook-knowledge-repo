---
id: p6-f05-04-lay-out-case-book.m4-band-limit-and-cell-gap-tests
title: "Case book tests: pin the band's overflow limit and the gap between a numbered line's cells"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/test/render-case.test.ts, ebook-app/test/helpers/case-book.ts]
depends_on: [p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page]
milestone: side
repo: ebook-app
severity: Low
source: review of p6-f05-04-lay-out-case-book round 2, 2026-12-31 (findings 4 and 5)
claimed_by: s-Prashants-MacBook-Pro-77b1158a
claimed_at: 2026-12-31T08:44:07+0530
branch: card/p6-f05-04-lay-out-case-book.m4-band-limit-and-cell-gap-tests
created: 2026-12-31
---

# p6-f05-04-lay-out-case-book.m4-band-limit-and-cell-gap-tests — Case book tests: pin the band's overflow limit and the gap between a numbered line's cells

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 2 findings 4 and 5 of `p6-f05-04-lay-out-case-book`: two tests that kill the two mutants the reviewer found alive. Tests only. Depends on `p6-f05-04-lay-out-case-book.f1-case-table-shape`, the split chain's last card.

## Acceptance criteria

- [ ] AC1 — Finding 4 (Low), verbatim: "| 4 | Low | test/render-case.test.ts (round 1 High 2 test) | The overflow test only uses a title of about 184 characters (4 long lines), so it does not pin the band's limit. | Mutant: band threshold `size.height + 30pt`. All tests pass, and a title of about 100 to 145 characters (3 lines, needed 70.55 against 51.84) would be clipped with no mark. |"
  Done when a real-engine test renders a chapter title just past the band's two-line limit (about 100 to 145 English characters,
  3 lines of the long style) and asserts one overflow against the band's box; the mutant `size.height + 30pt` fails it.
- [ ] AC2 — Finding 5 (Low), verbatim: "| 5 | Low | book.typ:584 (`numbered-line` cell join) | No test checks the gap between a line's cells. | Mutant `.join()` (no `h(step(theme, 1))`): every test passes, and the PDF would print "Amoxicillin500 mg…". |"
  Done when a real-engine test asserts a gap between a numbered line's cells (e.g. the dose run starts at least a space to the
  right of the drug run's end, or the extracted text has a space between them); the mutant `.join()` fails it.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f05-04-lay-out-case-book.md` | §Review: the round 2 verdict |
| `ebook-app/test/render-case.test.ts` | the tests to extend |
| `ebook-app/src/modules/render/adapters/typst/book.typ` (`band`, `numbered-line`) | what they pin |

## Out of scope

- Any change to `book.typ`: tests only.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: filed from `p6-f05-04-lay-out-case-book` round 2 finding(s) 4 and 5 (rule 6, code card; coordinator's instruction).
- 2026-12-31 s-Prashants-MacBook-Pro-77b1158a: claimed.
