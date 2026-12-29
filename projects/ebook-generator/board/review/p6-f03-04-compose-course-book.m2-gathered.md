---
id: p6-f03-04-compose-course-book.m2-gathered
title: "Course layout: each element in theme.css's style, and the answer key's \"Chapter N:\" headings"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/src/modules/layout, ebook-app/src/modules/languages, ebook-app/test/layout.test.ts, ebook-app/test/languages.test.ts]
depends_on: [p6-f03-04-compose-course-book]
milestone: A
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-2f0ca3a9
claimed_at: 2026-12-30T03:28:39+0530
branch: card/p6-f03-04-compose-course-book.m2-gathered
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p6-f03-04-compose-course-book.m2-gathered — Course layout: element styles and answer-key headings

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p6-f03-04-compose-course-book` round 2 (PASS, 2026-12-30, a fresh `reviewer-code`, Opus 5.5 at `high`): Mediums 2
and 3, each row word for word (the verdict is on that card's `## Review`). They change how the owner's first book looks, so they are
on milestone A, beside its critical path and not on it: nothing on the path waits for this card (coordinator decision,
owner-delegated, 2026-12-30). `languages` is held only in case the "Chapter N:" words need a key of their own.

## Acceptance criteria

- [x] AC1 — Round 2 finding 2 (Medium), word for word, below. Done when each element named gets the style theme.css gives it
  (worksheet field labels head face 10 pt bold; checklist statements head face 10 pt; MCQ option letters bold; table headers of
  worksheet and checklist Heavy), each by a named style in the `RenderInput` whose values a test pins against theme.css, and a test
  asserts which style each of these runs gets.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | templates/course.ts:84,102,103,111,116,120,122; themes/course.ts:80-81 | More element-to-style mismatches with theme.css, which round 1's M3 did not list. (a) Worksheet field labels (write, draw, choose) use `body`, Charter 11 regular. The sample's `.field label` (:150) is head face, 10 pt, bold. (b) Checklist statements use `body`. The sample's `.check td.st` (:165) is head face, 10 pt. (c) The MCQ option letters use the regular `option` style. The sample has `.opts b`, which is bold. (d) Table headers (worksheet columns, checklist columns) use the regular `tableText`. The sample's `th` (:155) is Heavy. | On the screen PDF, the worksheet labels, checklist rows, option letters and table headers look different from the approved sample. The rule "every style is theme.css's" holds for the style table but not for which style each element gets. |

- [x] AC2 — Round 2 finding 3 (Medium), word for word, below. Done when each answer-key chapter heading reads as the sample's
  (`Chapter 1: Start with a Plan`; in Hindi `अध्याय 1: …`), its words from `languages` in the book's language (the existing
  `book.chapter.runningHead` wording, or a key of its own), and a test shows both languages.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | templates/course.ts:140 | Each answer-key chapter heading is the bare chapter title. The English sample's `.key2 h3` reads "Chapter 1: Start with a Plan". | The answer key loses its "Chapter N:" prefixes. Render cannot add them, because the fixed words come from `languages` through `layout`. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/*/p6-f03-04-compose-course-book.md` §Review | the verdict these rows come from |
| `projects/ebook-generator/design/book-themes/course-workbook/theme.css` (lines 145-177) and `sample-screen.html` (answer key) | the styles and headings to match |
| `ebook-app/src/modules/layout/` (`types.ts`, `themes/course.ts`, `templates/course.ts`) | AC1, AC2 |
| `ebook-app/src/modules/languages/catalogue/en.ts`, `hi.ts` | AC2, if a key is added |
| `ebook-app/test/layout.test.ts`, `test/languages.test.ts` | the tests to extend |

## Out of scope

- Round 2 findings 1, 4 and 5 (`p6-f03-04-compose-course-book.m1-gathered`, side).
- Rendering (`p6-f03-05`).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 0 items fixed.
- Full `npm test` 574 pass, 0 fail; `tsc --noEmit` clean; `npm run build` OK. `pre-review.sh` output:
  `PASS (a)..(e)`, `OK ... all checks passed`.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0 (implementer of `p6-f03-04-compose-course-book`, at the coordinator's request): seeded from that card's round 2 Mediums 2 and 3. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-2f0ca3a9: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-2f0ca3a9: built, app `7b28939` on `card/p6-f03-04-compose-course-book.m2-gathered`. AC1: four new named styles in the theme
  (`fieldLabel` head 10 bold, `checkStatement` head 10, `optionLetter` head 10 bold tight, `tableHeader` head 10 Heavy), pinned in `THEME_CSS`, and a test of which
  style each run gets. AC2: answer-key headings use the existing `book.chapter.runningHead` ("Chapter {n}: {title}", "अध्याय {n}: {title}"), N the chapter's own
  number even when an earlier chapter has no answers; no catalogue change, so no new fixed words and `languages` untouched.
- 2026-12-30 s-Prashants-MacBook-Pro-2f0ca3a9: released to review/ (round 1). built; tests, tsc, build green
