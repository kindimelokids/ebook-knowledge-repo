# Phase 3 design gate: the three directions and the book themes, side by side

> For the owner's pick (KICKOFF §7). Nothing here is a recommendation; the owner chooses.
> The owner picked direction 2, "Friendly workshop", on 2026-12-24 (HANDOFF §Decisions). The page is kept as the packet it was; card states in it were looked up on the board on 2026-12-30.
> Images are rendered with headless Chrome (app screens) and a CoreGraphics script (theme PDFs) from the committed files. No mockup or theme was changed.

## INDEX
1. [How to read this page](#how-to-read-this-page) - what the images are and are not
2. [The three ideas](#the-three-ideas) - two sentences each, with the files to open
3. [Same screens, side by side](#same-screens-side-by-side) - A07, A10, A11, A14, B12, one Urdu view, one phone view
4. [What each direction handles well and less well](#what-each-direction-handles-well-and-less-well) - facts checkable in the mockups, plus review history
5. [The book themes](#the-book-themes) - four themes, Hindi and Urdu samples, first pages and PDF links
6. [Known open items](#known-open-items) - cards still waiting, and what needs a native reader
7. [Author's note](#authors-note) - one labelled opinion

## How to read this page

- Every screen image shows the **Success** state of that screen (A07 Order form, A10 Order progress, A11 My Library, A14 Editor, B12 Admin prices). Each mockup stacks its states on one page; I rendered a single-state copy (other states hidden, kept in my working folder) and left the mockups untouched. The file links under each table open all states.
- "Success" on A14 is the screen after Save (a new version is made and the free check shown), as each direction drew it. The editing view is in the same file.
- Images are 960 px wide copies of 1440 px renders. Colours and sizes are the mockups' own tokens (`app/direction-<n>/tokens.md`); fonts are macOS system fonts, so the production font is Phase 4's.
- All names, prices and dates are sample data and differ between directions (see [Known open items](#known-open-items)).

## The three ideas

| | Direction 1, Calm studio | Direction 2, Friendly workshop | Direction 3, Pro dashboard |
|---|---|---|---|
| Idea | Editorial and book-first: generous white space on warm paper, a serif face for headings and the numbers that matter, one quiet green accent, covers and pages drawn large. Navigation is a single top bar with no sidebar, so every screen reads like a page in a reading room, not a control panel. | Warm and guided: a cream page, tangerine and teal, big rounded cards and simple drawn icons, with every task run as a short wizard under a progress rail of numbered dots. On a small screen the top links become a bottom navigation bar, and the admin view keeps the look with a teal strip of parts. | A workspace for people who make many books: a permanent left sidebar, dense tables with status chips, 13 px type and 28 px controls, a neutral grey palette with one signal blue and a dark variant. Orders, versions, files, payments and admin lists are rows you scan and open; the order form, price and progress screens are split panes with a live summary. |
| Source | [app/direction-1/INDEX.md](app/direction-1/INDEX.md) | [app/direction-2/INDEX.md](app/direction-2/INDEX.md) | [app/direction-3/INDEX.md](app/direction-3/INDEX.md) |
| Tokens | [tokens.md](app/direction-1/tokens.md) | [tokens.md](app/direction-2/tokens.md) | [tokens.md](app/direction-3/tokens.md) |
| Wordmark in the mockups | Folio | Book Workshop | Ebook maker |

All three draw the same 38 screens and tick the same 184 user actions in [screens-actions.md](screens-actions.md); each INDEX carries its own checklist, and each author's script reported 184 of 184. Each direction also has a written sample sheet that its money, admin and order screens are drawn from, with an agreement script the author reports: [direction 1](app/direction-1/sample.md) (176 lines), [direction 2](app/direction-2/sample-sheet.md) (176), [direction 3](app/direction-3/sample.md) (128). The scripts are not committed, so I could not re-run them.

## Same screens, side by side

### A07 Order form (Success)

| Direction 1 | Direction 2 | Direction 3 |
|---|---|---|
| ![A07 direction 1](compare/a07-d1.jpg) | ![A07 direction 2](compare/a07-d2.jpg) | ![A07 direction 3](compare/a07-d3.jpg) |

Direction 1 is one long page of nine numbered cards with a live book cover on the right; direction 2 splits the form into wizard pages (this is the last, "complete and checked: on to the price"); direction 3 is a form beside a "This order" summary pane. Files: [d1](app/direction-1/a07-order-form.html), [d2](app/direction-2/a07-order-form.html), [d3](app/direction-3/a07-order-form.html).

### A10 Order progress (Success)

| Direction 1 | Direction 2 | Direction 3 |
|---|---|---|
| ![A10 direction 1](compare/a10-d1.jpg) | ![A10 direction 2](compare/a10-d2.jpg) | ![A10 direction 3](compare/a10-d3.jpg) |

Files: [d1](app/direction-1/a10-order-progress.html), [d2](app/direction-2/a10-order-progress.html), [d3](app/direction-3/a10-order-progress.html).

### A11 My Library (Success)

| Direction 1 | Direction 2 | Direction 3 |
|---|---|---|
| ![A11 direction 1](compare/a11-d1.jpg) | ![A11 direction 2](compare/a11-d2.jpg) | ![A11 direction 3](compare/a11-d3.jpg) |

Direction 1 groups large covers under "My books", "Being made", "Refunded" and "Free previews", each with an "Open the book" link and the balance beside them. Direction 2 lists cards in one column, a refunded order with no file at the top. Direction 3 puts six books, a failed order and a free preview, with versions, in one table with status chips. Files: [d1](app/direction-1/a11-my-library.html), [d2](app/direction-2/a11-my-library.html), [d3](app/direction-3/a11-my-library.html).

### A14 Editor (Success: saved as a new version)

| Direction 1 | Direction 2 | Direction 3 |
|---|---|---|
| ![A14 direction 1](compare/a14-d1.jpg) | ![A14 direction 2](compare/a14-d2.jpg) | ![A14 direction 3](compare/a14-d3.jpg) |

Files: [d1](app/direction-1/a14-editor.html), [d2](app/direction-2/a14-editor.html), [d3](app/direction-3/a14-editor.html). The editing view itself is in the same files (direction 2: the "The editor" section; direction 3: the MCQ and back-cover views).

### B12 Admin: prices, packs and plan (Success)

| Direction 1 | Direction 2 | Direction 3 |
|---|---|---|
| ![B12 direction 1](compare/b12-d1.jpg) | ![B12 direction 2](compare/b12-d2.jpg) | ![B12 direction 3](compare/b12-d3.jpg) |

Direction 1 shows editable prices, packs and plan with one "Save the changes". Direction 2 shows the same fields with three saves, "Save prices", "Save packs" and "Save the plan", and has extra "Packs saved" and "New pack" states. Direction 3 shows the saved prices as a read-only table under a "Saved" banner. Files: [d1](app/direction-1/b12-admin-prices-packs-and-plan.html), [d2](app/direction-2/b12-admin-prices-packs-and-plan.html), [d3](app/direction-3/b12-admin-prices.html).

### Urdu: A07 Order form, app in Urdu (right to left, mirrored)

| Direction 1 | Direction 2 | Direction 3 |
|---|---|---|
| ![A07 Urdu direction 1](compare/a07-urdu-d1.jpg) | ![A07 Urdu direction 2](compare/a07-urdu-d2.jpg) | ![A07 Urdu direction 3](compare/a07-urdu-d3.jpg) |

Each direction mirrors the whole frame and draws the topic text in Urdu; numbers (and a file name such as hive.jpg in direction 1) stay left to right. The Urdu wording is the designers' own and has not had a native reader (see [Known open items](#known-open-items)). The owner chose core first on 2026-12-23: English and Hindi launch first, so Urdu is not in the core launch, and a native reader checks Urdu before Urdu ships (HANDOFF §Decisions, 2026-12-23).

### Direction 2 on a phone (the only direction that draws one)

![A11 direction 2, phone view](compare/a11-phone-d2.jpg)

File: [a11-my-library.html](app/direction-2/a11-my-library.html), the "Phone" section.

## What each direction handles well and less well

Each line can be checked in the file named. State counts come from each direction's INDEX (direction 1: sum of its state-coverage table; direction 2: its Status section; direction 3: sum of its Files table).

| Check | Direction 1, Calm studio | Direction 2, Friendly workshop | Direction 3, Pro dashboard |
|---|---|---|---|
| Phone layout | None drawn: "one desktop width only; a phone layout is not drawn in this card" (INDEX, choices). | A "Phone" section in all 38 files (`id="s-phone"`), with a bottom navigation bar. B12's pack fields clipped on a phone at round 2; the fix was on `p3-06...m1`, now done. | None drawn. A phone-only account (signed up with a phone number, so SMS takes the place of email) is a kind of account, not a phone-sized view; it is drawn on A05 (#s-phone), A18 (#s-sms) and B06 (#s-pack, a pack receipt). |
| Dense tables and admin lists | Airy: one row of part links under the top bar, wide inputs (B12 above), so long lists run to long pages. | Cards and padded rows; a teal strip of parts under the title. | Densest: 13 px type, 28 px controls, tables with status chips; A11 above shows six books, a failed order, three versions and a preview on one screen; admin keeps the sidebar. |
| Urdu (files with a right-to-left view) | A07, A09, A11, A12, B20 (5 files). | A05, A07, A09, A11, A12, A14, B01, B07, B20 (9 files). | A05, A06, A07, A08, A09, A11, A12, A14, B20 (9 files). In B20's Urdu view the sidebar, headings and buttons are in Urdu (f12 AC5; direction-3 INDEX, choices). |
| Hindi (sections with Hindi text, counted from the files; Hindi book titles and the language-picker names are not counted) | App in Hindi: A07 (#s7) and A03 Success (#s6). Hindi SMS: A10 (#s9), B06 (#s7), B09 (#s7). Typed in Hindi: A16 (#s4, #s7). Hindi translations: B20 (#s3). | App in Hindi: A03 (#s-lang), A07 (#s-hindi), B08 (#s-hindi, with the request typed in Hindi). Typed in Hindi: A16 (#s-typed). Hindi translations: B20 (#s-progress, #s-phone). | App in Hindi: A01 (#s-hindi), A07 (#s-hindi), A08 (#s-hindi). Typed in Hindi: A16 (#s-hindiinstr), B08 (#s-hindi). Hindi translations: B20 (#s-progress). |
| States drawn (228 = 38 screens by six) | 161 drawn | 161 drawn, 67 not applicable with the spec's reason | 160 drawn |
| Views beyond the six states | Hindi, Urdu, phone-only account, "after a failure", "after a preview", refund confirm, book list | Wizard pages, phone, Urdu, Hindi, phone-only (A10 SMS), attempt k of 4 | Dark variant on all 38 files (toggle top right; dark contrast chosen, not measured: UNVERIFIED), attempt, delayed at 30 minutes, MCQ and back-cover editors |
| Order form | One long page | Four wizard pages, then the price | One page with a live summary pane |
| Self-contained | Inline CSS, no script, image or network | Same | Same (the dark toggle is CSS only) |

### Review history (from the done cards in `board/done/`)

Each row is one card and its follow-ups. "R1" and "R2" are review rounds; a High that survived round 2 was split into its own card.

| Card | Rounds | Follow-up cards (all done unless marked; states from the board on 2026-12-30) | Where the findings were |
|---|---|---|---|
| p3-02 D1 Part A | R1 FAIL (1 High, 3 Medium, 2 Low); R2 FAIL (1 High, 1 Medium), High split | `.f1-a12-order-record` PASS (1 Medium, 2 Low); `.m1` PASS (1 Low) | A06 deletion text against f01; A12 missing the order record (F2.29a) |
| p3-05 D1 Part B | R1 FAIL (1 High, 5 Medium, 3 Low); R2 PASS (2 Medium) | `.m1` PASS (5 Medium, 5 Low); `.m2-sample-agreement` PASS (4 Medium, 3 Low); `.m3-sample-sheet` PASS (8 Medium, 5 Low); `.m4-sample-coverage` todo (not run: direction 2 was picked 2026-12-24, coordinator) | B17 had no way to pick a book; sample figures disagreeing across screens |
| p3-03 D2 Part A | R1 FAIL (5 High, 3 Medium, 3 Low); R2 PASS (1 Medium, 1 Low) | `.m1` PASS (2 Low) | Non-0-9 digits in Urdu views; order record and reopen-report paths; no refunded order in the library |
| p3-06 D2 Part B | R1 FAIL (2 High, 7 Medium, 2 Low); R2 FAIL (2 High, 2 Medium, 1 Low), both Highs split | `.f1-rewrite-window-failure` PASS (1 Medium, 2 Low); `.f2-save-packs` R1 FAIL (1 High, 2 Medium), R2 PASS (2 Medium, 1 Low); `.m1` R1 FAIL (1 High, 4 Low), R2 PASS (1 Medium); `.m2-round-1-lows` PASS (4 Medium, 2 Low); `.m3-sample-ripple` PASS (5 Medium, 2 Low); `.m4-allowance-split` PASS (3 Medium, 1 Low); `.m5-gathered` in progress | Refund and rewrite-credit rules on B09 and B15; B12 had no save for packs (now has) |
| p3-04 D3 Part A | R1 FAIL (3 High, 3 Medium, 3 Low); R2 FAIL (1 High, 2 Medium, 5 Low), High split | `.f1-reopen-check-report` PASS (1 Low); `.m1` PASS (1 Medium) | Upload controls and editor parts missing; reopening a check report |
| p3-07 D3 Part B | R1 FAIL (1 High, 7 Medium, 3 Low); R2 PASS (1 Medium, 1 Low) | `.m1` PASS (6 Medium, 4 Low); `.m2-sample-agreement` PASS (6 Medium, 4 Low); `.m3-sample-depth` todo (not run: direction 2 was picked 2026-12-24, coordinator) | B20: only 9 of 27 wordings were editable (Medical's nine; 18 had no path); sample figures disagreeing |

Plain reading, from the table: by round-1 count on the original cards, direction 2 had the most findings on Part A (11, against 6 and 9) and direction 1 the fewest on Part B (9, against 11 and 11). Directions 1 and 3 each had a High survive round 2 on Part A; direction 2 had two on Part B. Every one of those splits is now closed and passed. The sample-figure cards of all three directions passed with Medium and Low findings about figures still disagreeing, and each led to a further card. The chains stand at `p3-05...m4` (direction 1, from `.m3`'s 13 findings), `p3-06...m5-gathered` (direction 2, from `.m4`) and `p3-07...m3` (direction 3, from `.m2`'s 10); on 2026-12-30 direction 2's was in progress and the other two were back in `todo/`, not run because direction 2 was picked. Counts measure what a reviewer found, not final quality.

## The book themes

Four fixed themes, one per book type (feature-05), plus the Hindi and Urdu samples. Each image is the cover (page 1) and one content page (page 5, page 6 for the case book) of the **screen** PDF, rasterised at 100 dpi. Print interior and wrap-cover PDFs are linked in the last column. Samples use placeholder art and the designers' own text.

| Theme | Page 1 | Content page | PDFs (pages) |
|---|---|---|---|
| Course / workbook, A4, 26 pages: "Organise Your Home in Small Steps" | ![cover](compare/theme-course-p1.jpg) | ![page 5](compare/theme-course-p5.jpg) | [screen (26)](book-themes/course-workbook/sample-screen.pdf), [print interior (26)](book-themes/course-workbook/sample-interior.pdf), [wrap cover (1)](book-themes/course-workbook/sample-wrap-cover.pdf), [with guides (1)](book-themes/course-workbook/sample-wrap-cover-guides.pdf) |
| Reference / case book, A4, 24 pages: "Everyday Medicine" | ![cover](compare/theme-reference-p1.jpg) | ![page 6](compare/theme-reference-p6.jpg) | [A4 screen (24)](book-themes/reference-case-book/sample-a4.pdf), [print interior (24)](book-themes/reference-case-book/print-interior.pdf), [wrap cover (1)](book-themes/reference-case-book/wrap-cover.pdf) |
| How-to / guide, 6 x 9 in, 25 pages: "Fix a Flat" | ![cover](compare/theme-howto-p1.jpg) | ![page 5](compare/theme-howto-p5.jpg) | [screen (25)](book-themes/how-to-guide/sample-screen.pdf), [print interior (25)](book-themes/how-to-guide/sample-print-interior.pdf), [wrap cover (1)](book-themes/how-to-guide/sample-wrap-cover.pdf) |
| Children's picture book, square, 25 pages: "Pip and the Big Red Kite" | ![cover](compare/theme-picture-p1.jpg) | ![page 5](compare/theme-picture-p5.jpg) | [screen (25)](book-themes/picture-book/sample-screen.pdf), [print interior (25)](book-themes/picture-book/sample-print-interior.pdf), [wrap cover (1)](book-themes/picture-book/sample-wrap-cover.pdf), [with guides (1)](book-themes/picture-book/sample-wrap-cover-guides.pdf) |
| Hindi course / workbook, A4, 9-page excerpt | ![cover](compare/theme-hindi-p1.jpg) | ![page 5](compare/theme-hindi-p5.jpg) | [screen (9)](book-themes/indian-languages/hindi-course-workbook/sample-screen.pdf) (screen only) |
| Urdu picture book, right to left, 9-page excerpt | ![cover](compare/theme-urdu-p1.jpg) | ![page 5](compare/theme-urdu-p5.jpg) | [screen (9)](book-themes/indian-languages/urdu-picture-book/sample-screen.pdf), [print interior (9)](book-themes/indian-languages/urdu-picture-book/sample-print-interior.pdf), [wrap cover (1)](book-themes/indian-languages/urdu-picture-book/sample-wrap-cover.pdf), [with guides (1)](book-themes/indian-languages/urdu-picture-book/sample-wrap-cover-guides.pdf) |

Each theme's own index: [course](book-themes/course-workbook/INDEX.md), [reference](book-themes/reference-case-book/INDEX.md), [how-to](book-themes/how-to-guide/INDEX.md), [picture book](book-themes/picture-book/INDEX.md), [Hindi and Urdu](book-themes/indian-languages/INDEX.md).

Theme review history (cards p3-08 to p3-12, `board/done/`):

| Theme card | Round 1 | Round 2 |
|---|---|---|
| p3-08 course / workbook | PASS: 0 High, 1 Medium, 2 Low | not needed |
| p3-09 reference / case book | FAIL: 2 High, 1 Low | PASS: 0 High, 1 Medium |
| p3-10 how-to / guide | FAIL: 1 High, 3 Medium, 4 Low | PASS: 0 High |
| p3-11 picture book | FAIL: 3 High, 4 Medium, 1 Low | FAIL: 1 High, 1 Medium; High split to `.f1-page-number-clear-of-text` (done) |
| p3-12 Hindi and Urdu | FAIL: 2 High, 3 Medium, 1 Low | PASS: 0 High, 1 Medium, 3 Low |

For the theme approval: each theme is fixed to its book type, not chosen by the user. What the images let the owner judge is look and feel (type, colour, cover layout, how a content page reads). Page counts, clearances and every-page consistency checks are in each theme's INDEX.

## Known open items

**Follow-up cards waiting or in flight** (looked up on the board in `todo/`, `in-progress/`, `review/` and `done/` on 2026-12-30; all are Medium or Low; the finding counts are counted from each card):

| Direction | Card | State | What it closes |
|---|---|---|---|
| 1 | `p3-05-direction-1-money-admin-screens.m4-sample-coverage` | todo: not run, direction 2 was picked 2026-12-24 (coordinator) | 13 findings of `.m3-sample-sheet` (8 Medium, 5 Low): the sheet and script do not reach A05, A06, A08, A11's note, A18, B15's chooser, B17's attempts or B08/B09's fix history; the script is to be committed |
| 2 | `p3-06-direction-2-money-admin-screens.m5-gathered` | in progress | 4 findings of `.m4-allowance-split`'s round 1 (3 Medium, 1 Low): A10/A16 frames dated to a moment the sheet has, phone-only frames replayed as their own account, A11's language views listing the same items, B04's paused frames dated |
| 3 | `p3-07-direction-3-money-admin-screens.m3-sample-depth` | todo: not run, direction 2 was picked 2026-12-24 (coordinator) | 10 findings of `.m2-sample-agreement` (6 Medium, 4 Low): the sheet and script also cover each book's topic, versions, fix attempts, the overdue list and the full ledger (B16) |
| This packet | `p3-13-design-gate-packet.m2-round-2-mediums` | review | 6 findings (3 Medium, 3 Low): round 2's native-reader item and Urdu caption, the section id on direction 3's Hindi A16, and the sequencing, split and state findings of `.f2` |
| Factory | `p0f-53-index-counts-leftovers` | todo | 5 findings of `p0f-52` (1 Medium, 4 Low): a link with a title, the text-file extensions, two weak checks, the earlier-cell rule, the comment |

**Closed since the first version of this page** (all done, round 1 PASS): `p3-13-design-gate-packet.f1-d1-hindi-typed`, `.f2-d1-followup-state` and `.m1-round-1-mediums`; `p3-12-indian-language-samples.m4-index-method`; and `p3-06...m2-round-1-lows`, `.m3-sample-ripple` and `.m4-allowance-split` (direction 2's chain, counts in the review history above). Cards p3-08 to p3-12 have no open follow-up (their Medium and Low cards are in `done/`).

**Sequencing (the owner's decision, 2026-12-23, HANDOFF §Decisions, speed-ups (b)).** Medium and Low findings gather on one follow-up card per module and run near the end of a phase; in Phase 3 only the picked direction's run. The owner picked direction 2 on 2026-12-24, so the open sample-figure cards are `p3-06...m5-gathered` (direction 2, the pick), `p3-05...m4-sample-coverage` (direction 1) and `p3-07...m3-sample-depth` (direction 3); the cards of directions 1 and 3 stay filed and are not run: both went back to `todo/` on 2026-12-30 as "not run: direction 2 was picked 2026-12-24 (coordinator)". Each pass on sample figures so far has produced a further card.

**Other open items**

1. **Hindi and Urdu wording needs a native reader.** The Hindi and Urdu text in the themes (indian-languages INDEX line 16), the Hindi and Urdu app screens, and the other-language wording on B20 are the designers' own. B20 shows Hindi and Urdu in every direction; besides those, direction 1 has Tamil, direction 2 has Marathi, Bengali, Tamil and Telugu, and direction 3 has those four and Malayalam and Kannada. The owner decided (HANDOFF §Decisions, 2026-12-23) that a native reader checks Hindi before the core launch and Urdu before Urdu ships; the other six languages (Marathi, Bengali, Tamil, Telugu, Malayalam, Kannada) are not covered by that decision. Core first (same date) puts English and Hindi in the first launch, so the Hindi check comes first and the Urdu one later.
2. **Extractable text is a known limit.** The Hindi and Urdu screen PDFs draw correctly (every page looked at), but the text macOS PDFKit extracts from them is wrong, and no extractor that honours `/ActualText` was available to test. Copying text or a screen reader may get wrong text (indian-languages INDEX, "Known limit: extractable text").
3. **The Urdu back cover is not mirrored.** The barcode area stays at the lower right and the author goes to the lower left (`book-themes/indian-languages/style-spec.md` line 106). Whether a printer wants the barcode elsewhere on a right-bound book is UNVERIFIED.
4. **A failed order shows its record on A10 (the authors' ruling).** f02 AC29 puts the order record wherever the user sees a book; f03 AC17 says what a failed order shows. Read together, A10's Fatal state shows the record beside what was returned. The spec does not say this in one place, so the owner may want to confirm it.
5. **Sample prices differ between directions and are illustrations only.** The Standard tier (24 to 100 pages) is 499 rupees in direction 1, 149 in direction 2 (B12 above) and 899 in direction 3; the monthly plan is 799 rupees or $10 with 40 credits (1), 399 or $4.99 with 40 (2), 899 or $12 with 120 for new subscribers (3, where existing subscribers keep 100 credits for 799). The admin sets the real values later (f11).
6. **Product name and fonts.** Folio, Book Workshop and Ebook maker are placeholders. Production fonts are Phase 4's where licensing matters; the mockups and themes use macOS system fonts.
7. **Not drawn.** Directions 1 and 3 draw no phone layout; if phone use matters, it is a build item for the chosen direction. Direction 3's dark contrast is unmeasured (UNVERIFIED).

## Author's note

The author's reading, not the owner's choice. The mockups differ most on two lines: how much each admin and library screen shows (direction 3 the most, direction 1 the least) and phone support (only direction 2 draws it). If the first users are on phones, direction 2 is the only one with finished phone views; if the owner mostly works in the admin, direction 3's tables show the most per screen. The theme approval does not depend on the pick.
