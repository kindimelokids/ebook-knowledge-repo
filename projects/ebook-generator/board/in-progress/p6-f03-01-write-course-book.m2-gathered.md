---
id: p6-f03-01-write-course-book.m2-gathered
title: "Writer language check follow-ups from round 2: quoted English beside one Hindi word, Latin brand names in Hindi titles, six untested exclusion mutants"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/writer, ebook-app/test/writer.test.ts]
depends_on: [p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads, p6-f05-12-app-on-book-schema-2]
milestone: D
repo: ebook-app
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2027-01-02T01:27:22+0530
branch: card/p6-f03-01-write-course-book.m2-gathered
---

# p6-f03-01-write-course-book.m2-gathered — Writer language check follow-ups from round 2

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p6-f03-01-write-course-book.m1-gathered` round 2 (FAIL, 2026-12-30, `reviewer-code` Opus 5.5 at `high`): findings 4, 5 and 6, each row word for word (the verdict is on that card's `## Review`). The three Highs of that round are in the fix cards `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english`, `.f2-code-in-extras` and `.f3-masking-test`; this card runs after the last of them. It is a follow-up card, a chain of its own, so it starts from main once that chain has merged.

## Acceptance criteria

- [ ] AC1 — Round 2 finding 4 (Medium), word for word, below. Done when quoted English is not hidden by one Devanagari word outside the quotes: a text whose quoted letters are most of its letters is not accepted for the words outside, and the finding's three cases are refused, while the round 1 heading `मेनू में “Format Cells and Number Formatting” चुनें` stays accepted (the rule needs a measure that tells the two apart, and a note of what it is in the doc comment). The planned validator masks quotes the same way: record in the handoff log whether `p6-f12-02` needs the same change.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | src/modules/writer/checks.ts:46-49 (`counted`, whole-quote fallback only) | Quoted English counts only when it is the whole text. One Devanagari word outside the quotes hides any length of quoted English. This follows from AC1's chosen option and the documented rule, so it is Medium: a follow-up card. | Each of these is accepted: the title `“Excel Made Easy for Beginners” गाइड`; a back cover of three `“<English testimonial sentence>” — राम` paragraphs; and `“<English paragraph about Excel>” यह किताब।`. The planned validator masks quotes the same way. |

- [ ] AC2 — Round 2 finding 5 (Medium), word for word, below. This is a coordinator note: a brand name in a Hindi title costs one paid call and does not lose the part. Grade it with the data the three fix cards produce (how often a Hindi book's titles keep a Latin brand name, and what a re-ask does to them). Done when it is either fixed, so that the listed titles pass without letting an English title through (the listed titles and a plainly English one both tested), or closed with the evidence for leaving it and the line added to the doc comment.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Medium | src/modules/writer/checks.ts:59-66 (AC1 letter share, 0.5) | Correct Hindi titles and headings that keep one Latin brand name fall below half Devanagari letters. Master accepted them. This is AC1's own rule at work, the prompt asks for every word in Devanagari, and a re-ask can transliterate. So it costs one paid call and does not lose the part: Medium, for the coordinator to judge against "a paid regeneration on correct Hindi is a High". | Refused, where master accepted: `Microsoft Excel की बुनियादी बातें`, `JavaScript की मूल बातें` (5 of 15 letters), `Google Sheets और Excel में सूत्र`, `Word, Excel और PowerPoint सीखें`, and the heading group `Tally Prime में कंपनी बनाना / Ledger और Group / Voucher Entry / GST Reports देखना`. Accepted: bracketed terms, Excel MCQs, accounting tips/Q&A, and URL tips. |

- [ ] AC3 — Round 2 finding 6 (Medium), word for word, below. Done when a test fails for each of the six mutants: (a) to (f), each by its own test.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Medium | test/writer.test.ts (round 1 tests) vs checks.ts:36-39, 49, 65 | Six mutants of the new exclusions pass all 58 writer tests. | (a) The `|=\S+` alternative dropped: a call-free formula such as `=Sheet2!B3*Rate` is counted, unnoticed. (b) The fallback counts the raw text instead of `withoutTerms(text)`: a wholly quoted option `“VLOOKUP”` becomes 7 English letters. (c) Devanagari allowed inside the bracket: a Hindi aside in brackets after Hindi drops out of the count. (d) `< 0.5` changed to `<= 0.5`: nothing tests a share of exactly half ("at least half"). (e) `#\S+`. (f) Single capital letters removed. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f03-01-write-course-book.m1-gathered.md` §Review | the verdict these rows come from |
| `ebook-app/src/modules/writer/checks.ts` | AC1 to AC3 |
| `ebook-app/test/writer.test.ts` | the tests to extend |

## Out of scope

- The three Highs: the fix cards `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english`, `.f2-code-in-extras`, `.f3-masking-test`.
- Counting Devanagari marks in the share (round 2 confirmed leaving them out is right for AC1).
- The other seven languages (feature 12) and the validator's `language` check (`p6-f12-02`).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (code and tests) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: written from `p6-f03-01-write-course-book.m1-gathered` round 2 FAIL, findings 4 to 6. Not claimed. `depends_on` the last fix card, so its tests and `checks.ts` are the base.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: depends_on re-pointed from the closed chain card `p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras` to the chain's open card `p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads` (split-code-cards.md §The held scope, step 2).
- 2026-12-31 planner: `depends_on` + `p6-f05-12-app-on-book-schema-2` (B), which shares `writer`/`book-model` with this card: the pair is ordered B first, not by a B card waiting on a later milestone (`plans/milestones.md` §Dependency conflicts). No criterion changed.
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: claimed.
