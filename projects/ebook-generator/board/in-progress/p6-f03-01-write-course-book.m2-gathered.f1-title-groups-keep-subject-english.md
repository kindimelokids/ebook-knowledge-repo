---
id: p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english
title: "Fix surviving finding: spoken-English titles and headings are refused (round 2 High 1); how-to running text and story pages unpinned (Medium 2, folded)"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/writer, ebook-app/test/writer.test.ts]
depends_on: []
repo: ebook-app
severity: High
parent: p6-f03-01-write-course-book.m2-gathered
depth: 1
source: review of p6-f03-01-write-course-book.m2-gathered round 2, 2027-01-02
created: 2027-01-02
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2027-01-02T02:46:12+0530
branch: card/p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english
---

# p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english — fix surviving finding: title-groups-keep-subject-english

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

Paste the reviewer's row and its concrete failure from `p6-f03-01-write-course-book.m2-gathered`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

Round 2, finding 1 (High):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/writer/checks.ts:109, 130-134 (the `Titles` doc comment says "No English is taught there"), 207-208 (`chapterGroups` title and section headings) | The round 1 Critical is fixed for running text, tips, Q&A and callouts. The same class of defect survives in titles and headings, on the book type AC22a itself names. In a Hindi spoken-English book, a heading or title names the English being taught. The prompt (`prompts/shared.ts:34`) asks for that English to go inside “ ” while the title itself stays unquoted. So "no English is taught there" is false for this kind of book. Devanagari letters are undercounted because vowel signs are left out. As a result, one heading that is mostly quoted English outweighs the other Hindi headings, and the whole headings group is refused. The re-ask asks for "all of it in the Devanagari script". That contradicts f12 AC15's last sentence and AC22a: English shown as the subject stays in English letters. AC22 does not count headings at all. So the card's residual-risk line, "a title, heading … is refused once (a long quoted menu path or song title)", understates what happens. | I ran the fake writer on `chapterAnswer('hi',0)`, with the fake returning the same answer every call. I used the section headings `“How are you?” का सही जवाब` (masked), `“Thank you” और “Welcome”` (3 of 4 words, so counted whole) and `“Excuse me” कब कहें` (masked). At head this takes 3 calls and then throws `the section headings is not in Hindi: write all of it in the Devanagari script`. On base `cb63c4d` it is accepted in 1 call. The same happens with the grammar headings `“I am” और “I was”` / `“He is” और “He was”` / `अभ्यास`, and with the chapter title `“What is your name?” पूछना`: 3 calls and a throw at head, 1 call on base. A real model either writes the subject English in Devanagari (`“थैंक यू” और “वेलकम”` in a spoken-English book, against AC15) or keeps it, and then the chapter fails. |

Round 2, finding 2 (Medium), folded into this card verbatim as a coordinator exception to rule 6 (2027-01-02), in place of a follow-up card:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | test/writer.test.ts:1477, :1507 vs checks.ts:223 (`howToGroups` running text), :354 (`storyGroups`) | The card claims that set-apart English stays masked in a story page and in running text. Two over-marking mutants of that claim survive every suite. | If the how-to `'running text'` is turned into `{ titles: [...] }`, writer 110/110 and writer-how-to 40/40 still pass. If the story pages are turned into `{ titles: [p.text] }`, writer 110/110 and writer-picture 43/43 still pass. A later change that wrongly marks either group would refuse a quoted English dialogue there (the round 1 Critical again), and no test would catch it. |


## Reproduction

```sh
# in the app worktree at the parent's head 4676941, keys empty (DEEPSEEK_API_KEY= AI_API_KEY= ...):
# the fake writer answers every call with chapterAnswer('hi', 0) whose section headings are
#   “How are you?” का सही जवाब / “Thank you” और “Welcome” / “Excuse me” कब कहें
# or the grammar headings “I am” और “I was” / “He is” और “He was” / अभ्यास,
# or whose chapter title is “What is your name?” पूछना; then writer.writePart(spec, {kind: 'chapter', chapter: 0})
```

Observed 2027-01-02 (the round 2 reviewer): 3 calls, then `WriterError` `the section headings is not in Hindi: write all of it in the Devanagari script` (the title likewise); on base `cb63c4d`, 1 call.

## Acceptance criteria

Decision, owner-delegated 2027-01-02 (the coordinator; recommended option, reversible, on the owner's gate list): f12 AC15 and AC22a win in titles too. In title groups, Devanagari vowel signs (matras) count as Devanagari letters; each text is judged on its own, so one heading cannot fail the group; a title text counts whole, quotes included, only when no Devanagari word lies outside its quotes (on the back cover a byline after a dash does not count).

- [ ] AC1 — Given the reproduction, then each of its three answers (the spoken-English headings, the grammar headings, the chapter title `“What is your name?” पूछना`) is accepted in 1 call.
- [ ] AC2 — The **class** is addressed: every title group of every book type (book, chapter, section, step, case and part titles, the back cover) follows the decision; a title or back cover that is nothing but quoted English (the back cover's `“…” — राम` testimonials included) is still refused; the round 1 High 2 tests are updated to match, a case with several quotes is still refused so the first-quote-only mutant stays killed, and where `“Excel Made Easy” “for Beginners” गाइड` is now accepted the Pre-flight says why.
- [ ] AC3 — A regression check fails without the fix: the AC1 and AC2 tests fail on `4676941`.
- [ ] AC4 — Finding 2: a test fails when the how-to `'running text'` is given as titles, and one when the story pages are.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/writer/checks.ts` | the defect |
| `ebook-app/src/modules/writer/index.ts` | the back cover's group |
| `ebook-app/test/writer.test.ts` | the tests to extend |
| `projects/ebook-generator/board/done/p6-f03-01-write-course-book.m2-gathered.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- Matras in groups that are not titles (running text, extras, case parts, story pages): their counting is unchanged.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | <file:line, or the command and its result> | <yes/no> |

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending — **not** a reviewer who graded either round of `p6-f03-01-write-course-book.m2-gathered`
- Round 2: pending — fresh

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: created by split.sh from p6-f03-01-write-course-book.m2-gathered round 2 (depth 1).
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: claimed.
