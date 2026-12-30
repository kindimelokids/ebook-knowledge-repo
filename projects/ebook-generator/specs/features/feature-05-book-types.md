---
id: feature-05-book-types
title: Lay out a book by its type
flow: F5
priority: must
status: draft
spec: ../SPEC.md
created: 2026-12-23
---

# feature-05 — Lay out a book by its type

## INDEX
1. [Acceptance criteria](#acceptance-criteria) — the contract; read first
2. [User story](#user-story) and [Terms](#terms-used-here)
3. [States and edge cases](#states-and-edge-cases)
4. [Data in / data out](#data-in--data-out)
5. [Out of scope](#out-of-scope)
6. [Open questions](#open-questions) — owner answers (Q1–Q12) and delegated choices (D1–D9; D10–D12 added 2026-12-29 by `p5-04`)
7. [Assumptions](#assumptions) — points with one real answer
8. [Traceability](#traceability)
9. [Practice](feature-05-practice.md) — counts and formats by type, curriculum and pages; worked examples; worksheets; layout text (AC32 to AC41, D13 to D18)

## User story

As a user, I want every version of my book laid out in its type's fixed template, so that every page looks
consistent, the book has the parts its type needs, and it keeps the page count I ordered.

## Terms used here

| Term | Means exactly |
|---|---|
| N | The page count ordered (R11, R18) |
| Template | One book type's fixed page order, sections, image places and theme (Q12); the AI supplies content only (C3) |
| Theme | One type's fonts, colours and spacing, one per type (Q12); its values are designed in Phase 3. In every theme, text of 24 pt or below is 100% black ink, on screen and in print (owner G8, 2026-12-29; D12) |
| Fixed-size place | A place whose room is set by the template: a case page, a picture-book page's 1 to 3 sentences, a callout box, the cover's title, subtitle and author, the back cover's description |
| Extras | What F2 lets the user order: tips, a worksheet, MCQs, QnA, the "how much did you learn" checklist (R2, R33, R46) |
| Required / optional image place | A place filled in every tier / a place filled only while the book holds fewer images than m (Q11, A5) |
| Tier's image count | T, set per tier in Phase 4: a floor on the images the whole book holds, required and optional places together, AI images and uploads (feature-06 AC7, AC8); the book holds m = max(T, its required places) (A5, D10) |
| Content page | A picture-book page of its parts: one picture and 1 to 3 sentences (AC15); not a front-matter, "Let's talk and play" or answer-key page |
| Print interior, wrap cover | The print-ready PDF's interior and its cover PDF, as feature-08 AC15 and AC19 define them |

## Acceptance criteria

Every criterion holds for every version (generated, rewritten with AI, fixed, or edited by the user), in the
screen PDF, the print interior and a fixed-layout EPUB, unless it names one. A reflowing EPUB carries the same
parts in the same order (N3). In an Urdu book every page is the template mirrored (feature-12 AC17).

### A. Parts and page order, every type

- **AC1** — Given a version of any type, when its screen PDF is opened, then its pages come in this order: front
  cover; title page; copyright page; the disclaimer page when the book has one (Q9); the contents page; the
  chapters in the type's order, each followed by its extras (section F; a picture book's extras come once, AC17);
  the answer key when the book has practice items (AC20); the back cover. Nothing else is in the book (Q8).
- **AC2** — Given a version, when its pages are counted, then every page in AC1, covers and disclaimer page
  included, counts toward the N to N+2 (N3, R18), and no blank page is anywhere in the book (Q10), except the
  print interior's last page, which feature-08 AC15 leaves blank (AC25).
- **AC3** — Given any chapter (or a picture book's part, or a case book's first case page of a chapter), when the
  version is laid out, then it starts at the top of a new page, whichever side that page falls on (Q10).
- **AC4** — Given a version, when its front cover is opened, then it shows the title, the subtitle when there is
  one, the author's name (the one given on the order: feature-02 AC1, D4) and one cover image (a required image
  place), in the type's cover layout (A7).
- **AC5** — Given a version, when its title page is opened, then it shows the title, the subtitle when there
  is one, and the author; and its copyright page shows "©", the year the version was made and the author's name as the holder, the book's
  title, and no name, logo or link of the app (D8; R21).
- **AC6** — Given a version, when its back cover is opened, then it shows the title, a description of the book of
  3 or 4 short paragraphs as written with the book, 1 to 4 once the user has edited it (feature-07 AC7), and the
  author's name; no image place (D1). Edited, it stays under a hard character cap sized to fit the cover at the
  theme's type size, with a live counter (owner 2026-12-23; the number is `layout`'s), so it never overflows.
- **AC7** — Given a version, when its contents page is opened, then it lists every chapter with the page it starts
  on, a picture book's "Let's talk and play" section (AC17) and the answer key when there is one; a case book
  also lists every case under its chapter (D9). It runs onto more pages when it needs them (A3). The cover, title,
  copyright and contents pages carry no page number (A1; `book-design` C5.3).
- **AC8** — Given a version with the disclaimer page (F4, R24, R36), when it is opened, then the page is its own
  page right after the copyright page and before the contents page (Q9).
- **AC9** — Given two books of the same type, in the same language, when any page of one is compared with the
  page of the same kind in the other, then they use the same fonts, colours and spacing, the template's own values: only text and images
  differ (Q12; N5; C3; feature-04 AC14 checks N5, the reflowing EPUB included). Every text style of 24 pt or below
  is 100% black ink, on screen and in print (owner G8, 2026-12-29: option (a); D12).

### B. Course / workbook

- **AC10** — Given a course / workbook chapter, when it is laid out, then it opens with an opener page showing the
  chapter's number, its title, a one-line intro the user may edit (feature-07 AC7) and one image (a required image
  place); then one or more numbered sections
  (1.1, 1.2 ...), each with its heading and short text, one optional image place with a caption (D7), and any
  number of boxed "Tip" or "Key point" callouts; then a short summary; then its extras (Q1;
  `book-design` C8.1–C8.3).

### C. Reference / case book

- **AC11** — Given a reference / case book, when it is laid out, then its cases are grouped into chapters by
  category, and each chapter's title sits in a bar at the top of its first case page, with no separate opener
  page; the chapter's extras follow its last case (D2).
- **AC12** — Given a case, when it is laid out, then it fills exactly one page: its title, one photo (a required
  image place) and seven parts in this order, each under its heading, on every case page of the book (Q2;
  KICKOFF §3 Book types; `book-design` C3.3, C9.1, C9.4).
- **AC13** — Given a case book, when it is ordered, then the order-time topic check records whether its topic is
  medical; given one recorded medical, when its cases are laid out, then the seven headings are Complaints, Diagnosis, Investigations, Treatment, Advice, Follow-up,
  Complications; given any other topic, they are Situation, What it is, How to check, What to do, Advice, When to
  review, What can go wrong (Q5). Which set a book has is recorded with the order and kept for every version
  (D6). Each heading is shown in the book's language (feature-12 AC14).

### D. How-to / guide

- **AC14** — Given a how-to / guide chapter, when it is laid out, then it has its title and these five parts in
  this order, each under its heading: what you will achieve; what you need; numbered steps, each with one
  optional image place with a caption (D7); common mistakes; how to check it worked; then its extras (Q3).

### E. Children's picture book

- **AC15** — Given a picture book, when its content pages are laid out, then every content page holds one large
  picture (a required image place) and 1 to 3 short sentences; the book is told in short titled parts, each
  part's title on its first page (Q4).
- **AC16** — Given a picture book, when it is laid out, then no page carries the "how much did you learn"
  checklist (R46), and no extras sit between its parts.
- **AC17** — Given a picture book with extras ordered, when it is laid out, then they come once, after the last
  part, in one section titled "Let's talk and play", in the order and numbers of AC19 for the whole book (Q6).
  Given none ordered, the section is not in the book.

### F. Extras and the answer key

- **AC18** — Given a chapter of a course, case book or how-to book with extras ordered, when it is laid out, then
  they follow the chapter in this order, each under its own heading, and only those ordered: tips, worksheet,
  MCQs, QnA, the "how much did you learn" checklist (Q7); a worksheet only where feature-05-practice AC37 puts one,
  and a curriculum book's QnA place holds its exam formats (feature-05-practice AC33).
- **AC19** — Given extras ordered, when they are counted, then a course, case or how-to chapter holds 3 tips, 4
  checklist statements and the MCQs, QnA or exam formats that scale with its share of the pages (feature-05-practice
  AC32 to AC35, D13, D14); a picture book holds, once, 3 tips, 5 MCQs and 3 QnA (D4, kept for it: D18); a worksheet
  is feature-05-practice AC37's. These are the numbers feature-04 AC8 checks.
- **AC20** — Given a book with MCQs or QnA, when it is laid out, then no answer is printed with its question;
  every practice item's answer (feature-05-practice AC38, worksheet tasks included) is in one answer key after the last chapter (after "Let's
  talk and play" in a picture book), grouped under each chapter's title, a picture book's under "Let's talk and
  play" (Q7; `book-design` C3.4).

### G. Image places

- **AC21** — Given a version of any tier, when its images are placed, then every required image place is filled:
  the front cover, each course chapter opener, each case's photo and each picture-book content page (Q11).
- **AC22** — Given a version whose tier's image count is T, when its images are placed, then the required places
  are filled first, then the optional places in book order until the book holds m = max(T, its required places)
  images in all, required ones included, and no more (feature-06 AC7; A5, D10). An optional place left unfilled leaves no gap: the text closes up, on
  that page and every page after it (Q11, A5).
- **AC23** — Given an image in a section or step place, when the page is opened, then it has a caption in the
  book's language; images in the cover, chapter-opener, case-photo and picture-book places have none (D7).

### H. Page size and print files

- **AC24** — Given a version, when any of its PDFs or a fixed-layout EPUB is opened, then its page size is the
  type's: A4 (8.27×11.69 in) for course / workbook and reference / case book, 6×9 in for how-to / guide,
  8.5×8.5 in for children's picture book; the screen PDF and the print interior share it as their trim size, the
  interior adding feature-08 AC18's bleed where art reaches the edge; the wrap cover is sized by feature-08 AC19,
  and a fixed-layout EPUB keeps the page's shape (D5, A2).
- **AC25** — Given a version's print interior, when it is opened, then it is the screen PDF page for page except
  its first page, a title page without cover art, and its last page, blank (feature-08 AC15).
- **AC26** — Given a version's wrap cover, when it is opened, then it holds the back cover of AC6, the spine and
  the front cover of AC4, in that order from left to right (right to left for Urdu); the back cover leaves the
  printer's barcode area clear (D1); the spine follows feature-08 AC19.

### I. Fit, and what happens when it fails

- **AC27** — Given a generated, fixed or AI-rewritten version, when it is laid out, then every fixed-size place
  holds its content without overflow or cut text, and the page count is N to N+2 (N3, N5).
- **AC28** — *Error path:* Given a generated, fixed or AI-rewritten version outside N to N+2 pages, or with
  content too long for a fixed-size place (a case that does not fit its page, a picture-book page of 4
  sentences), when it is validated, then the parts concerned are regenerated, lengthened or shortened (F4,
  R49; feature-04 AC18, AC19): in a rewrite only the rewritten part (feature-07 AC21), and a previewed part of
  an order's version only for a failure on its own content or pages (feature-04 AC7, SIGN-OFF X9); if they still fail, the attempt fails and the failure path of what made the
  version follows: F3 for an order, F7 for a rewrite, F10 for a fix (A4).
- **AC29** — *Error path:* Given a user's own edit that takes the version outside N to N+2 pages, when they try to
  save it, then it cannot be saved, and the editor shows the page count while they edit (R18, R28).
- **AC30** — *Error path:* Given a user's own edit within N to N+2 pages that makes text too long for a
  fixed-size place, when they save, then the overflow is listed as a warning naming the place, and the user may
  go back and fix it or save anyway (R28; feature-07 AC13). Saved anyway, the text keeps the template's fonts,
  colours and spacing and nothing of it is cut: a box grows taller, and a case or picture-book page continues
  onto the next page with the rest of its text (D3); that continuation page holds only text, no picture, and
  AC12's one page, AC15's picture and AC21 do not apply to it (D11). The cover's fields cannot overflow (feature-07 AC9).
- **AC31** — *Error path:* Given a version missing a part its type's template requires (AC1, AC10 to AC20), when
  it is validated, then it fails feature-04 AC9, and AC28 applies to a generated, fixed or rewritten version.

## States and edge cases

| State | What the user sees | Notes |
|---|---|---|
| empty | — | F5 runs only on a version with content |
| loading | The progress page's layout stage (F3); the editor's page count (F7) | Shown by F3 and F7 |
| partial | — | A version is laid out whole or not delivered |
| error (recoverable) | Generated: nothing; parts are regenerated. User's edit: page count outside N to N+2, no save; an overflow, a warning the user may save past | AC28–AC30 |
| error (fatal) | The failure path of what made the version (F3, F7, F10) | AC28 |
| success | Every page in its type's template, N to N+2 pages | AC27; N3, N5 |

Edge cases: N = 24 with every extra ordered (front matter and answer key take room from chapters, AC2); a case
book with the disclaimer page (AC8, AC13); an Urdu picture book (mirrored, AC26); a Basic book with fewer
optional images than places (AC22); a picture book with no extras (AC17).

## Data in / data out

**In:** a version's content (title, subtitle, author, chapters and their parts, extras, the back cover's
description, images and captions), its type, language, tier, N, the extras ordered, the disclaimer page if any,
and for a case book the heading set (AC13).
**Out:** the version's pages in its type's template, in every file (R9, feature-08); a pass or a failure of the
fit (AC27–AC31).
**Persisted:** the heading set of a case book, with the order (D6); the layout is remade from the stored content
(C2).

## Out of scope

- The theme's values (fonts, colours, spacing), the cover designs and every page's visual design → Phase 3.
- Words per page per type and how the page count is reached → Phase 4 (`book-design` Open questions).
- Image counts per tier → Phase 4; image making and uploads → feature-06. File rules and the spine → feature-08.
- Which parts the user may edit → feature-07. The checks themselves → feature-04.

## Open questions

**Kept by the owner, 2026-12-23:** at the Phase 2 sign-off the owner kept every answer marked "owner-delegated" below, D1 to D9 included, as their own: each is now "owner
2026-12-23" ([SIGN-OFF.md](../SIGN-OFF.md) §1). All asked of the owner with `AskUserQuestion` on 2026-12-22; none is open.

| # | Question | Blocks | Answer |
|---|---|---|---|
| Q1 | Course / workbook chapter? | AC10 | owner 2026-12-22: opener page, numbered sections with image place and Tip / Key point boxes, summary, extras |
| Q2 | Case layout? | AC12 | owner 2026-12-22: one page per case, same parts in the same places |
| Q3 | How-to chapter? | AC14 | owner 2026-12-22: achieve, what you need, numbered steps, common mistakes, how to check |
| Q4 | Picture book inside? | AC15 | owner 2026-12-22: one picture and 1 to 3 sentences per page, short titled parts |
| Q5 | Case headings, non-medical topic? | AC13 | owner 2026-12-22: same seven slots, neutral names |
| Q6 | Picture book extras? | AC17 | owner 2026-12-22: once, at the end, "Let's talk and play" |
| Q7 | Extras order, answers? | AC18, AC20 | owner 2026-12-22: tips, worksheet, MCQs, QnA, checklist; one answer key at the back |
| Q8 | Front and back matter? | AC1, AC5 | owner 2026-12-22: title page and copyright page, plus the answer key |
| Q9 | Disclaimer page's place? | AC8 | owner 2026-12-22: its own page after the copyright page |
| Q10 | Chapter starts? | AC2, AC3 | owner 2026-12-22: next page, no blank pages ever |
| Q11 | Image places and tier? | AC21, AC22 | owner 2026-12-22: required places in every tier; optional ones up to the tier's count, no gap |
| Q12 | Themes per type? | AC9 | owner 2026-12-22: one fixed theme per type |

**Delegated choices.** The owner told the coordinating session on 2026-12-22 (and again on 2026-12-23) to go
ahead with the recommended approach; each is the option recommended, recorded as "owner-delegated 2026-12-22:
recommended option", and is reviewed by the owner at the Phase 2 sign-off.

| # | Choice | Taken | Weighed against |
|---|---|---|---|
| D1 | Back cover | Title, 3–4 paragraph description (1–4 once edited, owner 2026-12-24), author; barcode area clear in print | Also an author bio (a new F2 field); title and author only (sells less well) |
| D2 | Case grouping | Chapters by category, title bar on the first case page, extras after each chapter | One A to Z run, extras once at the end (`book-design` C3.2) |
| D3 | How a user's edit that overflows a fixed-size place is laid out when saved anyway (R28 makes it a warning; corrected in round 1, see the card) | The place grows: a taller box, or the case or picture-book page continues onto the next page; type unchanged, nothing cut | Text set smaller to fit (breaks N5's type sizes); overflowing text cut from the files (loses the user's words, against feature-07 AC10) |
| D4 | Extras per chapter | Fixed: 3 tips, 1 worksheet, 5 MCQs, 3 QnA, 4 checklist statements. **Superseded 2026-12-31** by D13 to D16 (feature-05-practice) for course, case and how-to books; kept for the picture book (D18) | Scaled to chapter length (harder to check); set by tier (more for higher tiers, one more tier rule) |
| D5 | Page size per type | A4 course and case book (`book-design` C4.2), 6×9 in how-to (C6.1), 8.5×8.5 in picture book (C4.2) | One size for all (A4: picture books lose their square shape); letter size (C4.1: North America only) |
| D6 | Which case headings a book gets | Set by the order-time topic check (medical or not), kept for every version | By the AI judge's finding (may change between versions); a choice on the order form (one more field) |
| D7 | Which images carry captions | Section and step images; not cover, opener, case photo or picture-book pictures | Every image (picture books already have text); none (feature-06 O9 puts words only in captions) |
| D8 | Copyright page | ©, year, author as holder, title; nothing of the app | Also "made with" the app's name (against R21's owned, sellable book) |
| D9 | Case book contents page | Chapters and every case under each | Chapters only (shorter, but a reference book is looked up by case) |
| D10 | Images in a book (owner-delegated 2026-12-28: recommended option, after sign-off) | m = max(T, R), A5; case and picture books built now, sold at a paying tier only once the owner picks their price, page range or picture count (plan Risk 4), held off sale until then by `p6-f05-11` (`catalog`'s per-type for-sale term, seeded off). **Owner, plainly:** at every listed image price (I14, ₹0.658-4.71) case and picture books lose money at both tiers: break-even ₹0.10-0.48 a picture; even with text free, a Basic picture book costs about ₹30 against ₹23 and a Premium case book about ₹191 against ₹122 | T as a cap (breaks owner-kept Q11, AC21); a per-type price now (reverses G6); fewer required pictures (reverses Q11) |
| D11 | A continuation page AC30 makes (owner-delegated 2026-12-28: recommended option) | Text only: no picture; AC12, AC15, AC21 do not apply | An AI picture on it (a free edit cannot make one, feature-07); refusing the save (against R28's warning) |
| D12 | G8's black text on a coloured ground (owner-delegated 2026-12-28: recommended option) | Text in ink is black; text reversed out of a ground (white, no ink) stays as the approved themes draw it, until the printer question (G7) says otherwise | Every small text black on any ground (redraws the approved covers and bars); the rule for print only (against G8's "on screen") |

## Assumptions

- **A1** — The cover, title, copyright and contents pages carry no page number, as KDP's guide says (C5.3).
- **A2** — The screen PDF and the print interior share one page size, as feature-08 AC15 makes them page for page.
- **A3** — The contents page takes as many pages as the list needs; each counts toward N (AC2).
- **A4** — Generated, fixed or AI-rewritten content too long for a fixed-size place is a template failure
  (feature-04 AC14), handled as any failing part (R49); nothing is cut or shrunk to fit. A user's own edit is
  only warned (AC30), as R28 makes every failure but the page count a warning.
- **A5** — T is a floor: a book holds m = max(T, R) images, R its required places (the cover, each course chapter
  opener, each case photo, each picture-book content page); its optional places (course sections, how-to steps) fill
  in book order up to m, and it is written with enough of them to hold T (feature-06 AC7). A case or picture book
  has no optional place, so it holds R, about one picture a page, in every tier: at Phase 4's image prices more than
  either tier's price (plan `feature-05-book-types.md` Risk 4, its sale decided before a paying tier opens; D10).
- **A6** — IngramSpark printing 8.5×8.5 in and A4 is `UNVERIFIED` here (`book-design` covers KDP's sizes, C6.1);
  Phase 4 checks it with feature-08 AC18. KDP prints A4 in premium colour, not standard (C6.1).
- **A7** — The front cover carries the fields feature-07 AC7 and AC9 let the user edit, and one image (Q11).

## Traceability

| AC | Source |
|---|---|
| AC1 | SPEC F5 steps; KICKOFF §6 Book contains; R3; owner 2026-12-22 (Q6–Q9); `book-design` C5.1, C5.3 |
| AC2, AC3 | N3; R18; owner 2026-12-22 (Q10); `book-design` C5.4 (not followed: Q10) |
| AC4 | SPEC F5 steps; C5 (KICKOFF §3 Editable); feature-07 AC9; owner 2026-12-22 (Q11); A7; owner-delegated 2026-12-30: the author's name is the order's (feature-02 D4) |
| AC5 | owner 2026-12-22 (Q8); R21; owner-delegated 2026-12-22: recommended option (D8); `book-design` C5.3 |
| AC6 | SPEC F5 steps; owner-delegated 2026-12-22: recommended option (D1, the source of 3 or 4 paragraphs; `book-design` C5.7's safe form says four); owner 2026-12-23 (character cap), 2026-12-24 (1 to 4 paragraphs once edited) |
| AC7 | SPEC F5 steps; KICKOFF §6; owner-delegated 2026-12-22: recommended option (D9); A1, A3 |
| AC8 | SPEC F5 steps, C6; R24, R36; owner 2026-12-22 (Q9, the source); `book-design` C5.5 (not followed) |
| AC9 | N5; C3; R3; owner 2026-12-22 (Q12); feature-04 AC14; owner G8 2026-12-29 (HANDOFF §Decisions); D12 |
| AC10 | owner 2026-12-22 (Q1); owner-delegated 2026-12-22: recommended option (D7); owner 2026-12-24 (the chapter intro); `book-design` C8.1, C8.3 (PARTIAL, as seen), C8.2 |
| AC11 | owner-delegated 2026-12-22: recommended option (D2) |
| AC12 | KICKOFF §3 Book types; owner 2026-12-22 (Q2); `book-design` C3.3, C9.1 (PARTIAL: case pages only), C9.4 |
| AC13 | KICKOFF §3 Book types; owner 2026-12-22 (Q5); owner-delegated 2026-12-22: recommended option (D6); feature-12 AC14 |
| AC14 | owner 2026-12-22 (Q3); owner-delegated 2026-12-22: recommended option (D7) |
| AC15 | owner 2026-12-22 (Q4); R25 (child level default) |
| AC16, AC17 | R46; owner 2026-12-22 (Q6) |
| AC18 | R2, R33, R46; SPEC F2 step 2 ("after each chapter"); owner 2026-12-22 (Q7) |
| AC19 | owner-delegated 2026-12-22: recommended option (D4, picture book); owner-delegated 2026-12-31: recommended option (D13, D14, D16, D18); feature-04 AC8 |
| AC20 | owner 2026-12-22 (Q7); R33; `book-design` C3.4; owner-delegated 2026-12-31 (D16: worksheet answers) |
| AC21, AC22 | R6; SPEC F6 success; owner 2026-12-22 (Q11); feature-06 AC7, AC8; A5; owner-delegated 2026-12-28 (D10) |
| AC23 | owner-delegated 2026-12-22: recommended option (D7); feature-06 O9 |
| AC24 | owner-delegated 2026-12-22: recommended option (D5, the source of 8.5×8.5 in; `book-design` C4.2 names colouring and art books); C4.1, C6.1; feature-08 AC18, AC19; A2, A6 |
| AC25, AC26 | R9; feature-08 AC15, AC19 (its D1, D3); owner-delegated 2026-12-22: recommended option (D1); `book-design` C6.7; feature-12 AC17 |
| AC27 | SPEC F5 success; N3, N5 |
| AC28 | SPEC F5 failure modes; R49, R32, R38, R39; feature-04 AC7, AC18–AC20; SIGN-OFF X9; A4 |
| AC29 | SPEC F5 and F7 failure modes; R18, R28 |
| AC30 | R28; SPEC F7 failure modes; feature-07 AC9, AC10, AC13; owner-delegated 2026-12-23: recommended option (D3, re-chosen that day); owner-delegated 2026-12-28 (D11); N5 |
| AC31 | SPEC F4 steps ("required sections per type"); R10; feature-04 AC9 |
