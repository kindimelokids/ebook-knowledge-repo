---
id: p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english
title: "A text in ALL-CAPS English passes the writer language check: the ALL-CAPS rule leaves it no counted letters"
phase: 6
agent: implementer
status: review
modules: [ebook-app/src/modules/writer, ebook-app/test/writer.test.ts]
depends_on: []
reviewer: reviewer-code
milestone: M2
repo: ebook-app
severity: High
parent: p6-f03-01-write-course-book.m1-gathered
depth: 1
source: review of p6-f03-01-write-course-book.m1-gathered round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-dedd060d
claimed_at: 2026-12-30T01:14:19+0530
branch: card/p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english
review_round: 1
review_lines: 1
---

# p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english — fix surviving finding: all-caps-english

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

From `p6-f03-01-write-course-book.m1-gathered`'s round-2 verdict, unedited:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/writer/checks.ts:39, 46-49, 65 (ALL-CAPS rule, `counted`, `letters.length > 0` guard) | A text written in ALL-CAPS English has no counted letters left once the ALL-CAPS rule removes its words, so its group is skipped. This is the same hole as round 1 High 1, reopened by a new exclusion. It contradicts the doc comment ("A group written in English is not allowed"). Master refused every one of these cases. | For a Hindi book, these are each accepted in 1 call: the outline title `EXCEL MADE EASY FOR BEGINNERS`; the chapter titles `GETTING STARTED`, `FORMULAS AND FUNCTIONS`, `CHARTS`; a back-cover paragraph in capitals; and the title `एक्सेल GUIDE FOR BEGINNERS AND EXPERTS`. Nothing later judges titles, so the English title ships on the cover. |

## Reproduction

Add a test to `test/writer.test.ts` with its `setup`, `hindiOutline` and `refusedTitle` helpers, for a Hindi book:

```sh
# refusedTitle('EXCEL MADE EASY FOR BEGINNERS')            -> the outline title
# an outline whose chapter titles are GETTING STARTED / FORMULAS AND FUNCTIONS / CHARTS
# a back cover whose three paragraphs are in capitals
# refusedTitle('एक्सेल GUIDE FOR BEGINNERS AND EXPERTS')
node --import ./test/helpers/tsx-register.ts --test test/writer.test.ts
```

Observed 2026-12-30: each is accepted in 1 call (the review reproduced them).

## Acceptance criteria

- [ ] AC1 — Given each text in the reproduction, when the writer judges it for a Hindi book, then it is refused and asked again, shown by `refusedTitle` and the chapter-title and back-cover equivalents passing. Guidance: a text whose letters are wholly or mostly removed by the ALL-CAPS rule counts whole. Keep the ALL-CAPS exclusion for function names mixed into Hindi (`VLOOKUP फ़ंक्शन ...` still passes).
- [ ] AC2 — The class: any rule that removes words from a text (quotes, bracketed terms, `=` formulas, `#` errors, ALL-CAPS) must leave a text that is mostly or wholly made of what it removes counted whole. State in the handoff log which of the other exclusions were checked for the same hole, and add a test for each one that has it.
- [ ] AC3 — Each test fails without the fix (checked by reverting the code).

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/src/modules/writer/checks.ts` | the defect |
| `ebook-app/test/writer.test.ts` | the tests to extend |
| `projects/ebook-generator/board/done/p6-f03-01-write-course-book.m1-gathered.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- The sibling fix cards' findings: `.f1-all-caps-english`, `.f2-code-in-extras`, `.f3-masking-test`; and the follow-up `p6-f03-01-write-course-book.m1-gathered.m2-gathered` (Mediums 4 to 6).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (code and tests) on 2026-12-30, 0 items fixed.
- `pre-review.sh`: PASS (a) to (e), "all checks passed". `chain.sh --check-base` exit 0. Full `npm test` 416 pass, 0 fail (an earlier run showed 1 fail I could not name, the output was cut; the rerun was clean); `tsc --noEmit` clean; `npm run build` ok; `git status` clean. Tests revert-checked: the five new failing tests fail on the parent's `checks.ts`.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: pending — **not** a reviewer who graded either round of `p6-f03-01-write-course-book.m1-gathered`
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: created by split.sh from p6-f03-01-write-course-book.m1-gathered round 2 (depth 1).
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: filled in. Chain order f1, then f3, then f2: every card edits `checks.ts` and `writer.test.ts`. Start from `factory/scripts/chain.sh --tip p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english` (`split-code-cards.md` §Starting a chain card); implementer Sonnet 5.5 at `high`; milestone M2. Guidance: A text whose letters are wholly or mostly removed by the ALL-CAPS rule counts whole. Keep the ALL-CAPS exclusion for function names mixed into Hindi.
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: claimed.
- 2026-12-30 implementer (Sonnet 5.5): worktree.sh first made the branch from master, so I reset it to the chain tip `origin/card/p6-f03-01-write-course-book.m1-gathered` (no commits lost) before any work. Tests committed first and failing (5 fail), then the code. Fix in `checks.ts`: (1) `counted` keeps ALL-CAPS words in the count when they are all the letters a text has, also for a text wholly quoted (`“GETTING STARTED”`); (2) a run of 3 or more ALL-CAPS words in a row is English and stays counted, a lone or paired function name (`VLOOKUP IFERROR`) is still left out. Residual, stated: one or two ALL-CAPS English words beside Hindi are read as function names (`एक्सेल EXCEL GUIDE` is two words and passes); runs joined by commas are counted word-run by word-run. AC2, other exclusions checked: quotes (round 1 fixed); brackets (need Devanagari right before, so some Hindi always stays; the accepted `सापेक्ष संदर्भ (Relative Reference)` is mostly bracket by design, so no change); formulas HAD the hole: `=SAY(Excel made easy for all the beginners)` was removed whole, now a call with 3 plain words in a row inside is prose and only its `=NAME` is left out (test added); `=\S+` and `#N/A` tokens hold one token with no spaces, not checked further. Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: released to review/ (round 1). 
