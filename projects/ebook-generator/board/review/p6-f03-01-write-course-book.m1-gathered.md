---
id: p6-f03-01-write-course-book.m1-gathered
title: "Writer language check follow-ups: the Devanagari ratio counts marks and digits, and three untested language checks"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/src/modules/writer, ebook-app/test/writer.test.ts, ebook-app/test/helpers/course-book.ts]
depends_on: [p6-f03-01-write-course-book]
milestone: M2
repo: ebook-app
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-dedd060d
claimed_at: 2026-12-29T23:43:35+0530
branch: card/p6-f03-01-write-course-book.m1-gathered
review_round: 1
review_lines: 1
---

# p6-f03-01-write-course-book.m1-gathered — Writer language check follow-ups

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p6-f03-01-write-course-book` round 2 (PASS, 2026-12-29, `reviewer-code` Opus 5.5 at `high`): findings 1 and 2, each row word for word (the verdict is on that card's `## Review`). Both are in `writer`'s language check (`checks.ts` `languageProblem`, its calls in `index.ts`) and the tests in `test/writer.test.ts`. The validator's `language` check (`p6-f12-02`) catches the lax cases later, at the cost of a paid regeneration; this card makes the writer's own check say what its comment says.

## Acceptance criteria

- [ ] AC1 — Round 2 finding 1 (Medium), word for word, below. Done when `languageProblem` counts Devanagari **letters** (`\p{Script=Devanagari}` that are also `\p{L}`, so no vowel signs, virama, anusvara or digits) against all letters, with the 0.5 threshold; a test shows the finding's three cases (the chapter at 45% Devanagari letters is refused; `Read the किताबें` is refused; an outline with 3 of 5 chapter titles in English is refused). The doc comment and the behaviour agree: either text inside “ ” is left out of the count, with a test for the finding's heading `मेनू में “Format Cells and Number Formatting” चुनें` accepted, or the claim that quoted English is allowed is dropped from the comment. Record in the handoff log which was chosen.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/writer/checks.ts:33-36 (`languageProblem`) | The ratio is not the rule the card records ("at least half Devanagari letters"). The numerator counts every Devanagari code point, including vowel signs, virama, anusvara and digits. The denominator counts only `\p{L}`. So the Devanagari share comes out about 1.6x too high, and the real threshold is about 37% Devanagari letters. The doc comment also says "“quoted” English is allowed", but the code does not exempt quoted text. | With the fake, a Hindi chapter whose intro, summary and 1 of its 3 sections are the English sample has 428 Latin and 349 Devanagari letters (45% Devanagari). The check scores it 0.75, and it is accepted in 1 call. `Read the किताबें` passes, though only 30% of its letters are Devanagari. An outline with 3 of its 5 chapter titles in English is accepted. In the other direction, the heading `मेनू में “Format Cells and Number Formatting” चुनें` is refused, although the doc comment allows quoted English. The validator's `language` check (`p6-f12-02`) catches the lax cases later, at the cost of a paid regeneration, so Medium. |

- [ ] AC2 — Round 2 finding 2 (Medium), word for word, below. Done when a test fails for each of the four mutants the finding names: (a) the back-cover `languageProblem` call replaced by a no-op; (b) the outline's `title` group dropped from `outlineGroups`; (c) its `chapter titles` group dropped; (d) the 0.5 threshold changed to 0.3 (the AC1 cases show it). The tests are an English back cover for a Hindi book refused and asked again, an outline with only its title in English, and one with only its chapter titles in English.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | test/writer.test.ts:113-129; src/modules/writer/index.ts:120 | Three of the language checks have gaps in their tests. | Each of these mutants passes all 80 targeted tests: (a) the back-cover `languageProblem` call replaced by a no-op; (b) the outline's `title` group dropped from `outlineGroups`; (c) its `chapter titles` group dropped; (d) the 0.5 threshold changed to 0.3. The only outline test is an outline wholly in English, and no test sends an English back cover for a Hindi book. A regression that drops the back-cover check would ship, and an English back cover would be accepted for a Hindi book. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/review/p6-f03-01-write-course-book.md` or its `done/` copy §Review | the verdict these rows come from |
| `ebook-app/src/modules/writer/checks.ts`, `writer/index.ts` | AC1, AC2 |
| `ebook-app/test/writer.test.ts`, `test/helpers/course-book.ts` | the tests to extend |

## Out of scope

- Hindi digits and the bracketed English terms (`p6-f12-03`), and the other seven languages (feature 12).
- One English heading among several Hindi ones (judged together, accepted in round 1).
- The validator's `language` check (`p6-f12-02`).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 1 item fixed (a test name that did not say what it showed).
- `pre-review.sh` output: PASS (a) every changed file is under a declared module; PASS (b) no relative new URL with import.meta.url under src/; PASS (c) a test-only commit precedes the first commit that touches src/; PASS (d) no .only(, .skip(, TODO or FIXME added; PASS (e) the working tree is clean; OK all checks passed.
- Full `npm test` 288 pass, 0 fail (one earlier run showed 1 failure I did not identify, since the output was filtered; the rerun was green); `tsc --noEmit` clean; `npm run build` ok; `git status` clean.
- Mutants (a) to (d) each fail at least one new test: (a) back-cover check removed fails the English back cover test; (b) title group dropped fails the title-only test and the `Read the किताबें` test; (c) chapter titles group dropped fails the chapter-titles-only and the 3-of-5 tests; (d) threshold 0.3 fails the three AC1 cases.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: pending

## Handoff log

- 2026-12-29: written from `p6-f03-01-write-course-book` round 2 PASS, findings 1-2. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: AC1 chose to leave text inside “ ” out of the count (not to drop the comment's claim); the heading `मेनू में “Format Cells and Number Formatting” चुनें` is accepted, as an outline title and as a section heading. Devanagari share is now letters (`\p{L}` and `\p{Script=Devanagari}`) over all letters, 0.5 threshold. AC2 tests added for the four mutants. Built in the worktree; released to review.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: released to review/ (round 1). AC1 and AC2 done; 288 tests, tsc and build green
