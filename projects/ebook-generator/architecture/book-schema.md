# Book schema — what `book-schema.json` holds, and why

> One JSON Schema (draft 2020-12) for every book: its versions, each version's content, the four book types, images,
> captions, the copyright, disclaimer and cover pages, and the language with its script direction. The writer, the
> validator, the editor, `layout` and `library` all read it through `book-model` ([module-map.md](module-map.md)).
> Written for `p4-02-book-schema` on 2026-12-24 by the architect session. Every choice not traced to the spec, the
> owner or the module map is this card's own and listed in [Choices](#choices-this-card-made).

## INDEX
1. [Editable fields and their limits](#editable-fields-and-their-limits) — when building the editor or `layout.fieldLimits`
2. [How to read the schema](#how-to-read-the-schema) — before writing code against it
3. [Field trace](#field-trace) — before adding, changing or removing a field
4. [Parts of a book: stored or composed](#parts-of-a-book-stored-or-composed) — when composing a page or a file
5. [What the schema does not check](#what-the-schema-does-not-check) — when writing `book-model.validate` or the validator
6. [Order facts later versions read](#order-facts-later-versions-read) — when building a rewrite, fix, check or swap
7. [Validation run](#validation-run) — to repeat the check of the six samples (AC2)
8. [Versioning](#versioning) — before changing the schema or reading an old book
9. [Choices this card made](#choices-this-card-made) — for the reviewer and the owner
10. [Questions for the owner](#questions-for-the-owner) — what only the owner can settle
11. [Sources](#sources)

## Editable fields and their limits

Editable means feature-07 AC7 lets the user change it. Three kinds of limit apply, and no other:

- **Cap**: the editor takes no more characters (feature-07 AC9; owner 2026-12-23 for the back cover, with a live
  counter). The number is not in the schema: it is sized to the theme's type, so `layout` owns it (module map A5) and
  exposes it as `layout.fieldLimits(type).<name>`. How characters are counted for a cap is also `layout`'s.
- **Pages**: no save outside N to N+2 pages (feature-07 AC12, feature-05 AC29), whichever field grew.
- **Place warning**: text too long for a fixed-size place (a case page, a picture-book page, a callout box) is a
  warning the user may save past; the place then grows (feature-05 AC30, D3).

| Field (in `$defs`) | Editable by | Limit |
|---|---|---|
| `Cover.title` | feature-07 AC7, AC9 | Cap `fieldLimits(type).title`; Pages |
| `Cover.subtitle` | feature-07 AC7, AC9 | Cap `fieldLimits(type).subtitle`; Pages |
| `Cover.author` | feature-07 AC7, AC9 | Cap `fieldLimits(type).author`; Pages |
| `BackCover.description` | feature-07 AC7 (owner 2026-12-23, X4) | Cap `fieldLimits(type).backCoverDescription`, all paragraphs together, live counter (owner 2026-12-23); Pages |
| Chapter text: `CourseBody` titles, section headings and paragraphs, callouts, summary; `CaseBody` chapter and case titles, the seven parts; `HowToBody` title, achieve, needs, step titles and text, mistakes, check; `PictureBody` part titles and page text | feature-07 AC7 "each chapter's text" (titles included: this card's reading, C11) | Pages; Place warning for case pages, picture-book pages and callouts |
| `Extras.tips`, `Extras.worksheet` (title, instructions, labels, options, cells), `Extras.qna` | feature-07 AC7 | Pages |
| `Extras.mcqs` (question, options, `answer`) | feature-07 AC7 | Pages; an MCQ with no marked answer (`answer: null`) is a warning (feature-07 AC13) |
| `Extras.checklist` | feature-07 AC7 | Pages |
| `Image.asset`, `Image.source` in any place, the cover's included | feature-07 AC7, AC23–AC25, by a swap only | the upload rules of feature-06 AC11–AC14; Pages |
| `Figure.caption` | open: [Q1](#questions-for-the-owner) | Pages, if editable |

Not editable: `Profile`, `CopyrightPage`, `DisclaimerPage`, and the number and order of chapters and extras
(feature-07 AC8; feature-05 AC19). Whether a section, step, case or page may be added or removed is [Q2](#questions-for-the-owner).

## How to read the schema

- **Lines 1 to 664 are the schema; the rest are six sample books** in its `examples` keyword (2020-12 §9.5:
  "sample JSON values associated with a particular schema" [js]). Read with a line limit to skip them.
- The root is a `Book`: `schemaVersion`, `bookId`, `versions`. Each `Version` holds provenance and one `BookContent`.
  Validate one version's content alone against `#/$defs/BookContent`.
- `BookContent` = `profile` (fixed at the order) + `cover` + `backCover` + `copyrightPage` + `disclaimerPage` + `body`.
  `profile.type` picks the body's shape: `CourseBody`, `CaseBody`, `HowToBody` or `PictureBody`.
- Image places: a **required** place holds an `Image` and has no caption (cover, chapter opener, case photo,
  picture-book page). An **optional** place holds `null` or a `Figure` (an `Image` with its caption): course sections
  and how-to steps (feature-05 AC21–AC23, D7).
- All text is a `Text`: plain Unicode, one line, no markup (C4). `Paragraphs` and `Lines` (a bulleted list) are
  arrays of it, never empty.
- `Version.createdAt` is `format: date-time`, which a 2020-12 validator does not assert by default (§7.2.1 [js]):
  the module that makes the version writes it.

## Field trace

"F05 AC10" means feature-05 AC10; likewise F04, F06, F07, F08, F12. A choice of this card is named by its C-number.

| Field (`$defs` / property) | Needed by |
|---|---|
| `Book.schemaVersion` | the schema gate's versioning item (`definition-of-done.md`); [Versioning](#versioning) |
| `Book.bookId`, `Id` | F08 AC1 (books listed with their versions); ids issued by the owning module, C15 |
| `Book.versions` | F08 AC1, AC2; F07 AC2, AC4 (every version kept, none changed) |
| `Version.number` | F08 AC2 (versions 1 to k, then k+1) |
| `Version.createdAt` | F08 AC1 (when it was made) |
| `Version.origin` | F08 AC1, D5 (the order, an edit, a rewrite with AI, a fix); a paid image swap is an edit, C10 |
| `Version.madeFrom` | F07 AC4, AC19, AC24 (a version is made from a named version) |
| `Version.content`, `BookContent` | SPEC C2 (structured content is the source of truth); F08 AC14, AC22 (files remade from it) |
| `Profile` (copied into each version) | F12 AC16, F05 D6 (fixed at the order, the same in every version); C2 |
| `Profile.type` | SPEC Scope, F05 AC10–AC17 (four templates) |
| `Profile.language`, `Language.code/script/direction` | F12 AC11 (one of nine, fixed at order), AC14, AC17 (Urdu right to left); C8 |
| `Profile.pagesOrdered` | F05 AC2, AC27–AC29; F08 AC15; F04 AC13 (N to N+2); 24 to 300 (R11; SPEC F2 step 1) |
| `Profile.tier` | F05 AC22, F06 AC7 (the tier's image count) |
| `Profile.readerLevel` | F04 AC11 (readability per level and language) |
| `Profile.extrasOrdered.*` | F05 AC17, AC18; F04 AC8 (each extra the order asked for) |
| `Profile.caseHeadingSet` | F05 AC13, D6 (medical or general headings, kept for every version); medical exactly when `topicCheckKinds` holds medical |
| `Profile.topic` | F02 AC29 (recorded with the order); F04 AC16, F07 AC29 (the AI judge scores fit to the topic, in every rewrite, fix and check with AI); F12 AC13 (typed in any language) |
| `Profile.orderedAt` | F04 AC12, D2 (the wording in force when the book was ordered, for a page a rewrite or fix adds later, F07 AC20) |
| `Profile.sensitiveTick` | F02 AC12, AC29; F04 AC23, AC26 (a ticked book carries the page; all three wordings when no kind was found) |
| `Profile.confirmedNotSensitive` | F02 AC11, AC29; F04 AC25, F07 AC20 (a confirmed book gets no page when the judge finds a kind) |
| `Profile.topicCheckKinds` | F04 AC26 (a wording for each kind the topic check found); F05 D6 (case headings); F02 AC11 (tick or confirm when not empty) |
| `BookContent.cover`, `Cover.title/subtitle/author` | F05 AC4, AC5 (front cover, title page); F07 AC7, AC9 |
| `Cover.image` | F05 AC4, AC21 (one cover image, a required place) |
| `BookContent.backCover`, `BackCover.description` | F05 AC6, D1 (3 or 4 paragraphs); F07 AC7; owner 2026-12-23 (cap); C12 |
| `BookContent.copyrightPage`, `CopyrightPage.year` | F05 AC5, D8 (©, year the version was made, author as holder, title); C13 |
| `BookContent.disclaimerPage` | F05 AC1, AC8; F04 AC23–AC27; F07 AC8, AC15 |
| `DisclaimerPage.addedBecause` | F04 AC23, AC24 (the version tells the user it was added and why) |
| `DisclaimerPage.wordings`, `.kind`, `.heading`, `.paragraphs` | F04 AC26 (a wording per kind found, or all three); F12 AC26 (in the book language); C14 |
| `DisclaimerPage.wordings.wordingRef` | F04 AC12, D2 (the wording in force when the book was ordered) |
| `Image.asset` | F06 AC2, AC3 (the image itself is the `images` module's) |
| `Image.source` | F06 AC2, AC18, AC19 (generated, restyled upload, kept upload); F07 AC23–AC25 |
| `Figure.image`, `Figure.caption`, `OptionalPlace` | F05 AC10, AC14, AC22, AC23, D7 (optional places, captions in the book language) |
| `BookContent.body` | F05 AC1 (chapters in the type's order) |
| `Extras.tips`, `Tip.text` | F05 AC18, AC19 (3 tips); `Tip.heading` optional, as the case and how-to themes draw it, C12 |
| `Extras.worksheet`, `Worksheet.title/instructions/items`, `WorksheetItem.*` (`kind`, `label`, `options`, `columns`, `rows`, `blankRows`) | F05 AC18, AC19 (1 worksheet); F07 AC7 (worksheet text); item kinds, C12 |
| `Extras.mcqs`, `Mcq.question/options/answer` | F05 AC19 (5 MCQs), AC20 (answers only in the key); F04 AC10; F07 AC7, AC13 |
| `Mcq.explanation` | F05 AC20 (the answer key), as the case and how-to themes print it, C12 |
| `Extras.qna`, `Qna.question/modelAnswer` | F05 AC19 (3), AC20; F04 AC10 |
| `Extras.checklist` | F05 AC18, AC19 (4 statements); R46; not in picture books, F05 AC16 |
| `CourseBody.chapters`: `title`, `openerImage`, `sections`, `summary`, `extras` | F05 AC10 (opener with number, title, image; sections; summary; extras), AC21 |
| course section: `heading`, `paragraphs`, `figure`, `callouts`; `Callout.kind/text` | F05 AC10 (numbered sections, one optional image with caption, Tip or Key point boxes) |
| `CaseBody.chapters`: `title`, `cases`, `extras` | F05 AC11, D2 (chapters by category, extras after the last case) |
| case: `title`, `photo`, `parts`; `Block.kind/text/items/columns/rows` | F05 AC12 (one page: title, one photo, seven parts), AC13, AC21; block kinds, C12 |
| `HowToBody.chapters`: `title`, `achieve`, `needs`, `steps`, `mistakes`, `check`, `extras` | F05 AC14 (title, five parts in order, extras) |
| step: `title`, `text`, `figure` | F05 AC14 (numbered steps, one optional image with caption) |
| `PictureBody.parts`: `title`, `pages`; page: `text`, `picture` | F05 AC15 (short titled parts; one picture and 1 to 3 sentences a page), AC21 |
| `PictureBody.letsTalkAndPlay` | F05 AC16, AC17 (extras once, after the last part, no checklist; absent when none ordered) |

No field names a vendor or a library (AC4): checked by listing all 79 property names from the schema; the four
file formats and the printers are not in it (C9).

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

The schema checks rules inside one object (the tick, confirmation and kinds in `Profile`; a version's provenance). It
cannot check these, which are `book-model.validate`'s, or the validator's (feature-04):

- `Extras` holds exactly the extras `profile.extrasOrdered` names; `letsTalkAndPlay` is `null` only when none.
- `Mcq.answer` is below the number of options; each table row has as many cells as columns.
- `disclaimerPage.wordings` has one wording per kind, and the kinds follow feature-04 AC26.
- `copyrightPage.year` is the year of the version's `createdAt`.
- Caps, sentence counts, page counts, image counts per tier, readability and characters (feature-04 AC8–AC15).
- **Across versions:** every version's `profile` is the same, numbers run 1, 2, 3 without a gap, and `madeFrom` is
  lower than `number`. `book-model.validate(content)` sees one version; which module checks these is a gap for the
  module map (`library` holds the versions).

## Order facts later versions read

Swept 2026-12-24 over every feature's Data in, for each path that makes or reads a later version: rewrite and check
with AI (F7), fix (F10), image swap (F6, F7), file remake (F8 AC22). Order-time facts each needs, and where they live:

| Fact | Read by | Carried in |
|---|---|---|
| type, language, N, tier, reader level, extras ordered, case headings | all paths (F04 In, F05 In) | `profile` |
| topic; tick; confirmation; topic-check kinds; order time | rewrite, fix, check with AI (F04 In, AC12, AC16, AC23–AC26; F07 AC20, AC29) | `profile` (added after round 1) |
| style guide (preset, image model), character references, uploads with mark, placement and rights tick | swap, fix (F06 AC3, AC36, Persisted) | `images` (`images_guides`, `images_assets`), by book; `edits` and `generation` may call it |
| how it was paid, delivery date, fix windows | fix and its refund (F10 In, Persisted) | `orders`, `fixes`; `fixes` may call `orders` |
| preview kept (F04 AC7) | the order's version only; later versions treat those parts like any other (F04 D5) | `orders` |

`content-policy.disclaimer(kind, lang)` takes no date, so picking the wording in force at `orderedAt` is a gap for the
module map.

## Validation run

The check: each sample book validates, and each copy broken in one named way fails (two for course and case). Run from this folder:

```sh
python3 - book-schema.json <<'EOF'
import json, sys, copy
from jsonschema import Draft202012Validator as V
S = json.load(open(sys.argv[1], encoding="utf-8")); V.check_schema(S); v = V(S)
c = lambda b: b["versions"][0]["content"]
pr = lambda b: c(b)["profile"]
breaks = [
 ("sample-course-en", "chapter 1 has 4 MCQs", lambda b: c(b)["body"]["chapters"][0]["extras"]["mcqs"].pop()),
 ("sample-course-en", "no topic", lambda b: pr(b).pop("topic")),
 ("sample-case-en", "first case has 6 parts", lambda b: c(b)["body"]["chapters"][0]["cases"][0]["parts"].pop()),
 ("sample-case-en", "medical topic, neither ticked nor confirmed", lambda b: pr(b).update(sensitiveTick=False)),
 ("sample-howto-en", "step 1 image has no caption", lambda b: c(b)["body"]["chapters"][0]["steps"][0]["figure"].pop("caption")),
 ("sample-picture-en", "a checklist in Let's talk and play", lambda b: c(b)["body"]["letsTalkAndPlay"].update(checklist=["a"] * 4)),
 ("sample-course-hi", "Hindi set right to left", lambda b: pr(b)["language"].update(direction="rtl")),
 ("sample-picture-ur", "version 2 says the order made it", lambda b: b["versions"][1].update(origin="order"))]
books = {ex["bookId"]: ex for ex in S["examples"]}
for ex in S["examples"]:
    print(f'{ex["bookId"]}: sample {"INVALID" if list(v.iter_errors(ex)) else "valid"}')
for book, why, f in breaks:
    bad = copy.deepcopy(books[book]); f(bad)
    print(f'{book}: broken copy ({why}) {"fails" if list(v.iter_errors(bad)) else "PASSES"}')
EOF
```

**Output, run 2026-12-24** with `jsonschema` 4.26.0 (`Draft202012Validator`, a conforming validator) on Python
3.10.6, installed with the owner's yes in a scratch virtual environment (`python3 -m venv`, `pip install jsonschema`);
the command above run with that environment's `python -I`, from this folder; re-run after round 1 added the order
facts. `check_schema` raised nothing. It printed:

```
sample-course-en: sample valid
sample-case-en: sample valid
sample-howto-en: sample valid
sample-picture-en: sample valid
sample-course-hi: sample valid
sample-picture-ur: sample valid
sample-course-en: broken copy (chapter 1 has 4 MCQs) fails
sample-course-en: broken copy (no topic) fails
sample-case-en: broken copy (first case has 6 parts) fails
sample-case-en: broken copy (medical topic, neither ticked nor confirmed) fails
sample-howto-en: broken copy (step 1 image has no caption) fails
sample-picture-en: broken copy (a checklist in Let's talk and play) fails
sample-course-hi: broken copy (Hindi set right to left) fails
sample-picture-ur: broken copy (version 2 says the order made it) fails
```

**The samples.** Course, case book, how-to and picture book are the four Phase 3 theme samples in full
(`design/book-themes/<type>/`). Hindi and Urdu are the `indian-languages` excerpts as rendered: the Hindi course's
chapter 1, the Urdu picture book's Part 1 with no extras. The Urdu book has a second version, an edit that swaps
page 2's picture for a kept upload, so that versions are exercised. See C16 for what this card wrote itself.

## Versioning

- Every document carries `schemaVersion` `1.<minor>`. The app ships one schema file; validate with it.
- **A consumer may rely on**, for all of 1.x: every field name, type, required or optional status and enum value; the
  four body shapes; the fixed counts; and that a document valid under 1.n is valid under every later 1.x.
- **A minor version** (1.1) only adds an optional field or loosens a limit. **A major version** (2.0) is any other
  change: renaming, removing or retyping a field, a new enum value, a tighter limit. It ships with an upgrade in
  `book-model` that reads every 1.x document; a stored version's content is never changed in meaning (F07 AC2).
- **May change with no schema change:** the caps (`layout`), the template's fixed words and heading words
  (`languages`), image counts and maximum pages per tier (`catalog`), readability limits (`validator`).

## Choices this card made

None is the owner's; each is this card's (p4-02, 2026-12-24), with the alternative it beat.

- **C1** Samples in the schema's `examples`, because the card may write only two files. Beat: one fixture file per
  sample (needs a change to the card's modules). Revisit when app tests need the fixtures as files.
- **C2** `profile` copied into every version, so `layout.compose(content, format)`, `validator.freeChecks(content, …)`
  and `validator.judge(content, …)` get one self-contained object, and no later version needs `orders` (which
  `edits` and `generation` may not call). It holds every order-time fact a later version reads ([sweep](#order-facts-later-versions-read)).
  Beat: profile once per book (a second argument everywhere). Cost: see [the gap](#what-the-schema-does-not-check).
- **C3** Composed parts are not stored ([table](#parts-of-a-book-stored-or-composed)). Beat: storing them (two copies drift).
- **C4** Plain text, no markup, one paragraph per array item. Beat: Markdown or HTML, which would let generated text
  carry layout (SPEC C3) and must be cleaned.
- **C5** The schema admits what a user may save past a warning (empty text, an MCQ with no marked answer, a long
  picture-book page); feature-04's checks judge generated versions. Beat: a strict schema, which would refuse a
  save feature-07 AC13 allows.
- **C6** Feature-05 AC19's counts (3, 1, 5, 3, 4) and AC12's seven parts are in the schema: feature-05 says its
  criteria hold for every version, user-edited ones included.
- **C7** No cap values in the schema; each editable capped field names its `layout.fieldLimits` entry (module map A5).
- **C8** Language as one of nine fixed `{code, script, direction}` triples, codes from ISO 639-1 [loc] and ISO 15924
  [iso]. Urdu is `Arab`; Nastaliq is the font the template sets (F12 AC17). Beat: `Aran`, "Arabic (Nastaliq
  variant)" [iso], which would put a font decision in the data.
- **C9** No files in the schema: `library` owns them (`library_files`) and remakes them from content (SPEC C2). This
  also keeps printer names out of the data.
- **C10** A paid image swap's version shows as an edit: F08 D5 has four labels and a swap is part of F7.
- **C11** Chapter, section, case, step and part titles count as "each chapter's text" (F07 AC7).
- **C12** Shapes the spec leaves open, taken from the Phase 3 themes: tips may have a heading; MCQs have 2 to 4
  options and may have an explanation; worksheet items are write, choose, table or draw; a case part is paragraphs,
  bulleted lists or a table (doses); the back cover has 1 to 4 paragraphs (3 or 4 when generated).
- **C13** The copyright year is stored with the version, so content alone remakes the page (SPEC C2).
- **C14** The disclaimer wording is copied into the version with its `wordingRef`: `layout` may not call
  `content-policy` (module map, allowed calls), and the validator compares the copy with the wording in force.
- **C15** Ids are opaque strings of up to 128 letters, digits and `_ . : -`; a copyright year is 2026 or later.
- **C16** In the samples, this card wrote: the Hindi back cover and QnA model answers (the excerpt shows neither;
  translated from the English course, not checked by a native reader), the case book's table columns, the Urdu
  second version, every image's `asset` and `source` (the samples' art is the designer's drawings), and every
  `profile.topic`, `orderedAt` and topic-check result (the themes record none; the case book is ticked and medical).

## Questions for the owner

- **Q1** Is an image's caption part of the chapter text the user may edit, or does it stay with the image? The schema
  holds it either way; the editor and the table above wait for the answer.
- **Q2** While editing, may the user add or remove a section, a step, a case or a picture-book page, or only change
  text? The schema allows any number from 1; feature-07 AC8 fixes only the number and order of chapters.
- **Q3** The Phase 3 course theme prints a one-line chapter introduction on the opener page, which no criterion asks
  for. Keep it (a new editable field, schema 1.1) or drop it? Schema 1.0 has no field for it.

## Sources

- [js] JSON Schema 2020-12 Validation, §7.2.1 (`format` assertion "MUST be disabled by default"), §9.5
  (`examples`, "sample JSON values associated with a particular schema"):
  https://json-schema.org/draft/2020-12/json-schema-validation, read 2026-12-24.
- [iso] ISO 15924 code list (Latn, Deva, Beng, Taml, Telu, Mlym, Knda, Arab; Aran "Arabic (Nastaliq variant)"):
  https://www.unicode.org/iso15924/iso15924-codes.html, read 2026-12-24.
- [loc] ISO 639-2 list with ISO 639-1 codes (en, hi, mr, bn, ta, te, ur, ml, kn):
  https://www.loc.gov/standards/iso639-2/php/code_list.php, read 2026-12-24.
