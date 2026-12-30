---
id: feature-05-practice
title: A book's practice follows its type, curriculum and length
flow: F5
priority: must
status: draft
spec: ../SPEC.md
parent: feature-05-book-types.md
created: 2026-12-31
---

# feature-05, practice — A book's practice follows its type, curriculum and length

> The practice part of [feature-05-book-types.md](feature-05-book-types.md), in a file of its own so that both stay
> within 300 lines (`p2-q4-practice-mix-by-type`, 2026-12-31). feature-05's terms, criteria and decisions hold here; its
> numbers continue: AC32 to AC41, D13 to D18. feature-05 AC19 points here for its counts. The evidence is
> `prototypes/book-quality-review/README.md` (I7, I9): a demo physics book with 5 MCQs and 3 open questions a chapter,
> no assertion-reason, case-based, numerical or long-answer item, worksheets with no answers, and filler.

## INDEX
1. [Acceptance criteria](#acceptance-criteria) — the contract; read first
2. [Changes other files need](#changes-other-files-need) — for the planner and the next spec edit of each
3. [User story](#user-story) and [States and edge cases](#states-and-edge-cases)
4. [Data in / data out](#data-in--data-out), [Assumptions](#assumptions), [Out of scope](#out-of-scope)
5. [Open questions](#open-questions) — D13 to D18, the card's owner questions 1 to 4 and two follow-ons, owner-delegated 2026-12-31
6. [Traceability](#traceability)

## Acceptance criteria

Terms. A *practice item* is an MCQ, an assertion-reason item, a QnA question, a short-answer, long-answer or case-based
item, or a worksheet task. *c* is the number of chapters on the contents page; *s* = floor(N / c), a chapter's share of
the pages ordered. *ceil* rounds up. *clamp(x, a, b)* is x, raised to a or lowered to b. A *formula* is an equation
between named quantities that a section states as something to use (such as 1/v + 1/u = 1/f, or P = VI). A *numerical*
is a QnA, short-answer or long-answer item whose model answer is a number, with or without a unit (feature-04-book-wide's
term, widened to the curriculum formats). A *curriculum book* is a course / workbook ordered with a curriculum
(feature-02 AC30); its *exam formats* are the formats and marks its syllabus list records for the board's exam (AC33).

### Counts (D13)

- **AC32** — Given a course / workbook, reference / case book or how-to / guide with extras ordered, when a chapter's
  extras are counted, then it holds: 3 tips; 4 checklist statements; clamp(s, 5, 15) MCQs; and, if it is not a
  curriculum book, clamp(ceil(s / 2), 3, 8) QnA questions. A worksheet is AC37's. Only the extras ordered are there
  (feature-05 AC18). Must hold: N = 62, c = 8 (the demo book's size), so s = 7: 7 MCQs and 4 QnA a chapter; N = 24,
  c = 7: s = 3, so 5 MCQs and 3 QnA, D4's old numbers; s = 30: 15 MCQs and 8 QnA, the ceilings.

### Formats of a curriculum book (D14)

- **AC33** — Given a curriculum book with MCQs ordered, when a chapter's MCQs are counted, then they are AC32's number,
  of which clamp(ceil(s / 4), 2, 4) are assertion-reason items when its exam formats include them. Given QnA ordered,
  then the chapter holds no plain QnA but, for each of these exam formats the list records, under its own heading in
  this order: clamp(ceil(s / 2), 3, 8) short-answer items; clamp(ceil(s / 6), 1, 3) long-answer items; clamp(ceil(s /
  8), 1, 2) case-based items, each a passage on the chapter's topic followed by 2 to 4 questions on it. Each item shows
  its marks, as the list records them for its format. Must hold: the example list (feature-02 AC30's CBSE Science 086,
  Class 10), N = 62, c = 8: 7 MCQs of which 2 assertion-reason, 4 short-answer, 2 long-answer, 1 case-based item a
  chapter; its exam formats are those of the board's sample paper (Assumption A8).
- **AC34** — Given a chapter of a curriculum book with QnA ordered, one of whose sections teaches a formula, when its
  items are counted, then at least clamp(ceil(s / 3), 2, 6) of its short- and long-answer items are numericals, and
  each numerical's model answer in the answer key is set out in AC36's five parts. Must hold: s = 7, a chapter teaching
  the mirror formula: at least 3 numericals. A chapter whose sections teach no formula needs none.
- **AC35** — *Error path:* Given a curriculum book whose syllabus list records no exam format, when its extras are
  written, then the book gets AC32's MCQs and QnA as if it had no curriculum, and the order's record says so for the
  admin (feature-02 AC41 keeps the list); one that records none of AC33's three QnA formats gets AC32's QnA in the QnA
  place. An exam format outside AC33's five is not offered in v1 (Out of scope).

### Worked examples (D15)

- **AC36** — Given a chapter of any type but a children's picture book, when it is laid out, then every numbered
  section (or how-to step) that teaches a formula holds at least one example headed "Worked example", in these five
  parts, each under its label, in this order: **Given** (each known value with its unit, and what is asked);
  **Formula** (the formula used, as the section states it); **Substitution** (the formula with the given values in,
  as one arithmetic expression); **Answer** (a number, with its unit if it has one, at the significant figures of the given values);
  **Check** (the answer's unit worked from the formula's units, the answer put back into the formula, or an estimate).
  The parts are named so that feature-04-book-wide AC34's solver can compute Substitution without an AI and compare
  it with Answer by that check's rule (to Answer's significant figures, or within 1%). Must hold: Given u = -30 cm, f = -20
  cm (a concave mirror), find v; Formula 1/v + 1/u = 1/f; Substitution 1 / (1/(-20) - 1/(-30)); Answer v = -60 cm;
  Check 1/(-60) + 1/(-30) = -1/20 = 1/f. Must fail: I6's "work through a numerical example" with none after it.

### Worksheet (D16)

- **AC37** — Given worksheets ordered, when a chapter is written, then it has a worksheet only if it teaches
  something to fill in or draw, and a worksheet holds 2 to 6 tasks, each of one of these kinds: complete a table, fill
  the blanks in sentences, match two lists, plot a graph from given values, draw a diagram the chapter teaches; each
  task has room to write or draw in, and its answer in the key (a drawing's answer names what a correct drawing shows).
  No worksheet holds a field for the reader's name, date, class or roll number. A chapter without one goes from its
  tips to its MCQs (feature-05 AC18's order); its opener and contents line name only the extras it holds (AC40). A picture book's
  one worksheet (feature-05 AC17) follows the same rules, a free drawing ("draw what you liked") not being a task.
  Must fail: a worksheet of plain open questions (those are QnA); I9's name and date fields.

### Answers (feature-05 AC20 kept)

- **AC38** — Given a book with practice items, when its answer key is read, then every practice item in the book has
  its answer there, under its chapter (a picture book's under "Let's talk and play"), in the item's order: an MCQ's or
  assertion-reason item's letter; a QnA, short- or long-answer item's model answer; each of a case-based item's
  questions answered; each worksheet task's answer. No answer is printed with its question (feature-05 AC20).
  Must fail: I7's worksheets, which had no answers.

### Layout text in every chapter (D17)

- **AC39** — Given any chapter, when it is laid out, then the template adds to it no sentence of its own: the only
  text it prints in every chapter whatever the content is the labels AC40 keeps. Must fail: any of AC40's dropped items
  printed; a sentence printed the same in every chapter that is not a kept label.
- **AC40** — Given the layout text the demo book printed in every chapter (`ebook-app/demo/src/html.js` at app master
  `dc41b31`, read 2026-12-31; I9), when a chapter is laid out, then each is kept or dropped as below.

| # | Printed in every chapter | Kept or dropped |
|---|---|---|
| L1 | Beside the tips: "How to use these", a fixed sentence on trying one tip a week (I9's repeated tip box) | Dropped |
| L2 | The worksheet's name and date fields with their blank boxes | Dropped (AC37) |
| L3 | Beside the MCQs: "Answers", a fixed sentence sending the reader to the answer key | Dropped; the contents page lists the key (feature-05 AC7) |
| L4 | Beside the QnA: "Your own words", a fixed sentence on how to answer; a blank write-in box under every question | Dropped, both; room to write is a worksheet's only (AC37) |
| L5 | Beside the checklist: "Next step", a fixed sentence on re-reading a section (the self-check prompt) | Dropped |
| L6 | On the opener and contents: one line naming the chapter's extras | Kept, naming only the extras that chapter holds |
| L7 | Each extra's heading, the checklist's columns (Yes, Partly, Not yet), "Tip" and "Key point", "Chapter n", running heads | Kept: each labels content on the page |
| L8 | The answer key's one note on how to read it | Kept, once in the book, not per chapter |

- **AC41** — *Error path:* Given a generated, fixed or rewritten version with a chapter outside AC32 to AC34's
  numbers, a curriculum book's item of a format its list does not record or without its marks, a formula section with
  no worked example or one missing any of AC36's parts, a worksheet breaking AC37, or a practice item with no answer
  in the key, when it is validated, then it fails feature-04 AC8 or AC9, the entry naming the chapter and the rule,
  and feature-05 AC28 applies: the part is regenerated, and if it still fails, the attempt fails.

## Changes other files need

Recorded for the planner (who reads [known-issues-f05.md](known-issues-f05.md)) and each file's next spec edit; this
card's modules do not hold them.

| File | Change |
|---|---|
| feature-04-validator AC8 | Counts per chapter by AC32 to AC34, s from N and c; a worksheet only where AC37 puts one (0 or 1) |
| feature-04-validator AC9 | A formula section's worked example and its five parts (AC36); AC39's dropped text |
| feature-04-book-wide AC34 | The solver also computes each worked example's and numerical key's Substitution (AC36, AC34) |
| feature-02-order-curriculum AC41 | A syllabus list records its board's exam formats (of AC33's five) with marks, each citing a source, the board's sample paper first |
| feature-03 (generation) | The writer is given s, the exam formats and AC36's parts (`writer`, `generation`) |
| SPEC.md F2 step 2; feature-02 AC6 | D4's fixed numbers and "worksheets after each chapter" become AC19's counts and AC37's worksheet where a chapter has something to fill in or draw |
| feature-07, R47, GLOSSARY "Part" | A curriculum book's exam formats sit in the QnA place and are edited and rewritten as its QnA; GLOSSARY gains this file's terms (practice item, s, formula, exam formats, worked example) |

## User story

As a user ordering a course for an exam, I want its practice to be the kinds of question the exam asks, enough of them
for the book's length, with every answer and a worked example for each formula, and no empty forms, so that the book
prepares me for the exam and every page is worth printing.

## States and edge cases

| State | What the user sees | Notes |
|---|---|---|
| empty | — | Practice runs only with extras ordered (feature-02 AC6) or a formula taught (AC36) |
| loading | The progress page's writing stage (F3) | feature-03 |
| partial | — | A chapter's extras are delivered whole or regenerated |
| error (recoverable) | Nothing; the part is regenerated | AC41; feature-05 AC28 |
| error (fatal) | The order's failure path (F3) | AC41 |
| success | Each chapter's practice in AC32 to AC38's numbers and formats | AC32 to AC40 |

Edge cases: c larger than N (s below the floors: the floors hold); worksheets ordered where no chapter teaches anything
to fill or draw (no worksheet in the book; the order still records the choice, D16); a curriculum book with only MCQs
ordered (AC33's MCQs, no QnA formats); a how-to book teaching a formula (AC36 holds); a picture book (AC32 to AC34 do
not apply, D18).

## Data in / data out

**In:** the order's type, N, the extras ordered, the curriculum and its syllabus list's exam formats (feature-02 AC30,
AC41); the chapters and sections written. **Out:** each chapter's practice items, worked examples and worksheet, and
the answer key. **Persisted:** with the version's content (feature-05 Data in / data out); s is recomputed from N and c.

## Assumptions

- **A8** — CBSE Science (086), Class X, 2026-27 asks MCQs and assertion-reason items of 1 mark, short items of 2 marks (Q25, Q33),
  numericals (Q35, Q37) of 3 marks, a case-based item (Q38, a passage then questions) of 4 marks and long items (Q39)
  of 5 marks, as its sample paper shows: https://cbseacademic.nic.in/web_material/SQP/ClassX_2026_27/Science-SQP.pdf (read 2026-12-31; it says
  the design is unchanged for 2026-27). A class 9, 11 or 12 paper is `UNVERIFIED` here: none was read.
- **A9** — More practice takes pages from teaching within N to N+2 (feature-05 AC27). The floors are D4's old counts,
  so a small book is no heavier, except a curriculum book's long-answer and case-based items; feature-02 D9's page
  figures include the extras' share, so the admin's figures carry it. That the fit holds is `UNVERIFIED` until
  measured (`p4-measure-quality-check-cost` measures the checks' cost, not this).
- **A10** — The floors and ceilings in AC32 to AC34 are a choice under D13, not research: no source was read for how
  many items an exam book prints per chapter. The reference book in the review held 40-60 solved examples in 171 pages
  (`prototypes/book-quality-review/README.md` §What was reviewed); a 62-page book at these numbers holds about 3 worked
  numericals in a formula chapter, plus its worked examples.

## Out of scope

- Exam formats outside AC33's five (such as a map item or a competency item by another name), and boards other than
  CBSE → when a second curriculum is added (feature-02 D6).
- Label-a-diagram tasks: a worksheet has no image place (feature-05 AC10); diagrams are `p4-adr-drawn-diagrams`.
- The template's code and the course template's look → the planner, after review (`layout` module); the checks
  themselves → feature-04.
- The demo (`ebook-app/demo`) is not changed by this file; it is evidence only.

## Open questions

None open. D13 to D16 are the card's owner questions 1 to 4, each taken as its recommended option under the owner's
standing instruction (owner-delegated 2026-12-31: recommended option); D17 and D18 are the card's AC4 and AC5, taken
the same way. All are for the owner's next bulk review. D4 (feature-05) was the owner's own from 2026-12-23: D13
supersedes it for course, case and how-to books and keeps it for the picture book.

| # | Question | Blocks | Decided | Answer |
|---|---|---|---|---|
| D13 | How many practice items a chapter? (card Q1) | AC32 | owner-delegated 2026-12-31: recommended option | (a) scaled with the pages, s = floor(N / c), with a floor and a ceiling per chapter; tips (3) and checklist (4) stay. Weighed: (b) D4's fixed counts — I7's thin practice in a long book. Numbers: A10 |
| D14 | Formats for a course book with a curriculum? (card Q2) | AC33 to AC35 | owner-delegated 2026-12-31: recommended option | (a) the formats that curriculum's exam uses, with marks (CBSE: MCQ, assertion-reason, short, long, case-based, numerical). Weighed: (b) MCQ and QnA only — I7's missing formats stay missing |
| D15 | Worked examples? (card Q3) | AC36, AC34 | owner-delegated 2026-12-31: recommended option | (a) required in each section teaching a formula, as given, formula, substitution, answer, check. Weighed: (b) optional — I6's promised example missing, nothing for the solver to check |
| D16 | Worksheet? (card Q4) | AC37 | owner-delegated 2026-12-31: recommended option | (a) only where the chapter has something to fill in or draw, answers in the key, no name or date fields. Weighed: (b) as now — I7's answerless worksheets and I9's forms stay. A book may hold none though ordered |
| D17 | Each item of layout text printed in every chapter (card AC4) | AC39, AC40 | owner-delegated 2026-12-31: recommended option | Drop every fixed sentence (L1 to L5); keep labels of content on the page (L6 to L8). Weighed: keep the side boxes for the page's look — I9's third of pages in scaffolding |
| D18 | feature-05's other types (card AC5) | AC32, AC36, AC37 | owner-delegated 2026-12-31: recommended option | Case and how-to books take D13's counts with MCQs and QnA (no curriculum is offered for them, feature-02 D5), D15 and D16; the picture book keeps D4's numbers once per book, and D16. Weighed: D4 kept for case and how-to (thin practice there too); a picture book scaled by N (24 MCQs in a 24-page picture book) |

## Traceability

| AC | Source |
|---|---|
| AC32 | `prototypes/book-quality-review` I7; owner-delegated 2026-12-31 (D13, D18; A10); feature-05 AC18, D4 (superseded); feature-04 AC8 |
| AC33 | I7; owner-delegated 2026-12-31 (D14); A8 (CBSE sample paper URL); feature-02 AC30, AC41 |
| AC34 | I6, I7, I10; owner-delegated 2026-12-31 (D14, D15); A8 (Q35, Q37); feature-04-book-wide AC34 |
| AC35 | owner-delegated 2026-12-31 (D14); feature-02 AC41 |
| AC36 | I6; owner-delegated 2026-12-31 (D15, D18); feature-04-book-wide AC33, AC34 |
| AC37 | I7, I9; owner-delegated 2026-12-31 (D16, D18); feature-05 AC17 |
| AC38 | feature-05 AC20, Q7; R33; I7 |
| AC39, AC40 | I9; `ebook-app/demo/src/html.js` (app `dc41b31`); owner-delegated 2026-12-31 (D17); feature-05 AC1, AC7 |
| AC41 | SPEC F5 failure modes; feature-04 AC8, AC9; feature-05 AC28; R49 |
