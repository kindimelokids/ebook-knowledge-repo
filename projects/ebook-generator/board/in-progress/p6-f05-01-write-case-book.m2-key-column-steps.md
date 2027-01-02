---
id: p6-f05-01-write-case-book.m2-key-column-steps
title: "The case fit measures the real two-column answer key after the cases are written, and absorbs its spread of up to 2 pages"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/generation]
depends_on: [p6-f05-01-write-case-book.m1-key-pages-by-kind, p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page, p6-f05-09-attempt-makes-every-type]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2027-01-02T07:07:40+0530
branch: card/p6-f05-01-write-case-book.m2-key-column-steps
created: 2026-12-31
---

# p6-f05-01-write-case-book.m2-key-column-steps — The case fit measures the real two-column key and absorbs its spread

Implementer effort: Sonnet medium. Reviewer: reviewer-code, Opus high.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f05-01-write-case-book.m1-key-pages-by-kind` round 2, 2026-12-31, Medium 1, verbatim from the reviewer:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | ebook-app `src/modules/writer/case-plan.ts:16` (MCQs only 0.20); the model is knowledge repo `prototypes/page-fit/ac1_key_by_kind.csv` | Page-fit measures the key as one continuous column. The app's `answer-key` (`render/adapters/typst/book.typ`, the same text on master and on `origin/card/p6-f05-04-lay-out-case-book`) sets two balanced columns of about 80 mm and keeps each chapter whole (`together`). A column holds 2 or 3 chapters, so the key's length jumps in steps instead of growing smoothly. I rendered real 38-chapter MCQs-only keys with Typst 0.15.1 on the layout branch's composed input. They came to 7 to 10 pages; the plan reserves 8. That spread (4 page counts) is wider than the N..N+2 band (3), so no fixed per-chapter figure can keep every realistic book inside it. The plan is made before any explanation is written, which makes this the case fit's problem (p6-f05-09) rather than a wrong figure on this card. | N=300, K=45, MCQs only, 38 chapters. The plan gives 301 pages with 8 key pages. Explanations as long as the author's measure (the sample's QnA sentences), with chapter headings 2 or 3 characters longer than "Chapter 12: Stomach, fever and urine" so they wrap, give a 10-page key and a 303-page book (N+3). The same happens at 30 chapters (N=240): 6 key pages planned, 8 real. With the sample's own shorter MCQ explanations the key is 7 pages and the book 300 (N, still in the band). At 25 chapters (N=200) the real key is 6 pages against 5 planned for every heading length I tried: N+2, or N+3 once the judge adds the disclaimer page. |

The case fit is `p6-f05-09-attempt-makes-every-type`'s (`generation`), not yet built, so this card follows it.

## Acceptance criteria

- [ ] AC1 — After a case book's cases and extras are written, the attempt renders the real answer key (the app's two-column
      `answer-key`, each chapter kept whole) and measures its pages, rather than relying on the plan's per-chapter figure alone.
- [ ] AC2 — The case fit absorbs a key that comes out up to 2 pages over or under the plan (for example by trimming or adding
      cases), so the book lands in N to N+2.
- [ ] AC3 — Tests built from the reviewer's cases, each landing in N to N+2: N=300, K=45, MCQs only, 38 chapters, explanations
      as long as the sample's QnA sentences, chapter headings that wrap (key 10 pages against 8 planned); N=240, 30 chapters
      (6 planned, 8 real); N=200, 25 chapters (6 real against 5 planned), with and without the disclaimer page the judge adds;
      and the sample's own shorter MCQ explanations (key 7 pages, book at N).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/todo/p6-f05-09-attempt-makes-every-type.md` (or `done/`) | the case fit this card extends |
| `ebook-app/src/modules/writer/case-plan.ts` | the plan's key figures (0.20 / 0.13 / 0.27 a chapter) |
| `ebook-app/src/modules/render/adapters/typst/book.typ` `answer-key` | the two balanced columns, chapters kept whole |
| `projects/ebook-generator/prototypes/page-fit/README.md` §AC1 (case answer key by the extras it answers), §AC2: the fit loop | the measured key and the loop's stop rule |
| `board/done/p6-f05-01-write-case-book.m1-key-pages-by-kind.md` §Review round 2 | the reviewer's Typst numbers |

## Out of scope

- Changing the plan's per-chapter figures in `writer`: no fixed figure can hold a spread wider than the band (the finding).
- Any module but `generation`: a change there is a re-cut.
- A paid call or installing Typst on this Mac.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: filed from Medium 1 of `p6-f05-01-write-case-book.m1-key-pages-by-kind` round 2 (coordinator instruction; rule 6 follow-up card). `modules:` is `p6-f05-09`'s (`generation`, which owns the case fit); `p6-f05-09` is not built yet, so this card depends on it, and the Medium is on its Handoff log as a known input.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: claimed.
