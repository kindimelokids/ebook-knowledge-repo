---
id: p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english.m1-vote-and-phrase-headings
title: "Title-group follow-ups from round 1: the group vote lets half-English heading groups through; headings that are only the quoted phrases taught"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/writer, ebook-app/test/writer.test.ts]
depends_on: [p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english]
milestone: D
repo: ebook-app
created: 2027-01-02
claimed_by:
claimed_at:
branch:
---

# p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english.m1-vote-and-phrase-headings — Title-group follow-ups from round 1

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english` round 1 (PASS, 2027-01-02, `reviewer-code`): the reviewer's two notes for the coordinator, pasted word for word below. The parent judges each title alone, with its vowel signs counted. A title group is refused only when more than half of its titles fail. A title counts whole only when no Devanagari word stands outside its quotes. This card settles the two gaps that rule leaves. It is a follow-up card, a chain of its own, so it starts from main once that chain has merged.

Reviewer's notes, verbatim:

- The group vote matches the decision text but lets through more than one English heading in groups of 4 or more (3 of 6 English accepted, against f12 AC14; base refused it).
- For the coordinator: a section-headings group made only of quoted English phrases (`“Good morning” / “Good afternoon” / “Good night”`) is still refused, as on base and as AC2 requires; in a spoken-English book that chapter is asked 3 times and throws.

## Acceptance criteria

- [ ] AC1 — (a) The group vote. Done when a title group with more than one English title in it is refused, against f12 AC14. This includes a group of 6 headings with 3 in English, which the parent's vote accepts and base refused. One English title among Hindi ones still passes, and the parent's spoken-English headings (f12 AC15, AC22a) are still accepted in 1 call. Proposed (coordinator, 2027-01-02): refuse when more than one title fails, or when more than a third fail. Record in the doc comment which rule was chosen, and why.
- [ ] AC2 — (b) Headings that are only the quoted phrases taught. Done when a spoken-English chapter whose section headings are only quoted phrases (`“Good morning” / “Good afternoon” / “Good night”`) no longer throws after 3 asks, against f12 AC15, and a title or back cover of nothing but quoted English is still refused elsewhere. Proposed (coordinator, 2027-01-02):
  - either, in title groups, a text that is only quoted phrases counts as subject English when the book's chapter running text teaches those phrases;
  - or the prompt asks for a Hindi word beside each phrase.

  If the prompt route is taken, its file (`writer/prompts/`) is inside the `writer` module; say in the handoff log which route was taken.
- [ ] AC3 — A test fails for each rule the card adds, and the Pre-flight lists the mutants tried as `- Mutant:` lines.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english.md` §Review, §Pre-flight | the verdict and the rule as built |
| `ebook-app/src/modules/writer/checks.ts` | `languageProblem`, `counted`, `Titles` |
| `ebook-app/src/modules/writer/prompts/shared.ts` | the Hindi set-apart lines (AC2, prompt route) |
| `ebook-app/test/writer.test.ts` | the tests to extend |
| `projects/ebook-generator/specs/features/feature-12-languages.md` §Acceptance criteria (AC14, AC15, AC22a) | the behaviour |

## Out of scope

- Running text, the extras, case parts and story pages: their rule is as on base.
- The validator's `language` check (`p6-f12-02`).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (code and tests) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`. Author: `implementer`.
- Round 1: pending

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: written from `p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english` round 1 PASS, the reviewer's two coordinator notes (coordinator 2027-01-02). Not claimed.
