# Book schema — what `book-schema.json` holds, and why

> One JSON Schema (draft 2020-12) for every book: versions, content, the four book types, images, captions, the
> copyright, disclaimer and cover pages, and the language with its script direction. Writer, validator, editor,
> `layout` and `library` read it through `book-model` ([module-map.md](module-map.md)). Schema 2.0: 1.1 by the architect for
> `p4-02-book-schema` m1 to m4, 2026-12-24; 2.0, a curriculum book's practice (feature-05-practice AC32 to AC41), for
> `p4-book-schema-practice-fields`, 2026-12-31. A choice not from the spec, owner or module map is the cards': [Choices](#choices-this-card-made).

## INDEX
1. [Editable fields and their limits](#editable-fields-and-their-limits) — when building the editor or `layout.fieldLimits`
2. [How to read the schema](#how-to-read-the-schema) — before writing code against it
3. [Field trace](#field-trace) — before adding, changing or removing a field
4. [Parts of a book: stored or composed](#parts-of-a-book-stored-or-composed) — when composing a page or a file
5. [What the schema does not check](#what-the-schema-does-not-check) — when writing `book-model.validate`, `library.addVersion` or the validator
6. [Order facts later versions read](#order-facts-later-versions-read) — when building a rewrite, fix, check or swap
7. [Validation run](book-schema-notes.md#validation-run), in the companion file — to repeat the check of the samples and the broken and legal books
8. [Versioning](#versioning) — before changing the schema or reading an old book
9. [Choices this card made](#choices-this-card-made) — when reviewing a choice, or before changing one
10. [Decisions by the owner](#decisions-by-the-owner) — when a reviewer asks who settled the editor's scope
11. [Sources](#sources) — when checking a cited standard

## Editable fields and their limits

Editable means feature-07 AC7, or the owner on 2026-12-24, lets the user change it. Three limits apply, no other:

- **Cap**: the editor takes no more characters (feature-07 AC9; owner 2026-12-23 for the back cover, live counter).
  The number, and how characters are counted, are `layout`'s: `layout.fieldLimits(type).<name>` (module map A5).
- **Pages**: no save outside N to N+2 pages (feature-07 AC12, feature-05 AC29), whichever field grew.
- **Place warning**: text too long for a fixed-size place (a case page, a picture-book page, a callout box) is a
  warning the user may save past; the place then grows (feature-05 AC30, D3).

| Field (in `$defs`) | Editable by | Limit |
|---|---|---|
| `Cover.title`, `Cover.subtitle`, `Cover.author` | feature-07 AC7, AC9 | Cap `fieldLimits(type).title`, `.subtitle`, `.author`; Pages |
| `BackCover.description` | feature-07 AC7 (owner 2026-12-23, X4) | 1 to 4 paragraphs (owner 2026-12-24); Cap `fieldLimits(type).backCoverDescription`, all paragraphs together, live counter (owner 2026-12-23); Pages |
| Chapter text: `CourseBody` titles, `intro`, section headings and paragraphs, callouts, summary; `CaseBody` chapter and case titles, the seven parts; `HowToBody` title, achieve, needs, step titles and text, mistakes, check; `PictureBody` part titles and page text | feature-07 AC7 "each chapter's text" (titles included: this card's reading, C11); `intro` owner 2026-12-24 | Pages; Place warning for case pages, picture-book pages and callouts |
| `Figure.caption` | owner 2026-12-24 (D-Q1) | Pages |
| `Extras.tips`, `Extras.worksheet` (title, instructions, labels, options, cells; 2.0 tasks' text, lists, values and answers), `Extras.qna`, `Extras.checklist` | feature-07 AC7 | Pages |
| `Extras.mcqs` (question, options, `answer`; an assertion-reason item's assertion, reason, `answer`) | feature-07 AC7 | Pages; an item with no marked answer (`answer: null`) is a warning (feature-07 AC13) |
| 2.0: `Extras.shortAnswers`, `.longAnswers`, `.numericals`, `.caseBased` (all but `marks`); sections' and steps' `workedExamples` | feature-07 AC7, as QnA and chapter text (F05P §Changes, feature-07 row; C22) | Pages |
| `Image.asset`, `Image.source` in any place, the cover's included | feature-07 AC7, AC23–AC25, by a swap only | the upload rules of feature-06 AC11–AC14; Pages |

Not editable: `Profile` (its `curriculum` too), `CopyrightPage`, `DisclaimerPage`, any item's `marks` (C22). **Fixed counts**, by what may change them:
- Rewrite with AI, per the owner: sections, steps, cases, picture-book pages (D-Q2; F07 AC8); callouts, MCQ options,
  table rows (D-Q4); worked examples (C22).
- No user edit, a rewrite undecided (C19): worksheet items and tasks (the entries inside the one worksheet) and their
  options, table columns, `blankRows`, a case part's tables; a task's sentences, lists and values; a case-based item's questions.
- Never, in any version: chapters (F07 AC8; AC16 rewrites one chapter in place), picture-book parts (F07 AC8; the
  author's reading, C20), 3 tips, 1 worksheet, 4 checklist statements (F05P AC32, AC37), a case's seven parts (F05 AC12, C6).
- **Per book**, not the schema's (C6, C21): MCQs, QnA and each exam format's items, set from N, the chapter count and
  the exam formats (F05P AC32 to AC34) and checked by the validator (F04 AC8); a user's edit keeps them (D-Q2).
- **Free counts:** paragraphs and bullet points (D-Q4), back-cover paragraphs, 1 to 4 (D-C12), a case part's paragraph
  and list blocks (C19).

## How to read the schema

- **Lines 1 to 1395 are the schema; the rest are seven sample books** in its `examples` keyword (2020-12 §9.5:
  "sample JSON values associated with a particular schema" [js]). Read with a line limit to skip them.
- The root is a `Book`: `schemaVersion`, `bookId`, `versions`. Each `Version` holds provenance and one `BookContent`.
  Validate one version's content alone against `#/$defs/BookContent`.
- `BookContent` = `profile` (fixed at the order) + `cover` + `backCover` + `copyrightPage` + `disclaimerPage` + `body`.
  `profile.type` picks the body's shape: `CourseBody`, `CaseBody`, `HowToBody` or `PictureBody`. `ExtrasMatchOrder`,
  `ExamFormatsMatchOrder` and `DisclaimerMatchesOrder` hold the rules between `profile` and the rest (`Records*` and
  `OrderedQna` are their tests, not shapes); `CourseIntrosFrom11` and `WorksheetTasksFrom20`, applied to the whole
  `Book`, require every course chapter's `intro` from 1.1 (C18) and worksheet `tasks` from 2.0 (C23), so content
  validated alone skips them.
- A **curriculum book** (2.0) has `profile.curriculum` (C27): its exam-format items stand in the QnA place
  (`shortAnswers`, `numericals`, `caseBased`, `longAnswers`), its assertion-reason items among `mcqs`, tagged by `kind`.
- Image places: a **required** place holds an `Image` and has no caption (cover, chapter opener, case photo,
  picture-book page). An **optional** place holds `null` or a `Figure` (an `Image` with its caption): course sections
  and how-to steps (feature-05 AC21–AC23, D7).
- All text is a `Text`: plain Unicode, no markup, and no line break of any kind (CR, LF, VT, FF, NEL, U+2028, U+2029),
  checked with `not`/`pattern` so no regex engine's `$` can let one through (C4). `Paragraphs` and `Lines` (a bulleted
  list) are arrays of it, never empty.
- `Version.createdAt` and `Profile.orderedAt` are `format: date-time`, which a 2020-12 validator does not assert by
  default (§7.2.1 [js]): the module that writes them is responsible.

## Field trace

"F05 AC10" means feature-05 AC10; likewise F02, F04, F06, F07, F08, F12; F05P is feature-05-practice. A choice is named by its C-number.

| Field (`$defs` / property) | Needed by |
|---|---|
| `Book.schemaVersion`; `Book.bookId`, `Id` | the schema gate's versioning item ([Versioning](#versioning)); F08 AC1 (books listed with their versions), ids issued by the owning module, C15 |
| `Book.versions`; `Version.number`, `createdAt`, `origin`, `madeFrom` | F08 AC1, AC2, D5 (every version kept and listed with when and what made it: order, edit, rewrite, fix; a paid image swap is an edit, C10); F07 AC2, AC4, AC19, AC24 (made from a named version, none changed) |
| `Version.content`, `BookContent`; `Profile` (copied into each version) | SPEC C2 (structured content is the source of truth); F08 AC14, AC22 (files remade from it); F12 AC16, F05 D6 (profile fixed at the order, the same in every version); C2 |
| `Profile.type` | SPEC Scope, F05 AC10–AC17 (four templates) |
| `Profile.language`, `Language.code/script/direction` | F12 AC11 (one of nine, fixed at order), AC14, AC17 (Urdu right to left); C8 |
| `Profile.pagesOrdered` | F05 AC2, AC27–AC29; F08 AC15; F04 AC13 (N to N+2); 24 to 300 (R11; SPEC F2 step 1) |
| `Profile.tier`, `Profile.readerLevel` | F05 AC22, F06 AC7 (the tier's image count); F04 AC11 (readability per level and language) |
| `Profile.extrasOrdered.*`, `ExtrasMatchOrder` | F05 AC17, AC18; F04 AC8 (each extra the order asked for, and no other) |
| `Profile.caseHeadingSet` | F05 AC13, D6 (medical or general headings, kept for every version); medical exactly when `topicCheckKinds` holds medical |
| `Profile.topic` | F02 AC29 (recorded with the order); F04 AC16, F07 AC29 (the AI judge scores fit to the topic, in every rewrite, fix and check with AI); F12 AC13 (typed in any language) |
| `Profile.orderedAt` | F04 AC12, D2 (the wording in force when the book was ordered, for a page a rewrite or fix adds later, F07 AC20) |
| `Profile.sensitiveTick`, `Profile.confirmedNotSensitive`, `Profile.topicCheckKinds`, `DisclaimerMatchesOrder` | F02 AC11, AC12, AC29; F04 AC23–AC26; F07 AC20 (a ticked book carries the page for the tick; a confirmed one none; a wording per kind found); F05 D6 |
| `BookContent.cover`, `Cover.title/subtitle/author/image` | F05 AC4, AC5, AC21 (front cover, title page, one cover image); F07 AC7, AC9 |
| `BookContent.backCover`, `BackCover.description` | F05 AC6, D1 (3 or 4 paragraphs when generated); F07 AC7; owner 2026-12-23 (cap), 2026-12-24 (1 to 4 when edited) |
| `BookContent.copyrightPage`, `CopyrightPage.year` | F05 AC5, D8 (©, year the version was made, author as holder, title); C13 |
| `BookContent.disclaimerPage` | F05 AC1, AC8; F04 AC23–AC27; F07 AC8, AC15 |
| `DisclaimerPage.addedBecause`, `.wordings` (`kind`, `wordingRef`, `heading`, `paragraphs`) | F04 AC12, D2 (wording in force at the order), AC23, AC24 (added and why), AC26 (one wording per kind found, or all three); F12 AC26 (book language); C14 |
| `Image.asset`, `Image.source` | F06 AC2, AC3, AC18, AC19 (generated, restyled upload, kept upload; the file is the `images` module's); F07 AC23–AC25 |
| `Figure.image`, `Figure.caption`, `OptionalPlace` | F05 AC10, AC14, AC22, AC23, D7 (optional places, captions in the book language); owner 2026-12-24 (caption editable) |
| `BookContent.body` | F05 AC1 (chapters in the type's order) |
| `Extras.tips`, `Tip.text`, `Extras.qna`, `Qna.question/modelAnswer`, `Extras.checklist` | F05 AC18, AC20; F05P AC32 (3 tips, 4 statements; QnA per book), AC35 (plain QnA); F04 AC10; R46, not in picture books (F05 AC16); `Tip.heading` as the themes draw it, C12 |
| `Extras.worksheet`, `Worksheet.title/instructions/items`, `WorksheetItem.*` (`kind`, `label`, `options`, `columns`, `rows`, `blankRows`) | F05 AC18, F05P AC37 (1 worksheet); F07 AC7 (worksheet text); 1.x item kinds, C12 |
| `Worksheet.tasks`, `WorksheetTask.*` (`kind`, `label`, `columns`, `rows`, `sentences.before/after`, `left`, `right`, `xAxis`, `yAxis`, `values.x/y`, `answer`), `WorksheetTasksFrom20` | F05P AC37 (2 to 6 tasks of five kinds, no name or date field), AC38 (each task's answer); C23, C26 |
| `Extras.mcqs`, `Mcq.question/options/answer/explanation/marks` | F05P AC32, AC33 (count per book; marks when MCQ is recorded), AC35; F05 AC20 (answers only in the key); F04 AC10; F07 AC7, AC13; `explanation`, C12 |
| `AssertionReason.kind/assertion/reason/answer/explanation/marks` | F05P AC33 (numbered among the MCQs), AC38 (one of four letters); C25 |
| `Profile.curriculum.examFormats`, `ExamFormat.format/marks`, `Marks` | F05P AC33, AC35, AC41; F02 AC30, AC41 (the syllabus list's formats and marks); C24, C27 |
| `Extras.shortAnswers`, `.longAnswers`, `MarkedQna.question/modelAnswer/marks` | F05P AC33, AC34 (not a number alone, the validator's), AC38 |
| `Extras.numericals`, `Numerical.question/modelAnswer/marks` | F05P AC33, AC34 (a formula chapter's; answer in five parts), AC38 |
| `Extras.caseBased`, `CaseBased.passage/questions/marks`, `questions.question/answer` | F05P AC33 (a passage, 2 to 4 questions), AC38 (each answered) |
| `WorkedExample.given/formula/substitution/answer/check`; sections' and steps' `workedExamples` | F05P AC36 (five labelled parts in a formula section or step); F04-book-wide AC34 (the solver); C22 |
| `ExamFormatsMatchOrder`, `Records*`, `OrderedQna`; `ExtrasMatchOrder`'s plain-QnA rule | F05P AC33, AC35, AC41 (recorded formats only, in the QnA place when QnA is ordered) |
| `CourseBody.chapters`: `title`, `intro`, `openerImage`, `sections`, `summary`, `extras`; section: `heading`, `paragraphs`, `figure`, `callouts`, `workedExamples`; `Callout.kind/text` | F05 AC10 (opener with number, title, image; numbered sections, one optional image with caption, Tip or Key point boxes; summary; extras), AC21; `intro` owner 2026-12-24 (D-Q3) |
| `CaseBody.chapters`: `title`, `cases`, `extras`; case: `title`, `photo`, `parts`; `Block.kind/text/items/columns/rows` | F05 AC11, D2 (chapters by category, extras after the last case); AC12 (one page: title, one photo, seven parts), AC13, AC21; block kinds, C12 |
| `HowToBody.chapters`: `title`, `achieve`, `needs`, `steps`, `mistakes`, `check`, `extras`; step: `title`, `text`, `figure`, `workedExamples` | F05 AC14 (title, five parts in order, numbered steps with one optional image and caption, extras) |
| `PictureBody.parts`: `title`, `pages`; page: `text`, `picture` | F05 AC15 (short titled parts; one picture and 1 to 3 sentences a page), AC21 |
| `PictureBody.letsTalkAndPlay` | F05 AC16, AC17 (extras once, after the last part, no checklist; null exactly when none ordered) |

No field names a vendor or a library: checked by listing all 107 property names from the schema (2026-12-31); the four file
formats and the printers are not in it (C9).

## Parts of a book: stored or composed

Every part feature-05 names, and where it comes from. "Composed" means `layout` makes it from stored fields and
the template's fixed words, which `languages` holds in all nine languages (F12 AC14); nothing composed is stored.

| Part | Stored in | Composed from |
|---|---|---|
| Front cover (AC4) | `cover` | — |
| Title page (AC5); print interior's first page (AC25) | — | `cover.title`, `subtitle`, `author`, no image |
| Copyright page (AC5) | `copyrightPage.year` | `cover.author` as holder, `cover.title`, "©" |
| Disclaimer page (AC8) | `disclaimerPage` | — |
| Contents page (AC7) | — | chapter or part titles, case titles (case book), the answer key and "Let's talk and play", page numbers |
| Chapters and their extras (AC10–AC19) | `body` | numbers from order; case headings from `profile.caseHeadingSet`; exam-format headings, "Worked example", its five labels and the assertion-reason choices from `languages` |
| Answer key (AC20; F05P AC38) | — | under chapter titles, in item order: each MCQ's and assertion-reason item's `answer` and `explanation`; each `modelAnswer` (a numerical's five parts); each case-based question's `answer`; each worksheet task's `answer` |
| Back cover (AC6) | `backCover.description` | with `cover.title`, `cover.author`; barcode area kept clear |
| Wrap cover (AC26; F08 AC19) | — | the back cover, the spine and the front cover; spine text is `cover.title` and `cover.author` from 80 interior pages (`layout.spineFrom`) |
| Print interior's blank last page (AC25) | — | nothing |

## What the schema does not check

The schema checks every rule inside one version, `profile` against the rest included. It cannot check these:

- **In one version** (`book-model.validate`): each table row has as many cells as columns, a table task's `answer`
  as many rows as `rows`; a match task's `answer` one index for each `left` entry, each below `right`'s length;
  `copyrightPage.year` is the year of `createdAt`. JSON Schema cannot compare an array's length with another's, nor two strings.
- **Per book** (the validator, F04 AC8 to AC10, F05P AC41): the counts of MCQs, assertion-reason, QnA and exam-format
  items from s; each item's `marks` equal to its format's in `profile.curriculum`; numericals only in a chapter that
  teaches a formula, and a worked example in each formula section or step; a numerical's answer a number; and
  (F04-book-wide AC34) each `substitution` computing to its `answer`.
- **Against the judge** (the validator, feature-04): a disclaimer page's kinds beyond the topic check's are the AI
  judge's findings (AC24, AC26), and a ticked book with no kind found carries all three; caps, sentence counts,
  page counts, image counts per tier, readability and characters (AC8–AC15).
- **Across versions** (`library.addVersion`, module map §Rules every module keeps, rule 6): the same `profile` in every
  version, numbers without a gap, `madeFrom` within the book, a disclaimer page kept once any version had one, and a
  user's own edit having `book-model.sameShape` with its `madeFrom` on the fixed counts above (D-Q2, D-Q4, C19, C20;
  `p4-01-module-map.m3-deletion-hardening` AC4).
- **Not in the schema at all:** the free preview (contents page and chapter 1, F02, F08 AC5). It is not a version;
  `orders` owns it (`orders_previews`) and it is outside the core slice (module map A6). C17.

## Order facts later versions read

Swept 2026-12-24 over every feature's Data in, for each path that makes or reads a later version: rewrite and check
with AI (F7), fix (F10), image swap (F6, F7), file remake (F8 AC22). Order-time facts each needs, and where they live:

| Fact | Read by | Carried in |
|---|---|---|
| type, language, N, tier, reader level, extras ordered, case headings; a curriculum book's exam formats with marks (2.0) | all paths (F04 In, F05 In; F05P AC33, AC41) | `profile` |
| topic; tick; confirmation; topic-check kinds; order time | rewrite, fix, check with AI (F04 In, AC12, AC16, AC23–AC26; F07 AC20, AC29) | `profile`; a wording added later is `content-policy.disclaimer(kind, lang, profile.orderedAt)` (module map rule 6) |
| style guide (preset, image model), character references, uploads with mark, placement and rights tick | swap, fix (F06 AC3, AC36, Persisted) | `images` (`images_guides`, `images_assets`), by book; `edits` and `generation` may call it |
| how it was paid, delivery date, fix windows | fix and its refund (F10 In, Persisted) | `orders`, `fixes`; `fixes` may call `orders` |
| preview kept (F04 AC7) | the order's version only; later versions treat those parts like any other (F04 D5) | `orders` |

## Versioning

- Every document carries `schemaVersion` `<major>.<minor>`, the schema its first version was written with, never
  changed afterwards (2.0, C21); validate all with the newest, which accepts every older document.
- **A consumer may rely on**, within one major version: every field name, type, required or optional status and enum
  value; the four body shapes; the fixed counts; and that **the newest schema accepts every older document**. Not the
  reverse: an older schema refuses a newer document's added fields (`additionalProperties: false`), as 1.0 refuses `intro`.
- **A minor version** (1.1) only adds an optional field or loosens a limit. **A major version** (2.0) is any other
  change: renaming, removing or retyping a field, a new enum value, a tighter limit. It ships with an upgrade in
  `book-model` that reads every older document; a stored version's content is never changed in meaning (F07 AC2).
- **1.1** (2026-12-24) added `CourseBody` chapters' `intro` (owner, D-Q3), required from 1.1 on (C18), and tightened
  the rules between `profile` and the rest, MCQ answers, one wording per kind and line breaks in `Text`. Each refuses
  only what the spec forbids and no book is stored yet, so it stays minor; once books are stored, a tightening is major.
- **2.0** (2026-12-31, F05P AC32 to AC41) is **major** (C21). It lifts the fixed 5 MCQs and 3 QnA, which every 1.x
  consumer may rely on (above); it retypes `mcqs`' items to admit an assertion-reason item; and its worksheet tasks
  bring kinds (blanks, match, graph) no 1.x reader knows. All else it adds is optional: `Profile.curriculum`, the four
  exam-format arrays, `Mcq.marks`, `workedExamples`, `Worksheet.tasks`. It refuses no 1.x document: the six 1.x
  samples validate unchanged ([run](book-schema-notes.md#validation-run)). `$id` ends `:2`; `schemaVersion` takes `2.x`.
- **`book-model`'s upgrade for 2.0** reads every 1.x document as stored, rewriting none (F07 AC2): (1) no `curriculum`
  is no curriculum book, no marks; (2) its stored counts (5 MCQs, 3 QnA a chapter) stand, and a version made from it
  later follows F05P AC32 to AC34; (3) a worksheet of `items` (write, choose, table, draw) is laid out as in 1.x, with
  no answer in the key, as none is stored; (4) no worked example; (5) a version added to a 1.x book is written in
  2.0's shapes, while the document keeps its `schemaVersion`, so `CourseIntrosFrom11` and `WorksheetTasksFrom20` judge
  it by its first version; every reader takes the new fields in the same rollout.
- **What reaches `writer`** (app `writer/schemas.ts` at `751642e`, read 2026-12-31; known-issues-f05 bullets 10, 11):
  `chapterSchema` clones the course section, and `orderedExtras` copies the ordered names of `EXTRAS` (:5, :64-72)
  with the `$defs` they reach. So a section's `workedExamples`, `Mcq.marks`, the `AssertionReason` branch of `mcqs`'
  items and `Worksheet.tasks` beside `items` reach the chapter writers' schemas; a step's `workedExamples` does not
  (`howToSchema` keeps `title` and `text`, :146-159), nor do the four exam-format arrays (not in `EXTRAS`).
  `strictSchema` requires every property, so in strict mode each MCQ carries `marks` (refused by
  `ExamFormatsMatchOrder` unless MCQ is recorded), each worksheet both `items` and `tasks` (refused by `Worksheet`'s
  `oneOf`) and each section a worked example (F05P AC36: formula sections only): any chapter with MCQs or a worksheet
  is refused, regenerated and refused. JSON mode offers the same shapes and refuses any the model uses. So with the
  app's 2.0 copy, the writer's `$defs` copy strips `Mcq.marks`, the `AssertionReason` branch, `Worksheet.items` (a 2.0
  book's worksheet is `tasks`, `WorksheetTasksFrom20`) and `workedExamples`; the writer card then puts back per book
  `marks` and assertion-reason items when `profile.curriculum` records them, worked examples in formula sections and
  steps, and the four arrays in `orderedExtras` when recorded (a curriculum book asked for `qna` alone is refused).
- **Numbered with ADR 0014** (proposed, round 1 finding 6 of `p2-q4-practice-mix-by-type`): ADR 0014 names its
  `diagram` addition 1.2, minor. This bump took the next number, so **1.2 is never issued**: `diagram` lands on 2.0
  as **2.1**, still minor by the same rule (it only adds an optional field), whenever its schema card runs. Read the
  ADR's "1.2" as 2.1; the ADR is not edited here (accepted or superseded, its schema card writes 2.1). Its E14
  prototype fails 3 of 8 tests on 2.0, none on `diagram`: [known-issues-architecture-part3.md](known-issues-architecture-part3.md).
- **May change with no schema change:** the caps (`layout`), the template's fixed words and heading words
  (`languages`), image counts and maximum pages per tier (`catalog`), readability limits (`validator`).

## Choices this card made

None is the owner's. C1 to C20 are `p4-02-book-schema`'s (m1 to m4, 2026-12-24), C21 to C27
`p4-book-schema-practice-fields`' (2026-12-31); each names the alternative it beat.

- **C1** Samples in the schema's `examples`, because the card may write only two files. Beat: one fixture file per
  sample (needs a change to the card's modules). Revisit when app tests need the fixtures as files.
- **C2** `profile` copied into every version, so `layout.compose`, `validator.freeChecks` and `validator.judge` get one
  self-contained object of order-time facts ([sweep](#order-facts-later-versions-read)); no later version needs
  `orders`. Beat: profile once per book (a second argument everywhere). Cost: `addVersion` compares it.
- **C3** Composed parts are not stored ([table](#parts-of-a-book-stored-or-composed)). Beat: storing them (two copies drift).
- **C4** Plain text, no markup, one paragraph per item, no line break. Beat: Markdown or HTML (layout in text, SPEC C3).
- **C5** The schema admits what a user may save past a warning (empty text, no marked MCQ answer, a long picture-book
  page); feature-04 judges generated versions. Beat: a strict schema, refusing saves feature-07 AC13 allows.
- **C6** 3 tips, 1 worksheet, 4 checklist statements (F05P AC32, AC37) and AC12's seven parts are in the schema: they
  hold for every version. Until 2.0 so were 5 MCQs and 3 QnA (F05 AC19's old counts); now per book, the validator's (C21).
- **C7** No cap values in the schema; each editable capped field names its `layout.fieldLimits` entry (module map A5).
- **C8** Language is one of nine `{code, script, direction}` triples, codes from ISO 639-1 [loc] and ISO 15924 [iso].
  Urdu is `Arab`; Nastaliq is the template's font (F12 AC17). Beat: `Aran` [iso], a font decision in the data.
- **C9** No files, so no printer names: `library` owns them and remakes them from content (SPEC C2).
- **C10** A paid image swap is `origin: "edit"`: F08 D5 (owner) shows four labels; a swap sits in F7, Edit. Beat:
  `image-swap` (no D5 label; the charge marks a paid swap, F07 AC24, AC33); `rewrite` (F07 AC16). Revisit if asked.
- **C11** Chapter, section, case, step and part titles count as "each chapter's text" (F07 AC7).
- **C12** Shapes the spec leaves open, from the Phase 3 themes: tips may have a heading; MCQs have 2 to 4 options and
  may have an explanation; 1.x worksheet items are write, choose, table or draw; a case part is paragraphs, lists or a table.
- **C13** The copyright year, 2026 or later, is stored with the version, so content alone remakes the page (SPEC C2).
- **C14** The disclaimer wording is copied into the version with its `wordingRef`: `layout` may not call `content-policy`
  (module map), and the validator compares the copy with the wording in force.
- **C15** Ids are opaque strings of up to 128 letters, digits and `_ . : -`.
- **C16** In the samples, this card wrote: the Hindi back cover and QnA model answers (translated from the English
  course, no native reader), the case book's table columns, the Urdu version 2, every image's `asset` and `source`, and
  every `profile.topic`, `orderedAt` and topic-check result (the themes record none).
- **C17** The free preview gets no shape here. Beat: a `Preview` definition now (it would fix a shape outside the core
  slice before `orders` is planned). Revisit when Phase 5 plans F2's free preview.
- **C18** `generation` writes every course `intro`; `CourseIntrosFrom11` refuses a 1.1+ book lacking one. Beat: naming
  only the writer and the validator (nothing refuses a missing intro before `layout`). Revisit at 2.0.
- **C19** The author's reading of D-Q4's "free text, fixed boxes", not the owner's words. Fixed: worksheet items, options,
  table columns, `blankRows`. Free: a case part's paragraph and list blocks (fixed: its table blocks). Beat: free columns
  (one changes every row); fixed case blocks (its prose); free `blankRows` (empty rows are a box). Revisit if the owner differs.
- **C20** The author's reading, not the owner's words: picture-book parts are fixed as the book's chapters (F07 AC8),
  not under D-Q4. Beat: free parts (AC8 bars a change in the number of chapters). Revisit if F07 AC8 lets a user add
  a part, or if Rewrite with AI may change the part count.
- **C21** 2.0 is major. Beat: 1.2, minor, since "loosens a limit" is minor by 1.1's own rule (but the reliance list
  names the fixed counts, and a 1.x reader sized for 5 MCQs or switching on four item kinds misreads a 1.2 book);
  5 and 3 kept for 1.x documents by a `schemaVersion` rule (it guards nothing: no 2.0 writer makes a 1.x document).
  `schemaVersion` fixed at the first version's (beat: the newest version's, which would make `CourseIntrosFrom11`
  refuse a 1.0 book's old versions). Revisit if the `book-model` card finds a 1.x reader it cannot move in one rollout.
- **C22** Exam-format items and worked examples are chapter text, editable (F07 AC7; a curriculum book's formats are
  its QnA, F05P §Changes); worked examples are fixed in number, as callouts are (D-Q4); `marks` are the syllabus
  list's, not editable. Beat: free worked examples (deleting a section's only one fails F05P AC36 at the next check).
- **C23** 2.0 worksheets are a new property, `tasks`, beside 1.x `items`. Beat: new kinds in `WorksheetItem` with an
  optional `answer` (the schema could then require neither an answer nor 2 to 6 tasks without refusing 1.x
  worksheets, and `write`, the shape of I9's name and date fields, would stay open to 2.0 books).
- **C24** Marks are whole numbers, 1 to 20, one value a format (short answer two entries, F05P AC33). Beat: decimal
  marks (the spec's example list, AC33, records whole marks only). Revisit when a syllabus list records a half mark.
- **C25** An assertion-reason item stores its assertion, reason and the index of the right one of four fixed choices;
  the choices are the template's words (`languages`). Beat: the choices as stored options (a fixed form reworded per book).
- **C26** A blanks task has one blank a sentence, as the text before and after it; a match task's answer is, for each
  left entry, its right entry's index; a graph's values are numbers and its answer text. Beat: a "___" marker inside
  `Text` (markup, against C4); several blanks a sentence (a length check per sentence for `book-model.validate`).
- **C27** A curriculum book is one with `profile.curriculum`, a course / workbook only (F02 AC30); an empty
  `examFormats` is AC35's list recording none. Beat: a boolean beside the formats (two fields that can disagree).

## Decisions by the owner

The owner's answers to `AskUserQuestion`, 2026-12-24, each the recommended option (HANDOFF §Decisions):
- **D-Q1** An image's caption is editable text. Schema: `Figure.caption` is a `Text`; editor table above.
- **D-Q2** The user changes text only: no section, step, case or picture-book page is added or removed; a change of shape
  goes through Rewrite with AI. Checked by `library.addVersion` with `book-model.sameShape`, not the schema.
- **D-Q3** The course theme's one-line chapter intro stays, editable: `CourseBody` chapters' `intro`, schema 1.1 (C18).
- **D-Q4** "Free text, fixed boxes": inside the text, paragraphs and bullet points may be added or removed; callouts,
  quiz answer options and table rows stay fixed, changed only by Rewrite with AI. Read wider by the author: C19.
- **D-C12** The back-cover description may be 1 to 4 paragraphs when edited (3 or 4 when generated), under the cap.

## Sources

All read 2026-12-24.
- [js] JSON Schema 2020-12 Validation, §7.2.1 (`format` assertion "MUST be disabled by default"), §9.5 (`examples`): https://json-schema.org/draft/2020-12/json-schema-validation
- [iso] ISO 15924 code list (Latn, Deva, Beng, Taml, Telu, Mlym, Knda, Arab; Aran "Arabic (Nastaliq variant)"): https://www.unicode.org/iso15924/iso15924-codes.html
- [loc] ISO 639-2 list with ISO 639-1 codes (en, hi, mr, bn, ta, te, ur, ml, kn): https://www.loc.gov/standards/iso639-2/php/code_list.php
