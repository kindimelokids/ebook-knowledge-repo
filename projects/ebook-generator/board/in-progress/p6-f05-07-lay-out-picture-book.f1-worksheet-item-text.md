---
id: p6-f05-07-lay-out-picture-book.f1-worksheet-item-text
title: "Every printed text of every Let's talk and play element, each worksheet item kind included, has a test that fails when it is dropped"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/layout, ebook-app/src/modules/render, ebook-app/test/layout-picture.test.ts, ebook-app/test/render-picture.test.ts, ebook-app/test/helpers/picture-book.ts]
depends_on: []
repo: ebook-app
severity: High
parent: p6-f05-07-lay-out-picture-book
depth: 1
source: review of p6-f05-07-lay-out-picture-book round 2, 2027-01-02
created: 2027-01-02
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2027-01-02T01:33:52+0530
branch: card/p6-f05-07-lay-out-picture-book.f1-worksheet-item-text
---

# p6-f05-07-lay-out-picture-book.f1-worksheet-item-text — fix surviving finding: worksheet-item-text

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p6-f05-07-lay-out-picture-book`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | `src/modules/render/adapters/typst/book.typ` `picture-worksheet` (~1207-1226); `test/render-picture.test.ts:313` (writer's-shape test) | Round 1's High is only half fixed. The new `pictureGenerated` fixture has a choose item and a table, but no test asserts their printed text. The comment at :313 says "the choose item's options each after a ring", and the AC table says "every item", yet nothing checks either. I ran these mutants under real Typst and each left `render-picture` at 15/15: **N1** the choose item's option words dropped; **N2** the choose item's question dropped; **N3** the table's header row (its column names) dropped; **N4** the worksheet items numbered from 0. `layout-picture`'s AC17 test reads only the sample, which has draw and write items only, so it covers none of this either. | I rendered the writer's-shape English book with N1 to N3 applied. Page 22 shows item "2." as three empty rings, with no question and no "Red / Blue / Yellow". The table has no "Friend / How they helped" header. The book is still 26 pages, `overflows` is `[]`, and the suite is green. The writer's prompt asks for "write, choose, table or draw" items, so real books can contain these. It is the same defect round 1 raised: printed text dropped with the tests still green. |

Folded here, as a coordinator exception to rule 6 (2027-01-02), the round's other findings, verbatim:

> | 2 | Medium | `book.typ` `picture-lets-talk` / `src/modules/writer/picture-plan.ts:10` (M6 consequence) | M6's 26 pages means the writer's picture plan is one page short for every generated book that orders all four extras. The plan counts "Let's talk and play" as 3 pages (2.59 of a page, rounded up). In the writer's shape it takes 4: tips, worksheet, quiz and questions each end up on their own page. | An N=24 order with every extra: `picturePlan` plans 16 story pages for a 25-page book (N+1), and the renderer makes 26 (N+2). That is still inside the N to N+2 band, but with no slack left: any further growth costs f05-09 a fit render. This is a known input for f05-09, not a defect in this card's code. |

> | 3 | Low | `book.typ` `picture-worksheet` | Mutant N21, the sketch box never drawn (`if drawn` becomes `if false`), survives. It is the reverse of round 1's M7 (S). | A cosmetic regression would go unseen. It fits the existing `.m3-cosmetic-mutant-tests` card. |

M2 is recorded as a known input on `p6-f05-09-attempt-makes-every-type`'s handoff log (no code here); L3 is a test here (AC3).

## Reproduction

```sh
# in the card's worktree, real Typst 0.15.1 and the picture theme's fonts in RENDER_TYPST_PATH / RENDER_FONT_DIR
# apply one mutant at a time to src/modules/render/adapters/typst/book.typ `picture-worksheet`, then:
node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 test/render-picture.test.ts
# N1: the choose item's option words dropped   N2: the choose item's question dropped
# N3: the table's header row dropped           N4: the items numbered from 0
# N21: the sketch box never drawn (`if drawn` -> `if false`)
```

Observed 2027-01-02 (reviewer, round 2): with each of N1 to N4 and N21 applied, `render-picture` stays 15/15; page 22 of the
writer's-shape English book shows item "2." as three empty rings with no question and no "Red / Blue / Yellow", and the table has no
"Friend / How they helped" header.

## Acceptance criteria

- [ ] AC1 — Given the writer's-shape book (`pictureGenerated`) rendered by the real engine, in English and in Hindi, then a test asserts
      every printed text of every worksheet item kind: the choose item's question and each option after its ring; the table's header
      row with each column name, its prefilled cells and its blank rows; each item's number, from 1 in order; the write item's label
      and its ring; the draw item's label. The reproduction's mutants N1, N2, N3 and N4 each fail `render-picture`.
- [ ] AC2 — The **class** is addressed: every other printed text of Let's talk and play and the answer key (the section's heading and
      line, each extra's heading and line, each tip's heading, number and text, the worksheet's title and instructions, each quiz
      question, its number and its options, each question of the QnA and its writing lines' place, the key's headings, letters, reasons,
      questions and model answers) is walked in both languages and has an assertion; the walk is listed in the Pre-flight, element by
      element, with the test line for each.
- [ ] AC3 — The sketch box is drawn beside the items when an item asks for a drawing, and not when none does (round 2, Low 3): mutant
      N21 fails a test.
- [ ] AC4 — Each mutant (N1, N2, N3, N4, N21, and any the walk adds) is a `- Mutant:` line in the Pre-flight with the test that kills
      it; `test/render-picture.test.ts`'s comment in the writer's-shape test says only what the test asserts.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/render/adapters/typst/book.typ` (`picture-worksheet`, `picture-extra`, `picture-lets-talk`, `picture-answer-key`) | what is drawn |
| `ebook-app/test/render-picture.test.ts`, `ebook-app/test/helpers/picture-book.ts`, `ebook-app/test/helpers/pdf-runs.ts` (read only) | the tests and fixtures |
| `ebook-app/src/modules/writer/schemas.ts` (`pictureExtrasSchema`), `ebook-app/src/modules/writer/prompts/picture.ts` (read only) | the writer's shape |
| `projects/ebook-generator/board/done/p6-f05-07-lay-out-picture-book.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope: it closed by split, unmerged; this card's branch starts from its tip (`chain.sh --tip`).
- The cosmetic details in `.m3-cosmetic-mutant-tests` other than the sketch box (AC3).
- A fix to `book.typ` unless a test shows a printed text missing or wrong; then the fix is in this card's modules.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | <file:line, or the command and its result> | <yes/no> |

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`.
- Round 1: pending — **not** a reviewer who graded either round of `p6-f05-07-lay-out-picture-book`
- Round 2: pending — fresh

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: created by split.sh from p6-f05-07-lay-out-picture-book round 2 (depth 1).
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: filled from the parent's round-2 verdict: the High verbatim, M2 and L3 folded as a coordinator exception to rule 6 (2027-01-02).
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: claimed.
