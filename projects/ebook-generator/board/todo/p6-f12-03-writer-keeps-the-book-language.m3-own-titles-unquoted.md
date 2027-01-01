---
id: p6-f12-03-writer-keeps-the-book-language.m3-own-titles-unquoted
title: "The titles the writer writes never come back inside “ ”"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/writer, ebook-app/test/writer-language.test.ts]
depends_on: [p6-f12-03-writer-keeps-the-book-language]
milestone: D
repo: ebook-app
severity: Medium
source: review of p6-f12-03-writer-keeps-the-book-language round 1, 2027-01-02 (finding 4)
created: 2027-01-02
---

# p6-f12-03-writer-keeps-the-book-language.m3-own-titles-unquoted — The titles the writer writes never come back inside “ ”

## INDEX
1. [Goal](#goal)
2. [Findings, verbatim](#findings-verbatim)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

`p6-f12-03-writer-keeps-the-book-language`'s “ ” line exempts only "the chapter, section and part titles you write". The book's own title, case titles and how-to
step titles are not exempted, so a Hindi outline may come back titled `“पायथन की शुरुआत”`, and the cover prints the quotes. This card
widens the exemption in the prompt and adds a check in code. Test-first: commit the failing tests before the code.

## Findings, verbatim

Round 1 verdict of `p6-f12-03-writer-keeps-the-book-language` (PASS, in its §Review), row copied word for word:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | src/modules/writer/prompts/shared.ts:34 | The line puts "titles of books, songs or programs" inside “ ”. It exempts only "the chapter, section and part titles you write". The book's own title, case titles and how-to step titles are not exempted (known-issues-f12 round 2, finding 6, is only partly covered). I have not tested this on a real model. | A Hindi outline could come back with title `“पायथन की शुरुआत”`. The cover would then print the quotes, since the assembled cover title is `outline.title`. No check catches it. |

## Acceptance criteria

- [ ] AC1 — Given a Hindi profile, then the “ ” line exempts every title the writer writes: the book's title, chapter, section
  and part titles, case titles and how-to step titles; an English profile's prompts are unchanged (`p6-f12-03` AC2).
- [ ] AC2 — Given an answer whose title of any of those kinds is wrapped whole in one “ ” pair (`“पायथन की शुरुआत”`), then the
  writer returns it without the pair (`पायथन की शुरुआत`), with no more `ai-text` calls; a title with a quote inside it
  (`“Hello” कहना सीखें`) comes back as written.
- [ ] AC3 — The tests of `test/writer.test.ts`, `-case`, `-how-to`, `-picture` and `test/writer-language.test.ts` pass with no edit.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `projects/ebook-generator/board/done/p6-f12-03-writer-keeps-the-book-language.md` §Review, §Pre-flight | the verdict, and how the digit step and the prompt lines were built |
| `projects/ebook-generator/plans/feature-12-languages.md` §Languages interface (row writer rules), §Risks (rows 2, 3, 21) | the rules this card narrows |
| `projects/ebook-generator/specs/features/known-issues-f12.md` §p5-08-plan-f12-languages round 2, finding 6 | the finding this narrows |

## Out of scope

- Quotes inside running text → unchanged. Layout of titles → `layout`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: filed from `p6-f12-03-writer-keeps-the-book-language` round 1 (PASS) under `review-loop.md` §Follow-up cards, as the coordinator directed. Not claimed.
