---
id: p6-f03-05b-match-the-approved-course-layout.m2-hindi-wording-review
title: "A Hindi speaker reviews the machine-made Hindi of the course book's notes, answer-key line and short extras names"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/languages/catalogue/f03, ebook-app/test/layout.test.ts]
depends_on: [p6-f03-05b-match-the-approved-course-layout.m1-gathered]
repo: ebook-app
severity: Medium
source: review of p6-f03-05b-match-the-approved-course-layout.m1-gathered rounds 1 and 2, 2026-12-31, Notes
created: 2026-12-31
milestone: side
---

# p6-f03-05b-match-the-approved-course-layout.m2-hindi-wording-review — Hindi wording reviewed

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f03-05b-match-the-approved-course-layout.m1-gathered` round 1 and round 2, 2026-12-31, Notes, verbatim: "Hindi
wording needs a Hindi speaker's review." / "Not verified: ... the Hindi wording still needs a Hindi speaker's review."

That card added 18 `book.*` keys to `catalogue/f03/hi.ts` (the five extras' side notes, the answer key's two opening sentences, the
five short extras names and `book.list.and`), machine-made and marked there with a comment "Machine-made, for a Hindi speaker's
review". Concrete failure: a Hindi book prints wording no Hindi speaker has read, on every chapter's extras pages, its opener and
contents, and its answer key.

## Acceptance criteria

- [ ] AC1 — Each of the 18 keys is read by a Hindi speaker (ask Amit, with `AskUserQuestion`, who reviews; never guess a wording),
  and the wording they approve or correct is in `hi.ts`; the handoff log records who reviewed and on which date.
- [ ] AC2 — The "Machine-made" comment is gone from `hi.ts`; `test/layout.test.ts`'s Hindi expectations of the short extras line
  (test "p6-f03-05b.m1 AC3") match the approved wording, and the layout and languages-catalogue tests pass.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/languages/catalogue/f03/en.ts`, `hi.ts` (the `book.note.*`, `book.answerKey.note.*`, `book.extras.short.*`, `book.list.and` keys) | the wordings |
| `ebook-app/test/layout.test.ts` (tests "p6-f03-05b.m1 AC1" and "AC3") | the Hindi expectations |

## Out of scope

- Any other key's Hindi; the English wording (the approved sample's).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`. Author: `implementer`.
- Round 1: pending
- Round 2: pending — fresh

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: filed from `p6-f03-05b-match-the-approved-course-layout.m1-gathered` rounds 1-2 notes,
  by the coordinator's instruction (Medium follow-up). Not claimed.
