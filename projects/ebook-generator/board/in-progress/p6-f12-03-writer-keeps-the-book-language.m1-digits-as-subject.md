---
id: p6-f12-03-writer-keeps-the-book-language.m1-digits-as-subject
title: "The writer keeps digits shown as the subject, inside “ ” or marked code, as written"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/writer, ebook-app/test/writer-language.test.ts]
depends_on: [p6-f12-03-writer-keeps-the-book-language]
milestone: D
repo: ebook-app
severity: Medium
source: review of p6-f12-03-writer-keeps-the-book-language round 1, 2027-01-02 (finding 1)
created: 2027-01-02
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2027-01-02T04:05:59+0530
branch: card/p6-f12-03-writer-keeps-the-book-language.m1-digits-as-subject
---

# p6-f12-03-writer-keeps-the-book-language.m1-digits-as-subject — The writer keeps digits shown as the subject, inside “ ” or marked code, as written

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

The writer turns every digit the AI writes in a script's own form into 0-9 (`p6-f12-03-writer-keeps-the-book-language`, feature-12 AC9). That also turns digits that are
the book's subject: a Hindi counting book's “१”, an MCQ about Devanagari numerals, and code inside ⟦ ⟧. **Decision:** digits inside “ ” (U+201C … U+201D) or inside ⟦ ⟧ marked code are the subject and stay as written; every other digit `\p{Nd}` outside 0-9 becomes 0-9. Owner-delegated 2027-01-02: recommended option, reversible, listed for the owner's gate (`specs/features/known-issues-f12.md` §p6-f12-03 round 1, finding 1).
Test-first: commit the failing tests before the code.

## Findings, verbatim

Round 1 verdict of `p6-f12-03-writer-keeps-the-book-language` (PASS, in its §Review), row copied word for word:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/writer/digits.ts:11-29 (the rule itself is spec AC9 and f12 plan writer rule (c)) | Every `\p{Nd}` digit in every Text becomes 0-9. That includes digits shown as the subject, digits inside “ ” and digits inside marked code. The code does what the plan says. The gap is in AC9, which makes no exception for digits that are the subject. | I checked this on the fake. A Hindi counting book's paragraph `हिंदी अंक “१” को एक और “२” को दो पढ़ते हैं।` comes back as `“1” को एक … “2” को दो`. The MCQ "दो का हिंदी अंक कौन-सा है?" gets options `1,2,3,4`, so its answer is meaningless. Marked code `⟦int("४२")⟧` becomes `int("42")`, although the marking line says to write code exactly. So no Hindi or English book can ever show a Devanagari numeral. Only the owner can change this: it needs an AC9 or known-issues-f12 entry. |

## Acceptance criteria

- [ ] AC1 — Given a Hindi chapter whose paragraph reads `हिंदी अंक “१” को एक और “२” को दो पढ़ते हैं।`, when the writer takes the answer, then
  the paragraph comes back byte for byte; a digit in the same Text outside the “ ” (`अध्याय ३`) still becomes `3`.
- [ ] AC2 — Given MCQ options written inside “ ” (`“१”`, `“२”`, `“३”`, `“४”`), then they come back as written; given marked code
  `⟦int("४२")⟧`, then after the marks are taken off it reads `int("४२")`, and in a Latin-script book, where nothing is marked, digits
  inside “ ” stay too.
- [ ] AC3 — A “ with no closing ” in its Text keeps nothing: its digits become 0-9 as before; the pairing is stated in the code's
  comment (the nearest ” after a “, in one Text), and AC3 and AC4 of `p6-f12-03-writer-keeps-the-book-language` still pass unchanged.
- [ ] AC4 — The decision above is recorded on this card's handoff log and in `known-issues-f12.md`, and the tests of
  `test/writer-language.test.ts`, `test/writer.test.ts`, `-case`, `-how-to` and `-picture` pass.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `projects/ebook-generator/board/done/p6-f12-03-writer-keeps-the-book-language.md` §Review, §Pre-flight | the verdict, and how the digit step and the prompt lines were built |
| `projects/ebook-generator/plans/feature-12-languages.md` §Languages interface (row writer rules), §Risks (rows 2, 3, 21) | the rules this card narrows |
| `projects/ebook-generator/specs/features/known-issues-f12.md` §p6-f12-03 round 1, finding 1 | the decision |
| `projects/ebook-generator/specs/features/feature-12-languages.md` §Acceptance criteria (AC9, AC22a) | the rule narrowed |

## Out of scope

- Masking in `validator`'s `language` check → `p6-f12-02`. Digits a user types → `languages`, `orders` (unchanged).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: filed from `p6-f12-03-writer-keeps-the-book-language` round 1 (PASS) under `review-loop.md` §Follow-up cards, as the coordinator directed. Not claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: decision recorded as directed: digits inside “ ” (U+201C … U+201D) or inside ⟦ ⟧ marked code are the subject and stay as written; every other digit `\p{Nd}` outside 0-9 becomes 0-9. Owner-delegated 2027-01-02: recommended option, reversible, listed for the owner's gate (`specs/features/known-issues-f12.md` §p6-f12-03 round 1, finding 1).
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: claimed.
