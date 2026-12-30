---
id: p6-f05-01-write-case-book.m1-key-pages-by-kind
title: "The case plan counts the answer key at 0.14 a chapter for MCQs alone or QnA alone, measured only for both"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/writer, ebook-app/test/writer-case.test.ts, projects/ebook-generator/prototypes/page-fit]
depends_on: [p6-f05-01-write-case-book]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-cf9b085a
claimed_at: 2026-12-31T03:44:22+0530
branch: card/p6-f05-01-write-case-book.m1-key-pages-by-kind
created: 2026-12-30
milestone: B
---

# p6-f05-01-write-case-book.m1-key-pages-by-kind — The case plan counts the answer key at 0.14 a chapter for MCQs alone or QnA alone, measured only for both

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

Source: review of `p6-f05-01-write-case-book` round 1, 2026-12-30, Medium 1, verbatim from the reviewer:

| 1 | Medium | src/modules/writer/case-plan.ts:160-163 (and the card's Handoff log, residual risks) | The answer key is planned at 0.14 pages a chapter whenever MCQs or QnA are ordered. Page-fit measured that figure only with both ordered. The card says the error is "a page over at most", but it goes the other way: planning too many key pages leaves fewer case pages, so the book comes out short. | N=300, K=45, MCQs only: 38 chapters, so ceil(5.32) = 6 key pages are planned. If an MCQ-only key takes ≤0.10 a chapter (≤4 pages, not measured), the plan ends at N-1, which is below N to N+2, until p6-f05-09's fit adds cases. |

## Acceptance criteria

- [ ] AC1 — The answer key of a case book with MCQs only, and with QnA only, is measured by page-fit's method (`prototypes/page-fit/README.md` §How it was measured, §AC1: the key's extent read from probes, in pages of the text area, per chapter), and the rows are committed beside page-fit's other case-book rows.
- [ ] AC2 — `writer/case-plan.ts` plans the key from the measured row for the extras ordered (MCQs only, QnA only, both), and a test in `test/writer-case.test.ts` shows the plan within N to N+2 for N = 24, 50 and 300 with MCQs only and with QnA only, by the test's own count from the committed rows.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/writer/case-plan.ts` | the plan |
| `projects/ebook-generator/prototypes/page-fit/README.md` §AC1, §How it was measured, §Re-run it | the method and the case-book rows |
| `ebook-app/test/writer-case.test.ts` | the case writer's tests, where this card's go |
| `board/done/p6-f05-01-write-case-book.md` | §Review round 1, the finding; §Handoff log, the choices |

## Out of scope

- A measurement that needs a paid call or Typst installed on this Mac: page-fit measures in Chrome, free.
- Any module but `writer`: a change there is a re-cut.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: filed from Medium 1 of `p6-f05-01-write-case-book` round 1 (coordinator instruction; rule 6 follow-up card).
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: AC1 commits measured rows under `projects/ebook-generator/prototypes/page-fit/` (knowledge repo), which `modules:` (as the coordinator set it) does not name; the coordinator may add that path before a claim.
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: claimed.
