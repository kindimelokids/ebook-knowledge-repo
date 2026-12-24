# Book schema — what `book-schema.json` holds, and why

> One JSON Schema (draft 2020-12) for every book: its versions, each version's content, the four book types, images,
> captions, the copyright, disclaimer and cover pages, and the language with its script direction. The writer, the
> validator, the editor, `layout` and `library` all read it through `book-model` ([module-map.md](module-map.md)).
> Schema 1.1. Written for `p4-02-book-schema` and its m1 and m2 on 2026-12-24 by the architect session. A
> choice not traced to the spec, the owner or the module map is this card's own, in [Choices](#choices-this-card-made).

## INDEX
1. [Editable fields and their limits](#editable-fields-and-their-limits) — when building the editor or `layout.fieldLimits`
2. [How to read the schema](#how-to-read-the-schema) — before writing code against it
3. [Field trace](#field-trace) — before adding, changing or removing a field
4. [Parts of a book: stored or composed](#parts-of-a-book-stored-or-composed) — when composing a page or a file
5. [What the schema does not check](#what-the-schema-does-not-check) — when writing `book-model.validate`, `library.addVersion` or the validator
6. [Order facts later versions read](#order-facts-later-versions-read) — when building a rewrite, fix, check or swap
7. [Validation run](#validation-run) — to repeat the check of the samples and the broken and legal books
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
| `Extras.tips`, `Extras.worksheet` (title, instructions, labels, options, cells), `Extras.qna`, `Extras.checklist` | feature-07 AC7 | Pages |
| `Extras.mcqs` (question, options, `answer`) | feature-07 AC7 | Pages; an MCQ with no marked answer (`answer: null`) is a warning (feature-07 AC13) |
| `Image.asset`, `Image.source` in any place, the cover's included | feature-07 AC7, AC23–AC25, by a swap only | the upload rules of feature-06 AC11–AC14; Pages |

Not editable: `Profile`, `CopyrightPage`, `DisclaimerPage`. **Fixed counts** (changed by Rewrite with AI, F07 AC16): chapters,
sections, steps, cases, picture-book pages (F07 AC8; all but chapters also owner, D-Q2); picture-book parts, worksheet-table `blankRows`, worksheet items and options, table columns, a case part's table blocks (C19); extras
and items, a case's seven parts (F05 AC12, AC19, C6); callouts, MCQ options, table rows (owner, D-Q4). **Free counts:**
paragraphs and bullet points (owner, D-Q4), back-cover paragraphs, 1 to 4 (owner, D-C12), a case part's paragraph and
list blocks (C19).

## How to read the schema

- **Lines 1 to 936 are the schema; the rest are six sample books** in its `examples` keyword (2020-12 §9.5:
  "sample JSON values associated with a particular schema" [js]). Read with a line limit to skip them.
- The root is a `Book`: `schemaVersion`, `bookId`, `versions`. Each `Version` holds provenance and one `BookContent`.
  Validate one version's content alone against `#/$defs/BookContent`.
- `BookContent` = `profile` (fixed at the order) + `cover` + `backCover` + `copyrightPage` + `disclaimerPage` + `body`.
  `profile.type` picks the body's shape: `CourseBody`, `CaseBody`, `HowToBody` or `PictureBody`. `ExtrasMatchOrder`
  and `DisclaimerMatchesOrder` hold the rules between `profile` and the rest; `CourseIntrosFrom11`, applied to the
  whole `Book`, requires every course chapter's `intro` from schema 1.1 (C18), so content validated alone skips it.
- Image places: a **required** place holds an `Image` and has no caption (cover, chapter opener, case photo,
  picture-book page). An **optional** place holds `null` or a `Figure` (an `Image` with its caption): course sections
  and how-to steps (feature-05 AC21–AC23, D7).
- All text is a `Text`: plain Unicode, no markup, and no line break of any kind (CR, LF, VT, FF, NEL, U+2028, U+2029),
  checked with `not`/`pattern` so no regex engine's `$` can let one through (C4). `Paragraphs` and `Lines` (a bulleted
  list) are arrays of it, never empty.
- `Version.createdAt` and `Profile.orderedAt` are `format: date-time`, which a 2020-12 validator does not assert by
  default (§7.2.1 [js]): the module that writes them is responsible.

## Field trace

"F05 AC10" means feature-05 AC10; likewise F02, F04, F06, F07, F08, F12. A choice of this card is named by its C-number.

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
| `Extras.tips`, `Tip.text`, `Extras.qna`, `Qna.question/modelAnswer`, `Extras.checklist` | F05 AC18, AC19 (3 tips, 3 QnA, 4 statements), AC20; F04 AC10; R46, not in picture books (F05 AC16); `Tip.heading` as the themes draw it, C12 |
| `Extras.worksheet`, `Worksheet.title/instructions/items`, `WorksheetItem.*` (`kind`, `label`, `options`, `columns`, `rows`, `blankRows`) | F05 AC18, AC19 (1 worksheet); F07 AC7 (worksheet text); item kinds, C12 |
| `Extras.mcqs`, `Mcq.question/options/answer/explanation` | F05 AC19 (5 MCQs), AC20 (answers only in the key); F04 AC10 (one answer, one of its options); F07 AC7, AC13; `explanation` as the themes print it, C12 |
| `CourseBody.chapters`: `title`, `intro`, `openerImage`, `sections`, `summary`, `extras`; section: `heading`, `paragraphs`, `figure`, `callouts`; `Callout.kind/text` | F05 AC10 (opener with number, title, image; numbered sections, one optional image with caption, Tip or Key point boxes; summary; extras), AC21; `intro` owner 2026-12-24 (D-Q3) |
| `CaseBody.chapters`: `title`, `cases`, `extras`; case: `title`, `photo`, `parts`; `Block.kind/text/items/columns/rows` | F05 AC11, D2 (chapters by category, extras after the last case); AC12 (one page: title, one photo, seven parts), AC13, AC21; block kinds, C12 |
| `HowToBody.chapters`: `title`, `achieve`, `needs`, `steps`, `mistakes`, `check`, `extras`; step: `title`, `text`, `figure` | F05 AC14 (title, five parts in order, numbered steps with one optional image and caption, extras) |
| `PictureBody.parts`: `title`, `pages`; page: `text`, `picture` | F05 AC15 (short titled parts; one picture and 1 to 3 sentences a page), AC21 |
| `PictureBody.letsTalkAndPlay` | F05 AC16, AC17 (extras once, after the last part, no checklist; null exactly when none ordered) |

No field names a vendor or a library: checked by listing all 80 property names from the schema; the four file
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
| Chapters and their extras (AC10–AC19) | `body` | numbers from order; case headings from `profile.caseHeadingSet` |
| Answer key (AC20) | — | each `Mcq.answer` and `explanation`, each `Qna.modelAnswer`, under chapter titles |
| Back cover (AC6) | `backCover.description` | with `cover.title`, `cover.author`; barcode area kept clear |
| Wrap cover (AC26; F08 AC19) | — | the back cover, the spine and the front cover; spine text is `cover.title` and `cover.author` from 80 interior pages (`layout.spineFrom`) |
| Print interior's blank last page (AC25) | — | nothing |

## What the schema does not check

The schema checks every rule inside one version, `profile` against the rest included. It cannot check these:

- **In one version** (`book-model.validate`): each table row has as many cells as columns; `copyrightPage.year`
  is the year of `createdAt`. JSON Schema cannot compare an array's length with another's, nor two strings.
- **Against the judge** (the validator, feature-04): a disclaimer page's kinds beyond the topic check's are the AI
  judge's findings (AC24, AC26), and a ticked book with no kind found carries all three; caps, sentence counts,
  page counts, image counts per tier, readability and characters (AC8–AC15).
- **Across versions** (`library.addVersion`, module map §Rules every module keeps, rule 6): the same `profile` in every
  version, numbers without a gap, `madeFrom` within the book, a disclaimer page kept once any version had one, and a
  user's own edit having `book-model.sameShape` with its `madeFrom` on the fixed counts above (D-Q2, D-Q4, C19;
  `p4-01-module-map.m3-deletion-hardening` AC4).
- **Not in the schema at all:** the free preview (contents page and chapter 1, F02, F08 AC5). It is not a version;
  `orders` owns it (`orders_previews`) and it is outside the core slice (module map A6). C17.

## Order facts later versions read

Swept 2026-12-24 over every feature's Data in, for each path that makes or reads a later version: rewrite and check
with AI (F7), fix (F10), image swap (F6, F7), file remake (F8 AC22). Order-time facts each needs, and where they live:

| Fact | Read by | Carried in |
|---|---|---|
| type, language, N, tier, reader level, extras ordered, case headings | all paths (F04 In, F05 In) | `profile` |
| topic; tick; confirmation; topic-check kinds; order time | rewrite, fix, check with AI (F04 In, AC12, AC16, AC23–AC26; F07 AC20, AC29) | `profile`; a wording added later is `content-policy.disclaimer(kind, lang, profile.orderedAt)` (module map rule 6) |
| style guide (preset, image model), character references, uploads with mark, placement and rights tick | swap, fix (F06 AC3, AC36, Persisted) | `images` (`images_guides`, `images_assets`), by book; `edits` and `generation` may call it |
| how it was paid, delivery date, fix windows | fix and its refund (F10 In, Persisted) | `orders`, `fixes`; `fixes` may call `orders` |
| preview kept (F04 AC7) | the order's version only; later versions treat those parts like any other (F04 D5) | `orders` |

## Validation run

Each sample must be valid, each broken book must fail, and each legal edge case must pass. Run from this folder:

```sh
python3 - book-schema.json <<'EOF'
import json, sys, copy
from jsonschema import Draft202012Validator as V
S = json.load(open(sys.argv[1], encoding="utf-8")); V.check_schema(S); v = V(S)
c = lambda b: b["versions"][0]["content"]
pr = lambda b: c(b)["profile"]
ch0 = lambda b: c(b)["body"]["chapters"][0]
page = lambda b: c(b)["disclaimerPage"]
w = lambda kind: {"kind": kind, "wordingRef": "w-" + kind, "heading": "H", "paragraphs": ["P"]}
def judged(b): c(b)["disclaimerPage"] = {"addedBecause": "ai-judge", "wordings": [w("medical")]}
def confirmed(b): pr(b).update(confirmedNotSensitive=True, topicCheckKinds=["financial"]); c(b)["disclaimerPage"] = {"addedBecause": "ai-judge", "wordings": [w("financial")]}
def as_1_0(b): b["schemaVersion"] = "1.0"; [ch.pop("intro") for ch in c(b)["body"]["chapters"]]
def caption(b):
    v2 = copy.deepcopy(b["versions"][0]); v2.update(number=2, origin="edit", madeFrom=1); b["versions"].append(v2)
    v2["content"]["body"]["chapters"][0]["steps"][0]["figure"]["caption"] = "The bike, upside down, rests on a towel."
must_fail = [
 ("sample-course-en", "chapter 1 has 4 MCQs", lambda b: ch0(b)["extras"]["mcqs"].pop()),
 ("sample-course-en", "no topic", lambda b: pr(b).pop("topic")),
 ("sample-course-en", "tips present, not ordered", lambda b: pr(b)["extrasOrdered"].update(tips=False)),
 ("sample-course-en", "chapter intro holds a line feed", lambda b: ch0(b).update(intro="Two\nlines")),
 ("sample-course-en", "confirmed not sensitive, yet a page", confirmed),
 ("sample-course-en", "a 1.1 chapter without its intro", lambda b: ch0(b).pop("intro")),
 ("sample-case-en", "first case has 6 parts", lambda b: ch0(b)["cases"][0]["parts"].pop()),
 ("sample-case-en", "medical topic, neither ticked nor confirmed", lambda b: pr(b).update(sensitiveTick=False)),
 ("sample-case-en", "two medical wordings", lambda b: page(b)["wordings"].append(w("medical"))),
 ("sample-case-en", "ticked, no page", lambda b: c(b).update(disclaimerPage=None)),
 ("sample-case-en", "ticked, page says the AI judge added it", lambda b: page(b).update(addedBecause="ai-judge")),
 ("sample-case-en", "medical found, page has only legal", lambda b: page(b)["wordings"][0].update(kind="legal")),
 ("sample-howto-en", "step 1 image has no caption", lambda b: ch0(b)["steps"][0]["figure"].pop("caption")),
 ("sample-howto-en", "title ends in a line feed", lambda b: c(b)["cover"].update(title="Fix a Flat\n")),
 ("sample-howto-en", "title holds U+2028", lambda b: c(b)["cover"].update(title="Fix\u2028a Flat")),
 ("sample-picture-en", "a checklist in Let's talk and play", lambda b: c(b)["body"]["letsTalkAndPlay"].update(checklist=["a"] * 4)),
 ("sample-picture-en", "extras ordered, Let's talk and play null", lambda b: c(b)["body"].update(letsTalkAndPlay=None)),
 ("sample-picture-en", "MCQ answer 3 of 3 options", lambda b: c(b)["body"]["letsTalkAndPlay"]["mcqs"][0].update(answer=3)),
 ("sample-course-hi", "Hindi set right to left", lambda b: pr(b)["language"].update(direction="rtl")),
 ("sample-picture-ur", "version 2 says the order made it", lambda b: b["versions"][1].update(origin="order"))]
must_pass = [
 ("sample-course-en", "back cover of 1 paragraph", lambda b: c(b)["backCover"].update(description=["One paragraph."])),
 ("sample-course-en", "a 1.0 document with no chapter intros", as_1_0),
 ("sample-course-en", "unticked, the AI judge added a medical page", judged),
 ("sample-howto-en", "version 2 edits a caption", caption)]
books = {ex["bookId"]: ex for ex in S["examples"]}
print("samples:", ", ".join(f'{k} {"INVALID" if list(v.iter_errors(b)) else "valid"}' for k, b in books.items()))
def run(book, f): b = copy.deepcopy(books[book]); f(b); return "fails" if list(v.iter_errors(b)) else "passes"
for want, rows in (("fails", must_fail), ("passes", must_pass)):
    for book in books:
        got = [(why, run(bk, f)) for bk, why, f in rows if bk == book]
        if got: print(f"{book}, each {want}: " + "; ".join(y if g == want else "BAD " + y for y, g in got))
EOF
```

**Output, run 2026-12-24** with `jsonschema` 4.26.0 (`Draft202012Validator`) on Python 3.10.6, a scratch venv installed
with the owner's yes, as `python -I` from this folder after `p4-02-book-schema.m2`. `check_schema` raised nothing:

```
samples: sample-course-en valid, sample-case-en valid, sample-howto-en valid, sample-picture-en valid, sample-course-hi valid, sample-picture-ur valid
sample-course-en, each fails: chapter 1 has 4 MCQs; no topic; tips present, not ordered; chapter intro holds a line feed; confirmed not sensitive, yet a page; a 1.1 chapter without its intro
sample-case-en, each fails: first case has 6 parts; medical topic, neither ticked nor confirmed; two medical wordings; ticked, no page; ticked, page says the AI judge added it; medical found, page has only legal
sample-howto-en, each fails: step 1 image has no caption; title ends in a line feed; title holds U+2028
sample-picture-en, each fails: a checklist in Let's talk and play; extras ordered, Let's talk and play null; MCQ answer 3 of 3 options
sample-course-hi, each fails: Hindi set right to left
sample-picture-ur, each fails: version 2 says the order made it
sample-course-en, each passes: back cover of 1 paragraph; a 1.0 document with no chapter intros; unticked, the AI judge added a medical page
sample-howto-en, each passes: version 2 edits a caption
```

**The samples.** The four Phase 3 theme samples in full (`design/book-themes/<type>/`); the `indian-languages` Hindi
chapter 1 and Urdu Part 1 (no extras; a version 2 swaps page 2's picture for a kept upload). The two course books are
1.1, with the theme's intros; the other four stay 1.0, valid under 1.1. C16: what this card wrote.

## Versioning

- Every document carries `schemaVersion` `1.<minor>`, the schema it was written with; validate all with the newest.
- **A consumer may rely on**, for all of 1.x: every field name, type, required or optional status and enum value; the
  four body shapes; the fixed counts; and that **the newest 1.x schema accepts every 1.x document**. Not the
  reverse: an older schema refuses a newer document's added fields (`additionalProperties: false`), as 1.0 refuses a
  1.1 course book's `intro`.
- **A minor version** (1.1) only adds an optional field or loosens a limit. **A major version** (2.0) is any other
  change: renaming, removing or retyping a field, a new enum value, a tighter limit. It ships with an upgrade in
  `book-model` that reads every 1.x document; a stored version's content is never changed in meaning (F07 AC2).
- **1.1** (2026-12-24) added `CourseBody` chapters' `intro` (owner, D-Q3), required from 1.1 on (C18), and tightened
  the rules between `profile` and the rest, MCQ answers, one wording per kind and line breaks in `Text`. Each refuses
  only what the spec forbids and no book is stored yet, so it stays minor; once books are stored, a tightening is major.
- **May change with no schema change:** the caps (`layout`), the template's fixed words and heading words
  (`languages`), image counts and maximum pages per tier (`catalog`), readability limits (`validator`).

## Choices this card made

None is the owner's; each is this card's (p4-02, its m1 and m2, 2026-12-24), with the alternative it beat.

- **C1** Samples in the schema's `examples`, because the card may write only two files. Beat: one fixture file per
  sample (needs a change to the card's modules). Revisit when app tests need the fixtures as files.
- **C2** `profile` copied into every version, so `layout.compose`, `validator.freeChecks` and `validator.judge` get
  one self-contained object holding every order-time fact ([sweep](#order-facts-later-versions-read)), and no later
  version needs `orders`. Beat: profile once per book (a second argument everywhere). Cost: `addVersion` compares it.
- **C3** Composed parts are not stored ([table](#parts-of-a-book-stored-or-composed)). Beat: storing them (two copies drift).
- **C4** Plain text, no markup, one paragraph per array item, no line break of any kind. Beat: Markdown or HTML, which
  would let generated text carry layout (SPEC C3) and must be cleaned.
- **C5** The schema admits what a user may save past a warning (empty text, no marked MCQ answer, a long picture-book
  page); feature-04 judges generated versions. Beat: a strict schema, refusing saves feature-07 AC13 allows.
- **C6** Feature-05 AC19's counts (3, 1, 5, 3, 4) and AC12's seven parts are in the schema: feature-05 says its
  criteria hold for every version, user-edited ones included.
- **C7** No cap values in the schema; each editable capped field names its `layout.fieldLimits` entry (module map A5).
- **C8** Language is one of nine `{code, script, direction}` triples, codes from ISO 639-1 [loc] and ISO 15924 [iso].
  Urdu is `Arab`; Nastaliq is the template's font (F12 AC17). Beat: `Aran` [iso], a font decision in the data.
- **C9** No files, so no printer names: `library` owns them (`library_files`) and remakes them from content (SPEC C2).
- **C10** A paid image swap is `origin: "edit"`: F08 D5 (owner) shows four labels; a swap sits in F7, Edit. Beat:
  `image-swap` (no D5 label; the charge marks a paid swap, F07 AC24, AC33); `rewrite` (F07 AC16). Revisit if asked.
- **C11** Chapter, section, case, step and part titles count as "each chapter's text" (F07 AC7).
- **C12** Shapes the spec leaves open, taken from the Phase 3 themes: tips may have a heading; MCQs have 2 to 4
  options and may have an explanation; worksheet items are write, choose, table or draw; a case part is paragraphs,
  bulleted lists or a table (doses).
- **C13** The copyright year, 2026 or later, is stored with the version, so content alone remakes the page (SPEC C2).
- **C14** The disclaimer wording is copied into the version with its `wordingRef`: `layout` may not call
  `content-policy` (module map, allowed calls), and the validator compares the copy with the wording in force.
- **C15** Ids are opaque strings of up to 128 letters, digits and `_ . : -`.
- **C16** In the samples, this card wrote: the Hindi back cover and QnA model answers (translated from the English
  course, not checked by a native reader), the case book's table columns, the Urdu version 2, every image's `asset`
  and `source`, and every `profile.topic`, `orderedAt` and topic-check result (the themes record none).
- **C17** The free preview gets no shape here. Beat: a `Preview` definition now (it would fix the shape of a feature
  outside the core slice before `orders` is planned). Revisit when Phase 5 plans F2's free preview.
- **C18** `generation` writes every course chapter's `intro`; `CourseIntrosFrom11` refuses a 1.1+ book lacking one.
  Beat: naming only the writer and the validator (nothing refuses a missing intro before `layout`). Revisit at 2.0.
- **C19** The author's reading of D-Q4's "free text, fixed boxes", not the owner's words. Fixed: worksheet items, options,
  table columns, `blankRows` (empty rows are a box), picture-book parts (the book's chapters, F07 AC8). Free: a case
  part's paragraph and list blocks (fixed: its table blocks). Beat: free columns (one changes every row), fixed case blocks (its prose). Revisit if the owner differs.

## Decisions by the owner

The owner's answers to `AskUserQuestion`, 2026-12-24, each the recommended option (HANDOFF §Decisions):
- **D-Q1** An image's caption is editable text. Schema: `Figure.caption` is a `Text`; editor table above.
- **D-Q2** The user changes text only: no section, step, case or picture-book page is added or removed; a change of
  shape goes through Rewrite with AI. Checked by `library.addVersion` with `book-model.sameShape`, not the schema.
- **D-Q3** The course theme's one-line chapter intro stays, editable: `CourseBody` chapters' `intro`, schema 1.1 (C18).
- **D-Q4** "Free text, fixed boxes": inside the text, paragraphs and bullet points may be added or removed; callouts,
  quiz answer options and table rows stay fixed, changed only by Rewrite with AI. Read wider by the author: C19.
- **D-C12** The back-cover description may be 1 to 4 paragraphs when edited (3 or 4 when generated), under the cap.

## Sources

All read 2026-12-24.
- [js] JSON Schema 2020-12 Validation, §7.2.1 (`format` assertion "MUST be disabled by default"), §9.5 (`examples`): https://json-schema.org/draft/2020-12/json-schema-validation
- [iso] ISO 15924 code list (Latn, Deva, Beng, Taml, Telu, Mlym, Knda, Arab; Aran "Arabic (Nastaliq variant)"): https://www.unicode.org/iso15924/iso15924-codes.html
- [loc] ISO 639-2 list with ISO 639-1 codes (en, hi, mr, bn, ta, te, ur, ml, kn): https://www.loc.gov/standards/iso639-2/php/code_list.php
