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
> numbers continue: AC32 to AC41, D13 to D19. feature-05 AC19 points here for its counts. The evidence is
> `prototypes/book-quality-review/README.md` (I7, I9): a demo physics book with 5 MCQs and 3 open questions a chapter,
> no assertion-reason, case-based, numerical or long-answer item, worksheets with no answers, and filler.

## INDEX
1. [Acceptance criteria](#acceptance-criteria) — the contract; read first
2. [Changes other files need](#changes-other-files-need) — for the planner and the next spec edit of each
3. [User story](#user-story) and [States and edge cases](#states-and-edge-cases)
4. [Data in / data out](#data-in--data-out), [Assumptions](#assumptions), [Out of scope](#out-of-scope)
5. [Open questions](#open-questions) — D13 to D19, the card's owner questions 1 to 4, two follow-ons and round 1's worksheet fix, owner-delegated 2026-12-31
6. [Traceability](#traceability)

## Acceptance criteria

Terms. A *practice item* is an MCQ, an assertion-reason item, a QnA question, a short-answer, numerical, long-answer or
case-based item, or a worksheet task. *c* is the number of chapters on the contents page; *s* = floor(N / c), a
chapter's share of the pages ordered. *ceil* rounds up. *clamp(x, a, b)* is x, raised to a or lowered to b. A *formula*
is an equation between named quantities that a section states as something to use (such as 1/v + 1/u = 1/f, or
P = VI). A *curriculum book* is a course / workbook ordered with a curriculum (feature-02 AC30). Its *exam formats* are
those of these six its syllabus list records for the board's exam, each with its marks: MCQ, assertion-reason, short
answer (at one or two mark values), numerical, case-based, long answer. A *numerical* is an item whose model answer is
a number, with or without a unit; in a curriculum book it is the numerical format, its own items under its own heading
(feature-04-book-wide's term).

### Counts (D13)

- **AC32** — Given a course / workbook, reference / case book or how-to / guide with extras ordered, when a chapter's
  extras are counted, then it holds: 3 tips; 4 checklist statements; clamp(s, 5, 15) MCQs; and, if it is not a
  curriculum book, clamp(ceil(s / 2), 3, 8) QnA questions. A worksheet is AC37's. Only the extras ordered are there
  (feature-05 AC18). Must hold: N = 62, c = 8 (the demo book's size), so s = 7: 7 MCQs and 4 QnA a chapter; N = 24,
  c = 7: s = 3, so 5 MCQs and 3 QnA, D4's old numbers; s = 30: 15 MCQs and 8 QnA, the ceilings.

### Formats of a curriculum book (D14)

- **AC33** — Given a curriculum book with MCQs ordered, when a chapter's MCQs are counted, then they are AC32's number,
  of which clamp(ceil(s / 4), 2, 4) are assertion-reason items when its exam formats include them, numbered in among
  the other MCQs under the MCQs' one heading, with no heading of their own. Given QnA ordered,
  then the chapter holds no plain QnA but, for each of these exam formats the list records, under its own heading in
  this order: clamp(ceil(s / 2), 3, 8) short-answer items, split evenly between the list's two short-answer mark values
  when it records two (the odd one at the lower value); AC34's numericals; clamp(ceil(s / 8), 1, 2) case-based items,
  each a passage on the chapter's topic followed by 2 to 4 questions on it; clamp(ceil(s / 6), 1, 3) long-answer items.
  Every item shows its format's marks as the list records them, a numerical the numerical format's. Must hold: the
  example list (feature-02 AC30's CBSE Science 086, Class 10; formats as A8), N = 62, c = 8, s = 7, a chapter teaching
  the mirror formula: 7 MCQs of 1 mark, 2 of them assertion-reason of 1 mark; 2 short-answer items of 2 marks and 2 of
  3 marks; 3 numericals of 3 marks; 1 case-based item of 4 marks; 2 long-answer items of 5 marks: 40 marks. A chapter
  teaching no formula (life processes): the same without the numericals. Must fail: a numerical shown at 2 marks.
- **AC34** — Given a chapter of a curriculum book with QnA ordered and numerical among its exam formats, when its
  items are counted, then it holds exactly clamp(ceil(s / 3), 2, 6) numericals if one of its sections teaches a
  formula, and none if none does; each numerical's model answer in the answer key is set out in AC36's five parts. A
  short-answer or long-answer item's model answer is not a number alone (that item is a numerical). Must hold: s = 7,
  the mirror-formula chapter: 3 numericals of 3 marks.
- **AC35** — *Error path:* Given a curriculum book whose syllabus list records no exam format, when its extras are
  written, then the book gets AC32's MCQs and QnA as if it had no curriculum, no marks shown, and the order's record
  says so for the admin (feature-02 AC41 keeps the list). A list that records neither MCQ nor assertion-reason gives
  AC32's plain MCQs; one that records assertion-reason but not MCQ gives the rest of AC32's MCQs as plain MCQs, which
  AC41 does not fail; one that records none of short answer, numerical, case-based and long answer gives AC32's plain
  QnA in the QnA place; neither shows marks. An exam format outside the six is not offered in v1 (Out of scope).

### Worked examples (D15)

- **AC36** — Given a chapter of any type but a children's picture book, when it is laid out, then every numbered
  section (or how-to step) that teaches a formula holds at least one example headed "Worked example", in these five
  parts, each under its label, in this order: **Given** (each known value with its unit, and what is asked);
  **Formula** (the formula used, as the section states it); **Substitution** (the formula with the given values in,
  as one arithmetic expression); **Answer** (a number, with its unit if it has one, at the significant figures of the
  given values); **Check** (the answer's unit worked from the formula's units, the answer put back into the formula,
  or an estimate). The parts are named so that feature-04-book-wide AC34's solver can compute Substitution without an
  AI and compare it with Answer by that check's rule (to Answer's significant figures, or within 1%). Must hold: Given
  u = -30 cm, f = -20 cm (a concave mirror), find v; Formula 1/v + 1/u = 1/f; Substitution 1 / (1/(-20) - 1/(-30));
  Answer v = -60 cm; Check 1/(-60) + 1/(-30) = -1/20 = 1/f. Must fail: I6's "work through a numerical example" with
  none after it.

### Worksheet (D19, superseding D16)

- **AC37** — Given worksheets ordered, when the book is written, then every chapter of a course, case or how-to book
  holds exactly 1 worksheet (a picture book exactly 1, in "Let's talk and play": feature-05 AC17); given worksheets not
  ordered, no chapter holds one. A worksheet holds 2 to 6 tasks, each of one of these kinds: complete a table, fill
  the blanks in sentences, match two lists, plot a graph from given values, draw a diagram the chapter teaches; each
  task has room to write or draw in, and its answer in the key (a drawing's answer names what a correct drawing shows;
  a free drawing such as "draw what you liked" is not a task). No worksheet holds a field for the reader's name, date,
  class or roll number. Must hold: 8 chapters with worksheets ordered: 8 worksheets. Must fail: a chapter with none or
  two; a worksheet of plain open questions (those are QnA) or of 1 or 7 tasks; I9's name and date fields.

### Answers (feature-05 AC20 kept)

- **AC38** — Given a book with practice items, when its answer key is read, then every practice item in the book has
  its answer there, under its chapter (a picture book's under "Let's talk and play"), in the item's order: an MCQ's or
  assertion-reason item's one letter; a QnA, short- or long-answer item's model answer; a numerical's in AC36's five
  parts; each of a case-based item's questions answered; each worksheet task's answer. No answer is printed with its
  question (feature-05 AC20). Must fail: I7's worksheets, which had no answers.

### Layout text in every chapter (D17)

- **AC39** — Given any chapter, when it is laid out, then the template adds to it no sentence of its own: the only
  text it prints in every chapter whatever the content is the labels AC40 keeps. Must fail: any of AC40's dropped items
  printed; a sentence printed the same in every chapter that is not a kept label.
- **AC40** — Given the layout text the demo book printed in every chapter, or (L8) once in the book
  (`ebook-app/demo/src/html.js` at app master `dc41b31`, lines 49-66, read 2026-12-31; I9), when a chapter is laid
  out, then each is kept or dropped as below.

| # | Printed | Kept or dropped |
|---|---|---|
| L1 | Beside the tips: "How to use these", a fixed sentence on trying one tip a week (I9's repeated tip box) | Dropped |
| L2 | The worksheet's name and date fields with their blank boxes (labels the writer wrote, `w.fields`, laid out in every chapter) | Dropped (AC37) |
| L3 | Beside the MCQs: "Answers", a fixed sentence sending the reader to the answer key | Dropped; the contents page lists the key (feature-05 AC7) |
| L4 | Beside the QnA: "Your own words", a fixed sentence on how to answer; a blank write-in box under every question | Dropped, both; room to write is a worksheet's only (AC37) |
| L5 | Beside the checklist: "Next step", a fixed sentence on re-reading a section (the self-check prompt) | Dropped |
| L6 | On the opener and contents: one line naming the chapter's extras | Kept, naming only the extras that chapter holds |
| L7 | Each extra's heading, the checklist's columns (Yes, Partly, Not yet), "Tip" and "Key point", "Chapter n", running heads | Kept: each labels content on the page |
| L8 | The answer key's one note on how to read it (printed once) | Kept, once in the book, not per chapter |
| L9 | On the opener: "You will be able to", a box over the chapter's goals (html.js:49) | Dropped: feature-05 AC10's opener has no goals box |
| L10 | "Summary" over the chapter's summary (html.js:56) | Kept: labels feature-05 AC10's summary |
| L11 | The checklist's first column, "I can ..." (html.js:61) | Kept: labels the statements |
| L12 | "Worksheet", a side box over the worksheet's own instructions (html.js:58) | Kept: labels the instructions written for it |

- **AC41** — *Error path:* Given a generated, fixed or rewritten version, when it is validated, then a chapter
  outside AC32 to AC34's or AC37's numbers, or a curriculum book's item of a format its list does not record or
  without its format's marks, fails feature-04 AC8; a formula section with no worked example, or one missing any of
  AC36's parts, fails feature-04 AC9; a practice item whose answer AC38 lacks fails feature-04 AC10; each entry names
  the chapter and the rule, and feature-05 AC28 applies: the part is regenerated, and if it still fails, the attempt
  fails.

## Changes other files need

Recorded for the planners (in [known-issues-f05.md](known-issues-f05.md), tagged with each module) and each file's next
spec edit; this card's modules do not hold them.

| File | Change |
|---|---|
| feature-04-validator AC8 | It defers to feature-05's numbers; the check needs s (from N and c), the exam formats and their marks, and AC37's exactly 1 or 0 worksheets |
| feature-04-validator AC9 | A formula section's worked example and its five parts (AC36); AC39's dropped text |
| feature-04-validator AC10 | An answer check for each new format: an assertion-reason item has exactly one of its four letters marked; a short- or long-answer item a model answer that is not empty; a numerical a number (with its unit if any) in AC36's five parts; a case-based item an answer to each of its questions; a worksheet task an answer |
| feature-04-validator AC16a | The judge reads assertion-reason, short-answer, numerical, case-based and long-answer items as it reads MCQs, QnA and worksheet tasks |
| feature-04-book-wide AC34 | The solver also computes each worked example's and numerical's Substitution (AC36, AC34) |
| feature-02-order-curriculum AC41 | A syllabus list records its board's exam formats, of the six, each with its marks (short answer at one or two values), citing a source, the board's sample paper first |
| feature-03 (generation) | The writer is given s, the exam formats with marks and AC36's parts (`writer`, `generation`) |
| architecture/book-schema.md and book-schema.json (`book-model`) | The extras' counts set per book by AC32 to AC34 and AC37, not fixed: no `minItems`/`maxItems` of 5 on `Extras.mcqs` or of 3 on `.qna` (book-schema.json:379-382), and book-schema.md's "never, in any version" counts (:46-48) and field trace (:97-99) no longer naming 5 MCQs and 3 QnA; 3 tips, 4 checklist statements and 1 worksheet a chapter stay fixed (AC32, AC37); C6 (book-schema.md:184), which states AC19's old counts as a choice, is revised with them. `ExtrasMatchOrder` too: with QnA ordered a curriculum book holds its exam-format items in place of `qna` (AC33), and with QnA not ordered no exam-format item is allowed (AC41). One item kind per exam format (MCQ, assertion-reason, short answer, numerical, case-based, long answer), each carrying its marks; a case-based item's passage, with its 2 to 4 questions and an answer to each; a numerical's model answer in AC36's five parts. A worked example's five labelled parts (Given, Formula, Substitution, Answer, Check) in a section, and in a how-to step (AC36); a section holds only paragraphs, a figure and Tip/Key point callouts today. A worksheet task of each of AC37's kinds (matching two lists and plotting a graph have no `WorksheetItem` kind) with its answer (AC38; `WorksheetItem` holds none). What says a version is a curriculum book, with its exam formats and marks (AC33, AC41; `Profile` holds neither). This needs a **book-schema version bump**, made through an architecture card (Phase 4 kind, `reviewer-architecture`), not by a spec card; book-schema.md §Versioning names the fixed counts among what every 1.x consumer may rely on, so that card decides minor or major |
| `book-model` (app `src/modules/book-model/`, read at app master `2282d2b`) | Its built copy of the schema takes the bump (its book-schema.json:381 fixes `mcqs` at 5); `validate` (schema-check.ts) reads every count from the schema and fixes none of its own; types.ts names only `extrasOrdered`'s booleans; if the bump is major, the upgrade that reads every older 1.x document (§Versioning) |
| `writer` (`schemas.ts`, `prompts/shared.ts`, read at `2282d2b`) | schemas.ts copies the schema's `$defs` (`orderedExtras` takes `Extras.properties`, `chapterSchema` the section): each strict schema is to ask for this book's AC32 to AC34 counts and exam-format items, and `howToSchema`, which keeps only a step's `title` and `text`, its worked example; shared.ts's `EXTRA_WORDS` tells the model "exactly 5" MCQs and "exactly 3" QnA (:45-46); the case and how-to planners' per-extra sizing constants (case-plan.ts:10 `EXTRA_HUNDREDTHS`, howto-plan.ts:12 `EXTRA_HUNDREDTHS`, :24 `EXTRA_WORDS`) are sized for 5 MCQs and 3 QnA and are to follow AC32 to AC34's counts and the exam formats (bullet 9's sizing card measures them) |
| `orders` (`profile.ts` `profileOf`, :19-38) | Builds the `Profile`: it is to fill the bumped schema's curriculum and exam-format-with-marks fields from the order's syllabus list, or a curriculum book reaches the writer and validator as a plain one (AC35's fallback, silently) |
| `layout`, `render` (layout/types.ts `Extra`, `Section`, `WorksheetItem`, the `answer-key` page type :122-123; templates/course.ts; render's book.typ) | `Extra` holds tips, worksheet, mcqs, qna and checklist only, `Section` no worked example, `WorksheetItem` four kinds: each exam format under its heading with its marks, AC36's five labelled parts and AC37's task kinds need a place; the `answer-key` page holds only `mcqs` answers and `qna` model answers, and is to hold AC38's every answer: worksheet tasks', each new format's and a numerical's five parts |
| SPEC.md F2 step 2 | D4's fixed numbers (SPEC.md alone states them) become AC19's counts; feature-02 AC6's "worksheets after each chapter" stands (D19) |
| ANSWERS-F01-F06.md, D4's row | D4 recorded as superseded 2026-12-31 by D13 to D19 for course, case and how-to books, kept for the picture book |
| feature-07, R47, GLOSSARY "Part" | A curriculum book's exam formats sit in the QnA place and are edited and rewritten as its QnA; GLOSSARY gains this file's terms (practice item, s, formula, exam formats, worked example) |

Checked for this table and found unaffected (app master `2282d2b`): `orders`' form-model.ts (records the extras as
choices, no count; its `profileOf` is in the table), `validator` (its code names no extra or count; the feature-04 rows above say what its checks add), and
`generation`'s fit.ts, whose words-per-chapter floor uses the schema sample's extras (known-issues-f05 bullet 9's
sizing card measures the new practice).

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

Edge cases: c larger than N (s below the floors: the floors hold); worksheets ordered for a chapter with no table or
diagram (its worksheet uses blanks or matching, AC37); a curriculum book with only MCQs ordered (AC33's MCQs, no QnA
formats); a list without the numerical format (no numericals; worked examples still, AC36); a how-to book teaching a
formula (AC36 holds); a picture book (AC32 to AC34 do not apply, D18).

## Data in / data out

**In:** the order's type, N, the extras ordered, the curriculum and its syllabus list's exam formats (feature-02 AC30,
AC41); the chapters and sections written. **Out:** each chapter's practice items, worked examples and worksheet, and
the answer key. **Persisted:** with the version's content (feature-05 Data in / data out); s is recomputed from N and c.

## Assumptions

- **A8** — CBSE Science (086), Class X, 2026-27: the sample paper,
  https://cbseacademic.nic.in/web_material/SQP/ClassX_2026_27/Science-SQP.pdf (opened and its text read 2026-12-31),
  has 39 questions and 80 marks in three sections by subject: A Biology (Q1-16), B Chemistry (Q17-29), C Physics
  (Q30-39), and says the design is unchanged for 2026-27. The
  physics section: Q30, Q31 MCQs of 1 mark (Q31 a numerical MCQ); Q32 assertion-reason, 1 mark; Q33, Q34 short answers
  of 2 marks; Q35 to Q37 of 3 marks, Q35 and Q37 numericals (a lens's image, a circuit's current), Q36 a short answer
  that is not (the right-hand thumb rule); Q38 a passage then questions (case-based), 4 marks; Q39 a long answer of 5
  marks in four parts, with an internal choice. Hence the example list's formats: MCQ 1, assertion-reason 1, short
  answer 2 and 3, numerical 3, case-based 4, long answer 5. Round 1's reading (sections A to E by marks) is not this
  paper's design. A class 9, 11 or 12 paper is `UNVERIFIED` here: none was read.
- **A9** — More practice takes pages from teaching within N to N+2 (feature-05 AC27). The plain MCQ and QnA floors
  are D4's old counts, but a curriculum book adds case-based, long-answer and numerical items (at N = 24, c = 7, s = 3:
  5 MCQs, 3 short, 2 numericals, 1 case-based, 1 long a chapter), and every formula section of every type now carries a
  worked example (AC36). feature-02 D9's page figures include the extras' share, so the admin's figures carry it. That
  the fit holds is `UNVERIFIED`: no card measures it (`p4-measure-quality-check-cost` measures the checks' cost). A
  sizing card the planner needs is recorded in known-issues-f05.md, to be measured before the writer cards.
- **A10** — The floors and ceilings in AC32 to AC34 are a choice under D13, not research: no source was read for how
  many items an exam book prints per chapter. The reference book in the review held 40-60 solved examples in 171 pages
  (`prototypes/book-quality-review/README.md` §What was reviewed); a 62-page book at these numbers holds about 3 worked
  numericals in a formula chapter, plus its worked examples.

## Out of scope

- Exam formats outside AC33's six (such as a map item or a competency item by another name), and boards other than
  CBSE → when a second curriculum is added (feature-02 D6).
- Label-a-diagram tasks: a worksheet has no image place (feature-05 AC10); diagrams are `p4-adr-drawn-diagrams`.
- The template's code and the course template's look → the planner, after review (`layout` module); the checks
  themselves → feature-04.
- The demo (`ebook-app/demo`) is not changed by this file; it is evidence only.

## Open questions

None open. D13 to D16 are the card's owner questions 1 to 4, each taken as its recommended option under the owner's
standing instruction (owner-delegated 2026-12-31: recommended option); D17 and D18 are the card's AC4 and AC5, taken
the same way. D14 was widened and D19 superseded D16 after round 1 (Highs 1 and 2; the coordinator's direction,
owner-delegated 2026-12-31: recommended option). All are for the owner's next bulk review. D4 (feature-05) was the owner's own from 2026-12-23: D13
supersedes it for course, case and how-to books and keeps it for the picture book.

| # | Question | Blocks | Decided | Answer |
|---|---|---|---|---|
| D13 | How many practice items a chapter? (card Q1) | AC32 | owner-delegated 2026-12-31: recommended option | (a) scaled with the pages, s = floor(N / c), with a floor and a ceiling per chapter; tips (3) and checklist (4) stay. Weighed: (b) D4's fixed counts — I7's thin practice in a long book. Numbers: A10 |
| D14 | Formats for a course book with a curriculum? (card Q2) | AC33 to AC35 | owner-delegated 2026-12-31: recommended option | (a) the formats that curriculum's exam uses, with marks. Round 1 fix: six formats, MCQ, assertion-reason, short answer (one or two mark values), numerical (its own format and marks), case-based, long answer, each recorded with its marks; what the list does not record falls back to plain MCQ and QnA, no marks (AC35). Weighed: (b) MCQ and QnA only — I7's missing formats stay missing; numerical as a kind of short answer — its 3 marks could not be shown (round 1 High 1) |
| D15 | Worked examples? (card Q3) | AC36, AC34 | owner-delegated 2026-12-31: recommended option | (a) required in each section teaching a formula, as given, formula, substitution, answer, check. Weighed: (b) optional — I6's promised example missing, nothing for the solver to check |
| D16 | Worksheet? (card Q4). **Superseded 2026-12-31 by D19** | — | owner-delegated 2026-12-31: recommended option | (a) only where the chapter has something to fill in or draw, answers in the key, no name or date fields. Weighed: (b) as now — I7's answerless worksheets and I9's forms stay. A book may hold none though ordered |
| D17 | Each item of layout text printed in every chapter (card AC4) | AC39, AC40 | owner-delegated 2026-12-31: recommended option | Drop every fixed sentence and the goals box (L1 to L5, L9); keep labels of content on the page (L6 to L8, L10 to L12; L9 to L12 added in round 1). Weighed: keep the side boxes for the page's look — I9's third of pages in scaffolding |
| D18 | feature-05's other types (card AC5) | AC32, AC36, AC37 | owner-delegated 2026-12-31: recommended option | Case and how-to books take D13's counts with MCQs and QnA (no curriculum is offered for them, feature-02 D5), D15 and D19 (was D16); the picture book keeps D4's numbers once per book, and D19. Weighed: D4 kept for case and how-to (thin practice there too); a picture book scaled by N (24 MCQs in a 24-page picture book) |
| D19 | Worksheets, after round 1 (High 2) | AC37 | owner-delegated 2026-12-31: recommended option (coordinator's direction) | As KICKOFF §6 ("worksheets/activities after each chapter") and feature-02 AC6: ordered, exactly 1 per chapter (1 per picture book) of 2 to 6 tasks of AC37's five kinds, answers in the key, no name or date fields; not ordered, none. Weighed: D16's "only where the chapter has something to fill in or draw" — no test decides it, a checker of "0 or 1" passes a book with none, and it departs from KICKOFF §6 |

## Traceability

| AC | Source |
|---|---|
| AC32 | `prototypes/book-quality-review` I7; owner-delegated 2026-12-31 (D13, D18; A10); feature-05 AC18, D4 (superseded); feature-04 AC8 |
| AC33 | I7; owner-delegated 2026-12-31 (D14 with its round 1 fix); A8 (CBSE sample paper URL, Q30-39); feature-02 AC30, AC41 |
| AC34 | I6, I7, I10; owner-delegated 2026-12-31 (D14 with its round 1 fix, D15); A8 (Q35, Q37); feature-04-book-wide AC34 |
| AC35 | owner-delegated 2026-12-31 (D14); feature-02 AC41 |
| AC36 | I6; owner-delegated 2026-12-31 (D15, D18); feature-04-book-wide AC33, AC34 |
| AC37 | KICKOFF §6 ("worksheets/activities after each chapter"); feature-02 AC6; I7, I9; owner-delegated 2026-12-31 (D19, D18); feature-05 AC17 |
| AC38 | feature-05 AC20, Q7; R33; I7 |
| AC39, AC40 | I9; `ebook-app/demo/src/html.js` (app `dc41b31`); owner-delegated 2026-12-31 (D17); feature-05 AC1, AC7 |
| AC41 | SPEC F5 failure modes; feature-04 AC8, AC9, AC10; feature-05 AC28; R49 |
