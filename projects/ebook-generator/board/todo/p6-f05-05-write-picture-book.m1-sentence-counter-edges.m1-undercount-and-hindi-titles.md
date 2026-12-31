---
id: p6-f05-05-write-picture-book.m1-sentence-counter-edges.m1-undercount-and-hindi-titles
title: "Picture-book sentence counter: fewer undercounts after an ambiguous abbreviation, and the common Hindi titles"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/writer/checks.ts, ebook-app/test/writer-picture.test.ts]
depends_on: [p6-f05-05-write-picture-book.m1-sentence-counter-edges]
milestone: side
repo: ebook-app
severity: Medium
source: review of p6-f05-05-write-picture-book.m1-sentence-counter-edges round 1, 2026-12-31 (findings 1 and 3)
claimed_by: 
claimed_at: 
branch: card/p6-f05-05-write-picture-book.m1-sentence-counter-edges.m1-undercount-and-hindi-titles
created: 2026-12-31
---

# p6-f05-05-write-picture-book.m1-sentence-counter-edges.m1-undercount-and-hindi-titles — Undercounts after an ambiguous abbreviation, and Hindi titles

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

Gathered: Medium 1 and Low 3 of `p6-f05-05-write-picture-book.m1-sentence-counter-edges` round 1 (PASS). `sentencesIn`
(`src/modules/writer/checks.ts`) decides that a full stop after a single capital letter, "St", "Jr", "Sr" or a dotted
abbreviation ends a sentence only when the next word is in a closed list of starters (`STARTERS`). Any other next word (a name,
"Everyone", "Mom", "Yum") is read as a name the abbreviation introduces, so the count drops and a page of 4 sentences gets
through. Reduce those undercounts, for example by treating a capitalised next word followed by a verb-like word as a sentence
start, or by another approach that its tests justify. Also add the common Hindi titles (श्री, श्रीमती, कु.) to the titles that
never end a sentence. Test-first: commit the failing tests before the code.

## Findings, verbatim

Round 1 verdict of `p6-f05-05-write-picture-book.m1-sentence-counter-edges` (in its §Review), rows copied word for word:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/writer/checks.ts:262-273 (`STARTERS`), :294-299 | The closed starter list is narrow. After a single capital letter, St, Jr, Sr or a dotted abbreviation, any next word outside the list (a name, "Everyone", "Mom", "Yum") reads as a name the abbreviation introduces, so the sentence is not ended. The error is always an undercount. An undercount never refuses a valid page. It can let an over-long page through, but only when the page really has 4 or more sentences and the count drops to 3 or fewer. The card accepts this one case in its own comment ("the letter A. Pip ran."). | "Pip lives on Elm St. Pip likes it. Bo too. Cat too." has 4 sentences and counts 3, so it is accepted. "Pip ate Vitamin C. Yum! Pip grew. Pip ran." has 4 and counts 3. "Pip got up at 7 a.m. Everyone cheered. Bo ate. Cat ran." has 4 and counts 3. "Pip said A. Bo said B. Cat said C." has 3 and counts 1, which is harmless. The validator's sentence check (feature-04 AC14) would catch these later. |
| 3 | Low | checks.ts:272 | Hindi titles other than "डॉ" are not in `TITLES`. This is not in the card's scope. | In a Deva book, "श्री. राम आए। वह हँसे।" counts 3 for 2 sentences, so the page is refused. |

## Acceptance criteria

- [ ] AC1 — Medium 1: each of the pages the finding lists counts its real number of sentences ("Pip lives on Elm St. Pip likes it. Bo
  too. Cat too." 4, "Pip ate Vitamin C. Yum! Pip grew. Pip ran." 4, "Pip got up at 7 a.m. Everyone cheered. Bo ate. Cat ran." 4),
  with a test per page. The rule is chosen, stated in `sentencesIn`'s comment, and does not make a name that an abbreviation
  really introduces ("St. Bernard barked.", "A. A. Milne smiled.", "J. R. Smith waved.", "Bob Jr. and Sam Sr. waved.") end a
  sentence: every test of `test/writer-picture.test.ts` passes under it.
- [ ] AC2 — Low 3: in a Devanagari book "श्री. राम आए। वह हँसे।" counts 2, and the same for "श्रीमती." and "कु.", with a test per title
  and a test that a Hindi sentence that ends in a full stop after another word still ends there.
- [ ] AC3 — Every test of `test/writer-picture.test.ts` passes, and the tests of AC1 and AC2 were committed failing before the code.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `projects/ebook-generator/board/done/p6-f05-05-write-picture-book.m1-sentence-counter-edges.md` §Review | the round 1 verdict |
| `ebook-app/src/modules/writer/checks.ts` (`TITLES`, `AMBIGUOUS`, `STARTERS`, `abbreviationStop`, `sentencesIn`) | the code |
| `ebook-app/test/writer-picture.test.ts` (the sentence tests) | its tests |

## Out of scope

- The validator's own sentence check (feature-04 AC14) → `p5-03`'s cards. Languages other than English and Hindi → feature 12.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: filed from `p6-f05-05-write-picture-book.m1-sentence-counter-edges` round 1, findings 1 and 3 (coordinator instruction). Not claimed.
