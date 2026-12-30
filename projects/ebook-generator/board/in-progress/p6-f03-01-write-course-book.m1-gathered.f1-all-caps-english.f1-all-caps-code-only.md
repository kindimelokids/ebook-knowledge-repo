---
id: p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.f1-all-caps-code-only
title: "An ALL-CAPS text made only of CODE_WORDS (SORT AND FILTER) passes the writer language check: it has no counted letters left"
phase: 6
agent: implementer
status: in-progress
modules: [ebook-app/src/modules/writer, ebook-app/test/writer.test.ts]
depends_on: []
reviewer: reviewer-code
milestone: D
repo: ebook-app
severity: High
parent: p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english
depth: 2
source: review of p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-443ddbb4
claimed_at: 2026-12-30T16:53:33+0530
branch: card/p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.f1-all-caps-code-only
---

# p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.f1-all-caps-code-only — fix surviving finding: all-caps-code-only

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

From `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english`'s round-2 verdict, unedited:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/writer/checks.ts:64-65 (`withoutCodeWords`), :77-84 (`counted` returns `''` when no letters are left), :97-99 (`letters.length > 0` guard); src/modules/writer/code-words.ts:18-37 (AND, OR, NOT, TRUE, FALSE, FIND, REPLACE, DATE, TIME, SORT, FILTER, ROWS, COLUMNS, INDEX, MATCH, TEXT, VALUE, LEFT, RIGHT, HOME, INSERT, DELETE ...) | AC2 is not met for the ALL-CAPS rule. AC2 says a text "wholly made of what it removes" must be counted whole. Under the new rule, an ALL-CAPS text made only of `CODE_WORDS` has no counted letters, so its group is skipped. That is the card's own hole: ALL-CAPS English accepted for a Hindi book. The round-1 fix brought it back. Round 0 (443a1df) and master both refuse every example in the next column. The author's conflict argument (`IF AND OR फ़ंक्शन` and `एक्सेल MADE EASY` have the same shape) does not apply here: these texts contain no Hindi letters to protect. No test covers a text made wholly of code words. The handoff log records this as residual (a). It is still graded as a finding: it contradicts the card's own AC2, and the fix round created it. | Calling `languageProblem` for a Hindi book on the branch at 3ed7475 accepts these chapter titles, each a standard Excel chapter name: `SORT AND FILTER`, `FIND AND REPLACE`, `DATE AND TIME`, `ROWS AND COLUMNS`, `INDEX AND MATCH`, `INSERT AND DELETE`, `TRUE OR FALSE`, `COUNT, SUM AND AVERAGE`, `LEFT, RIGHT AND MID`, `HOME`. The chapter `title` group holds one text, so a chapter with any of these titles passes in 1 call. An outline whose chapter titles are `ROWS AND COLUMNS` / `SORT AND FILTER` / `FIND AND REPLACE` / `DATE AND TIME` also passes `outlineGroups`, so every chapter title is English. Round 0 and master refuse all of these. Nothing later judges titles, so the English titles ship. |

## Reproduction

Start from the chain tip (`factory/scripts/chain.sh --tip p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.f1-all-caps-code-only`; `split-code-cards.md` §Starting a chain card), which holds 3ed7475. Add tests to `test/writer.test.ts`, using its `refusedTitle`, `acceptedTitle`, `refusedChapterTitle`, `acceptedChapterTitle` and `hindiOutline` helpers, for a Hindi book:

```sh
# each of these as a chapter title (writePart, the chapter's own `title` group) and as the book title:
#   SORT AND FILTER / FIND AND REPLACE / DATE AND TIME / ROWS AND COLUMNS / INDEX AND MATCH /
#   INSERT AND DELETE / TRUE OR FALSE / COUNT, SUM AND AVERAGE / LEFT, RIGHT AND MID / HOME
# an outline whose chapter titles are ROWS AND COLUMNS / SORT AND FILTER / FIND AND REPLACE / DATE AND TIME
node --import ./test/helpers/tsx-register.ts --test test/writer.test.ts
```

Observed 2026-12-30 (round-2 review, at 3ed7475): each is accepted in 1 call.

## Acceptance criteria

Coordinator direction, owner-delegated 2026-12-30 (recommended option):

- [ ] AC1 — Given each text in the reproduction, when the writer judges it for a Hindi book, then it is refused and asked again. The rule: a text, or a chapter-titles group, whose letters are ALL `CODE_WORDS` (no Hindi letters and no other counted letters) is counted whole, as English, so `SORT AND FILTER` and `ROWS AND COLUMNS` are refused, as a chapter title, as the book title, and as an outline's chapter-titles group.
- [ ] AC2 — A lone function name with Hindi elsewhere in the same text stays accepted: `VLOOKUP फ़ंक्शन`, `VLOOKUP: “खोजो और लाओ”`, `IF AND OR फ़ंक्शन`, `SUM AVERAGE COUNT MAX MIN: पाँच ज़रूरी फ़ंक्शन`, `ऐरे फ़ॉर्मूला CTRL SHIFT ENTER से`, `प्रश्नपत्र VLOOKUP IFERROR`, and every other test already in `test/writer.test.ts` still pass. The class: state in the handoff log what else leaves a text with no counted letters (a formula alone, `#N/A` alone, a code-shaped token alone) and whether each is real content or the same hole; add a test for each one decided.
- [ ] AC3 — The new tests are committed first and fail on 3ed7475 (the parent's head), and pass with the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/src/modules/writer/checks.ts` | the defect |
| `ebook-app/src/modules/writer/code-words.ts` | the names left out |
| `ebook-app/test/writer.test.ts` | the tests to extend |
| `projects/ebook-generator/board/done/p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- The parent's round-2 Mediums 2-4 (Hindi plus code-word English, `#`/`_`/`.` token runs, ALL-CAPS product names): `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.m1-gathered`.
- The sibling fix cards `.f2-code-in-extras` and `.f3-masking-test` of `p6-f03-01-write-course-book.m1-gathered`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending — **not** a reviewer who graded either round of `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english`
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: created by split.sh from p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english round 2 (depth 2).
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: filled in. Finding verbatim; AC from the coordinator's direction (owner-delegated 2026-12-30: recommended option). Depth 2: a round-2 failure here is accepted and recorded (`split.sh --accept`), not split. Start from `factory/scripts/chain.sh --tip` (`split-code-cards.md` §Starting a chain card). Close unmerged unless `chain.sh --may-merge` exits 0. split.sh copied the reviewer as `high` (the parent's effort level, not its agent); corrected to `reviewer-code`.
- 2026-12-30 s-Prashants-MacBook-Pro-443ddbb4: claimed.
