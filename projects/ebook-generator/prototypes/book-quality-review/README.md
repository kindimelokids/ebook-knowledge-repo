# Book quality review, 2026-12-30: a demo-made physics book, judged blind

> The evidence behind six cards seeded on 2026-12-30 (§Cards seeded). One book made by `demo-01` was graded
> against a reviewed reference book on the same topic. Every issue below is one a generator should catch itself.

## INDEX
1. [Issues, and the check that missed each](#issues-and-the-check-that-missed-each) — read first
2. [What was reviewed, and how](#what-was-reviewed-and-how)
3. [Scores](#scores)
4. [What the checks are today](#what-the-checks-are-today)
5. [Cards seeded](#cards-seeded)
6. [Limits of this review](#limits-of-this-review)

## Issues, and the check that missed each

Page numbers are the demo book's (`Class-10-Physics-Notes-and-Practice.pdf`, 62 pages, owner's Downloads folder).

| # | Issue | Where | Why no check caught it | Card |
|---|---|---|---|---|
| I1 | Sign convention contradicts itself: distances along the incident light are called negative, against p9's correct "positive" | p54 vs p9 | The app's AI judge sees one chapter at a time (`validator/judge.ts`); the demo has no judge | `p2-q2` |
| I2 | Loose or incomplete statements: focus defined only where rays "meet" (wrong for a convex mirror); half-height mirror reason does not follow; "field pushes on field" | p9, p8, p42 | One 1-5 `accuracy` score passing at 4 is lenient, and the judge is the writer's own model | `p2-q1` |
| I3 | Syllabus gaps: no Snell's law, glass slab, image-position tables, prism deviation, atmospheric refraction, Tyndall effect, 1 kWh = 3.6 MJ, earthing, wire colours | whole book | The order carries topic and reader level only; `topicFit` compares a chapter with its own title | `p2-q3` |
| I4 | Off-syllabus chapter: electromagnetic induction, generator, motor (excluded from the CBSE Class 10 board exam, UNVERIFIED here: the reference book states it, no official URL fetched) | ch 7, p46-52 | Same as I3: no curriculum to check against | `p2-q3` |
| I5 | Region: 230 V and a 13 A plug fuse; NCERT uses 220 V and 5 A / 15 A circuits | p35-36, p49 | The order has no region | `p2-q3` |
| I6 | Promised but absent: "work through a numerical example" with none; sections 8.2 and 8.3 "numerical practice" hold no problems | p9, p54 | Nothing checks that a heading delivers what it names | `p2-q2` |
| I7 | Thin practice: 5 MCQs, 3 open questions per chapter; no assertion-reason, case-based, numerical or long-answer items; worksheets have no answers | every chapter | Fixed by spec (feature-05 AC19 D4: 3 tips, 1 worksheet, 5 MCQs, 3 QnA, 4 checklist) | `p2-q4` |
| I8 | Topics taught twice: lens formula (1.5 and 2.1), power (4.5 and 5.1, same 100 W example) | contents | No check on the outline | `p2-q2` |
| I9 | Filler: name/date fields, the same tip box in all 8 chapters, title page twice; about a third of pages are scaffolding | every chapter | The layout template prints them whatever the book | `p2-q4` |
| I10 | Answer keys never checked independently (all re-worked keys were in fact right) | answer key | No step solves the questions | `p2-q2` |
| I11 | No diagrams in an optics book | whole book | The demo makes none; the app has placeholders; the image model is deferred (`p4-09`) | `p4-adr-drawn-diagrams` |
| I12 | A garbled item: "Two 6 ohm and 3 ohm resistors in parallel" reads as 6‖6‖3 | p38 | The judge does not read questions as a student would | `p2-q1` |

## What was reviewed, and how

- **Book under review:** made by `ebook-app/demo` (`npm run demo`, DeepSeek), 62 pages, 12,998 words, no pictures.
- **Reference:** `CBSE_Class10_Physics_Notes_v1.1_Reviewed.pdf`, 171 pages, 35,351 words, 69 numbered figures. A third-party
  book; it is used only as a yardstick here and is not quoted.
- **Blind:** text was extracted page by page and the books renamed P and Q; two independent reviewers (Opus 5.5 at `high`)
  graded both on seven criteria, with the labels swapped between them. Neither was told which book was machine-made. Each
  re-worked the solved examples itself (about 15 in the demo book, 40-60 in the reference).
- The coordinator session then checked I1, I3, I4 and the reference's stated exclusions in the PDFs.

## Scores

| Criterion | Demo book | Reference | The two runs |
|---|---|---|---|
| Physics accuracy | 6-7 | 9-9.5 | agree |
| Syllabus coverage | 4 | 9 | agree |
| Depth and clarity | 4-5 | 8-9 | agree |
| Practice quality | 3 | 9 | agree |
| Structure | 5-6 | 9 | agree |
| Language | 5-6 | 8 | agree |
| Exam usefulness | 3 | 9 | agree |
| **Overall** | **4-4.5** | **8.5-9** | within 0.5 |

Close on: arithmetic of the answer keys (both clean) and plain sentences. The reference's own weaknesses: about 15% deliberate
repetition across its revision layers, an unverified exam-pattern table, and one mention of motors after excluding them.

## What the checks are today

- **`demo-01`:** an answer's JSON shape (`demo/src/schema-check.js`, `writer.js` `checkChapter`) and the page count
  (`demo/src/budget.js`). Nothing about content.
- **App, milestone A:** free checks (schema, page count, overflow, missing picture; `validator/README.md`) and the AI judge
  (feature-04 AC16): each chapter alone, scored 1-5 on simplicity, accuracy, repetition and topic fit, pass at 4 on each;
  a failing chapter is rewritten at most 2 times (AC18-AC20). The judge's prompt is given the topic, language and reader
  level, never a curriculum or the rest of the book. This was read in the code at app master `ed5970b`, not run on this topic.

## Cards seeded

| Card | What it settles | Kind |
|---|---|---|
| `p2-q1-judge-lists-every-error` | The judge names each wrong or unclear statement and fails on any; which model judges | spec (feature-04) |
| `p2-q2-book-wide-checks` | Conventions sheet, cross-chapter contradictions, outline overlap, promised-but-absent, independent solver | spec (feature-04, -03) |
| `p2-q3-curriculum-and-region` | Curriculum and region on the order; outline from the syllabus; coverage check | spec (feature-02, -03, -04); owner questions |
| `p2-q4-practice-mix-by-type` | Question formats and counts by type and curriculum; worksheet only where useful | spec (feature-05); owner questions |
| `p4-adr-drawn-diagrams` | Diagrams drawn by code from parameters, not by an image model | ADR |
| `p4-measure-quality-check-cost` | What the new checks add per book, in tokens and ₹ | measurement |

## Limits of this review

- One book, one topic, one run. The issues are typical of what the checks cannot see, not a measured rate.
- Both reviewers are the same model; the label swap controls order and label bias, not shared blind spots.
- The demo book is a 62-page prototype made in under a minute; the reference has been through a human review.
