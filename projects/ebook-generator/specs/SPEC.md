# SPEC — AI ebook generator

> The single source of truth for what v1 is. Behaviour only; no implementation.
> Status: signed off by the owner 2026-12-23, Phase 2 gate passed (`p2-01-spec`, `p2-14` to `p2-19`, `p2-15`, `p2-20`; [SIGN-OFF.md](SIGN-OFF.md))
> Last updated: 2026-12-30 by `p2-q3-curriculum-and-region` (curriculum and region, R51 to R55; owner-delegated, for the owner's bulk review)

## INDEX
1. [Scope](#scope) — what v1 is and is not; read first
2. [Users and roles](#users-and-roles)
3. [Core flows](#core-flows) — the behaviours, in priority order
4. [Feature index](#feature-index) — pointers to feature files
5. [Non-functional requirements](#non-functional-requirements)
6. [Constraints and decisions](#constraints-and-decisions)
7. [Left to Phase 4](#left-to-phase-4) — decided later, on purpose, with what they rest on
8. [Glossary](#glossary) — in `GLOSSARY.md`
9. [Traceability](#traceability) — requirement → source, in `TRACEABILITY.md`; the feature files' owner answers

## Scope

**In v1:**
- A public web app with accounts, where anyone orders a book from a short form, pays, watches it being made,
  edits it, and downloads it any time; and an admin view for the owner, who also makes books to sell (R1, R2).
- Four book types, each with its own fixed section template: course / workbook, reference / case book,
  how-to / guide, children's picture book (R3).
- Books in nine languages: English, Hindi, Marathi, Bengali, Tamil, Telugu, Urdu, Malayalam and Kannada. The
  app's own screens and emails are offered in the same nine (R4, R5).
- Three tiers that differ by writing model, by the number and quality of images, and by maximum length (R6).
- Three ways to pay: a fixed price per book shown before ordering, credit packs, and a monthly plan, in rupees
  in India and US dollars elsewhere (R7, R8).
- Four files per version: a PDF for screens, a print-ready interior PDF and its wrap cover (back, spine, front),
  which meet KDP's and IngramSpark's file rules for colour printing, and an EPUB (R9).
- A content validator, free text edits, a paid "rewrite with AI", a 7-day fix, and account deletion (R10–R14).
- A course / workbook book may name a curriculum, CBSE classes 9 to 12 by subject and unit, from syllabus lists the
  admin keeps with their official source and year; the book covers every required topic and nothing outside them.
  Every book follows its region, the account's billing country (India until one is set) (R51 to R55).

**Explicitly not in v1** — reviewers may not flag these as gaps:
- Prices, pack sizes, plan allowances and free credits as numbers: set by the owner in the admin view, from the
  costs measured in Phase 4 (KICKOFF §3 Pricing).
- Changing a book's cover layout or page layout, or designing one's own template (KICKOFF §3 Editable).
- Novels, poetry, cookbooks, puzzle books and any book type beyond the four above.
- Printing or shipping paper books, and publishing to stores for the user: v1 delivers files only.
- Book languages beyond the nine; scripts that read right to left other than Urdu.
- Curricula other than CBSE classes 9 to 12; syllabus lists made by an AI; a region chosen on the order (R51, R53, R54).
- Choosing the payment provider and the AI models: Phase 4 ([Left to Phase 4](#left-to-phase-4)).

## Users and roles

| Role | Can do | Cannot do |
|---|---|---|
| Visitor | See the public pages, prices and refused-topics list; sign up | Generate anything |
| User | Everything in [Core flows](#core-flows) F1–F10 on their own books and account, deleting a whole book of their own included (F8) | See or change another user's books; change a book's layout; remove a disclaimer page |
| Admin (the owner) | Everything a user can; plus F11: prices, credits, every user and book, costs, fixes and refunds, disclaimer wording | Read a user's password; take money back from a user outside F10 |

## Core flows

Priority-ordered. Each flow gives the behaviour in outline and names its feature file, whose acceptance criteria hold
the detail. Which owner answer adds to which flow, NFR or constraint is in the "Changes in SPEC.md" column of
[ANSWERS-F01-F06.md](ANSWERS-F01-F06.md) and [ANSWERS-F07-F12.md](ANSWERS-F07-F12.md); the conflicts between answers were settled
by the owner on 2026-12-23 ([SIGN-OFF.md](SIGN-OFF.md)). Where a flow's words and an owner answer differ, the answer holds.
Everywhere below, a phone-only account gets by SMS what other accounts get by email (feature-01 Q12).

### F1 — Sign up, sign in, delete the account → `features/feature-01-accounts.md`
- **Trigger:** a visitor chooses to sign up or sign in.
- **Steps:** 1. Signs in with a Google account, email and password, phone number and one-time code, or an email
  link. 2. Picks the app's language from the nine. 3. A new account receives the free sign-up credits the admin
  has set (R15).
- **Success:** the user is signed in, sees their library and credit balance in their language.
- **Failure modes:** a wrong password or expired code is refused with a way to try again or reset; a user who
  asks to delete their account is shown their unspent credits and confirms they give them up. An active plan and
  every mandate registered for it, a pending payment's included, are cancelled at once; an announced renewal debit
  is not taken, and one taken anyway, or a plan payment confirmed after the deletion, is refunded in full, as the
  deletion screen and the final message say in advance, since no address is kept after it. An order or fix still running ends by its own rules (F3, F10), delivered,
  fixed or refunded; no delivered book is refunded because of a deletion. Then the account, books, files and
  credits are deleted, and only the payment records the law requires are kept (R14, R48).

### F2 — Order a book → `features/feature-02-order.md`
- **Trigger:** a signed-in user starts a new book.
- **Steps:** 1. Fills in topic, book type, language, tier, pages (24 to 300, within the tier's maximum) and an
  image style from the presets.
  2. Optionally: reader level (R25), MCQs with answers, QnA (open questions with model answers, R33), a "how much
  did you learn" checklist (R46), tips and worksheets, in fixed numbers after each chapter (once at the end of a
  picture book): 3 tips, 1 worksheet, 5 MCQs, 3 QnA questions and 4 checklist statements (feature-05 D4), uploaded images, each attached to a chapter or the cover with the user's tick that they may use it, and a "this book is medical, legal
  or financial" tick; for a course / workbook book, a curriculum and its units (R51, feature-02 AC30). If the box is not ticked and the topic check judges the topic medical, legal or financial, the user must tick it or confirm that the book is
  not, before paying; the choice is recorded with the order (R24). 3. Sees the price before
  ordering: in credits, and as a fixed price per book (R7). 4. May first get the table of contents and chapter 1
  free, up to 3 free previews a month per account; the paid book keeps them as previewed, unless a previewed part
  fails the validator itself: it is then regenerated and the user told (R15, R45). 5. Pays or spends credits.
- **Success:** the order is accepted and generation starts.
- **Failure modes:** a topic on the refused list is refused with the reason, before any charge (R16); too few
  credits offers a pack, the plan, or the per-book price; a page count outside the tier's range is refused; with a
  curriculum, a page count below the pages its syllabus needs, shown on the form, is refused (R55).

### F3 — Generate the book, with progress → `features/feature-03-generation.md`
- **Trigger:** an accepted (paid) order.
- **Steps:** 1. A progress page shows each stage; a curriculum book's contents name the syllabus topics each section
  teaches, and every book is written to its region's values (R52, R54). 2. The user may leave; they get an email (an SMS for a phone-only account) and an in-app notice
  when the book is ready (R17). 3. The validator checks it (F4). 4. All four files are made (F8).
- **Success:** a book with its files in the library, with a page count of N to N+2 for N pages ordered (R18),
  within 30 minutes of the order (N2).
- **Failure modes:** an attempt that cannot finish or does not pass the validator is made again, up to 3 more
  times (R32). A book not delivered at the 30-minute mark is reported to the user as delayed, by email and in the
  app, to arrive or be refunded within 24 hours. When every attempt has failed, or 24 hours have passed, the
  credits spent return at once and a per-book payment's refund is issued at once, with no action from the user;
  the user is told how long their bank may take to show it, as the payment provider publishes it (R12, R32, R40).
  An attempt still running when the order ends is stopped, and none starts after it.

### F4 — Validate the content → `features/feature-04-validator.md`
- **Trigger:** a generated book, and every version made by "rewrite with AI". A user's own edit gets only the
  free checks (F7).
- **Steps:** the free checks (counts, required sections per type, MCQ and QnA answers, readability by sentence
  and word length for the reader level and language, the disclaimer page when there is one, page count), then
  the AI judge (accuracy, simplicity at the reader level (N6), repetition, fit to the topic, and whether the
  content is medical, legal or financial); for a curriculum book, coverage of every required syllabus topic and
  nothing outside them, before and after writing; for every book, no value from another region (R52, R54). A failing part is regenerated up to 2 times within the attempt; if it still fails, the attempt fails and
  counts as one of the 3 retries (R49).
- **Success:** a pass recorded with the book; the user sees that it passed.
- **Failure modes:** still failing after regeneration → the failure path of what made the version (F3 for an order, F7 for a rewrite, F10 for a fix). The AI judge finds medical, legal or
  financial content in an unticked book → the disclaimer page is added before delivery, within the page count,
  and the user is told why; unless the user confirmed at order time that the book is not, in which case it is
  delivered as it is and the finding is recorded and shown to the admin (R36).

### F5 — Lay out the book by its type → `features/feature-05-book-types.md`
- **Trigger:** every version of a book: generated, rewritten with AI, or edited by the user.
- **Steps:** the content is laid out in its type's fixed section template and layout; the AI supplies content
  only (R3, C3). A book has a front cover, a title page, a copyright page, the disclaimer page when there is one
  (it counts toward the N to N+2 pages, N3), a contents page, the chapters in its type's order with the extras
  ordered (F2), one answer key when the book has MCQs or QnA (feature-05 AC1, AC20), images where the template puts them, and a back cover with the title, a short
  description and the author. Each type has one page size and one theme. The print-ready files add a wrap cover,
  with spine text from 80 interior pages. The four templates are defined in the feature file.
- **Success:** every page matches its type's template (N5), and the page count is N to N+2 (N3).
- **Failure modes:** a generated or AI-rewritten version outside N to N+2 pages has parts regenerated (F4), then
  the failure path of what made the version (F3 for an order, F7 for a rewrite, F10 for a fix); a user's edit outside it cannot be saved (F7).

### F6 — Make and place the images → `features/feature-06-images.md`
- **Trigger:** a book being generated or fixed, or a user uploading, swapping or moving an image; a rewrite with AI
  leaves a chapter's images as they were.
- **Steps:** every AI image in a book follows the book's one style guide: one model, one style prompt, one
  reference image (C4). Uploads are restyled to that style unless the user marks one "keep original", which then
  gets only the theme's frame and caption style (R19). The tier sets how many images and at what quality (R6).
- **Success:** every image is in the place the template gives it, in the book's style or marked "keep original".
- **Failure modes:** an image that cannot be made is made again (F4), then the failure path of what made the version (F3 for an order, F7 for a rewrite, F10 for a fix);
  a restyled upload that still fails goes in as "keep original", and the user is told. An upload the app
  cannot read, or one showing refused content (R16), is refused with the reason, before any charge.

### F7 — Edit a book → `features/feature-07-editor.md`
- **Trigger:** the user opens a version of their book to edit it.
- **Steps:** the user edits title, subtitle, author, chapter text, tips, worksheet and QnA text, and swaps images.
  A text edit makes a new version at no AI cost; "rewrite with AI" is a separate paid action on one chapter,
  or its tips, worksheet or QnA, with the user's instructions (C5, R47), validated as in F4, where only the part
  rewritten is judged. After a user's own edit only the free checks run (R28); the app never replaces the user's text. An
  optional paid "check with AI" runs the AI judge on a version and reports what it finds; it changes nothing
  (R29).
- **Success:** a new version, with its four files, in the library (F8).
- **Failure modes:** an edit that takes the book outside N to N+2 pages, or holds characters the book's language
  cannot show, cannot be saved; the editor shows the page count while the user edits and names such characters
  (R18, R28; feature-12 #2). Any other failed check is listed as a warning, and the user may
  fix it or save anyway (R28). A "rewrite with AI" or "check with AI" is done within 5 minutes; after 5 the
  user sees that it is taking longer. One that fails (cannot finish, or a rewrite that does not pass the validator; a check that reports problems
  has not failed)
  gets up to 3 more attempts; when they are used up, and at the latest at 30 minutes, its credits return at once
  and the version stays as it was; the book's own payment is never touched (R38, R42). Too few credits offers a pack or the plan.

### F8 — Library and downloads → `features/feature-08-library.md`
- **Trigger:** the user opens "My Library", downloads a file or deletes a book.
- **Steps:** every version of a book stays in "My Library" until the user deletes the whole book (never a single
  version), after confirming it cannot be undone; each version is downloadable any time as a screen PDF, a
  print-ready interior PDF, its wrap cover and an EPUB (R9). The EPUB reflows for text books and keeps fixed pages for children's picture
  books (R20). The user owns the books and may sell, print and publish them anywhere (R21).
- **Success:** the file of the chosen version and format downloads.
- **Failure modes:** a file that cannot be served is made again from the version's stored content (C2), and the
  user is told when it is ready. After account deletion nothing remains to download (R14).

### F9 — Pay → `features/feature-09-payments.md`
- **Trigger:** a user pays per book, buys a pack or subscribes to the plan; or a plan renews.
- **Steps:** per-book price, credit packs, monthly plan (R7). Pack credits never expire; a plan's allowance
  resets each month and does not roll over (R22); allowance credits returned after a failure never expire, like
  pack credits (R44). India pays in rupees, elsewhere in US dollars (R8). A plan's
  renewal follows the rules for recurring payments (C7).
- **Success:** the payment is confirmed: the order is accepted, or the credits or allowance are added, with a
  receipt.
- **Failure modes:** a payment that fails or is cancelled charges nothing and accepts no order; the user may try
  again. A renewal that fails pauses the plan: no new allowance until a payment succeeds; the user is told and may
  pay or change the payment method; pack credits and books are untouched (R37).

### F10 — Fix or refund → `features/feature-10-fixes-refunds.md`
- **Trigger:** within 7 days of delivery, or for a part rewritten with AI within 7 days of that rewrite (R41),
  the user asks for a fix of a version, saying what is wrong.
- **Steps:** within the book's 7 days the whole book may be fixed; after them, only a chapter rewritten with AI in
  the last 7 days. It is regenerated or corrected free and validated (F4), as a new version (R12, R41).
- **Success:** the fixed version is in the library within 30 minutes of the request (R35), and the user is told.
- **Failure modes:** a request after 7 days is refused with the reason (the admin may still trigger a fix, F11).
  A failing fix gets up to 3 more attempts; one not done at 30 minutes is reported to the user as delayed; within
  24 hours it ends fixed, or the book cannot be fixed and gets back what was paid for it: the credits spent, or
  the per-book payment, issued as in F3 (R12, R39, R40). A failed fix made through a rewrite's window, after the book's
  7 days, returns the credits of every rewrite the fix covered whose own window is still open, not the book's price
  (R41, R50). A failed order is refunded by F3, not here.

### F11 — Admin → `features/feature-11-admin.md`
- **Trigger:** the owner signs in and opens the admin view.
- **Steps:** the admin sets and changes prices (each above zero, in rupees and in dollars), packs, the plan, preset
  image styles, a user's billing country, free sign-up credits, syllabus lists and region sheets (R53) at any time; sees every
  user, book, payment and the cost of making each book; sees orders and fixes not yet ended after 30 minutes, and sensitive content
  found in confirmed-not books (R36); grants or returns credits and triggers fixes and refunds; and edits the
  disclaimer wording per topic (R13, R23).
- **Success:** a change applies to orders placed after it, and plan subscribers keep their terms until they
  cancel; a user is charged the price they saw before ordering (R7).
- **Failure modes:** anyone but the admin is refused the admin view.

### F12 — Languages → `features/feature-12-languages.md`
- **Trigger:** the user picks the app's language (F1) or a book's language (F2).
- **Steps:** every screen, email and book page renders in the language chosen, one of the nine, Urdu right to
  left (R4, R5).
- **Success:** no missing or broken characters, and every page passes N5.
- **Failure modes:** a book page that cannot show its characters fails the validator (F4), then the failure path of what made the version (F3 for an order, F7 for a rewrite, F10 for a fix).

## Feature index

| # | Feature file | Flow | Priority | Status |
|---|---|---|---|---|
| 01 | [features/feature-01-accounts.md](features/feature-01-accounts.md) | F1 | must | written, reviewed |
| 02 | [features/feature-02-order.md](features/feature-02-order.md), with [its curriculum part](features/feature-02-order-curriculum.md) | F2 | must | written, reviewed; curriculum part in review (`p2-q3`) |
| 03 | [features/feature-03-generation.md](features/feature-03-generation.md) | F3 | must | written, reviewed |
| 04 | [features/feature-04-validator.md](features/feature-04-validator.md), with [§H](features/feature-04-validator-book-wide.md) and [§I](features/feature-04-validator-curriculum.md) | F4 | must | written, reviewed; §I in review (`p2-q3`) |
| 05 | [features/feature-05-book-types.md](features/feature-05-book-types.md) | F5 | must | written, reviewed |
| 06 | [features/feature-06-images.md](features/feature-06-images.md) | F6 | must | written, reviewed |
| 07 | [features/feature-07-editor.md](features/feature-07-editor.md) | F7 | must | written, reviewed |
| 08 | [features/feature-08-library.md](features/feature-08-library.md) | F8 | must | written, reviewed |
| 09 | [features/feature-09-payments.md](features/feature-09-payments.md) | F9 | must | written, reviewed |
| 10 | [features/feature-10-fixes-refunds.md](features/feature-10-fixes-refunds.md) | F10 | must | written, reviewed |
| 11 | [features/feature-11-admin.md](features/feature-11-admin.md) | F11 | must | written, reviewed |
| 12 | [features/feature-12-languages.md](features/feature-12-languages.md) | F12 | must | written, reviewed |

## Non-functional requirements

| # | NFR | Measurable target | How it will be verified |
|---|---|---|---|
| N1 | Cost of making a Basic book | ≤ ₹10 to make a 50-page Basic book (AI text, images and rendering), which sells at about ₹20 (R34) | Phase 4 cost model: 3 measured books per tier, adding up the usage of every reply (`research/INDEX.md` P4-c) |
| N2 | Time to a finished book | ≤ 30 minutes from the accepted (paid) order to files, for every book up to 300 pages that passes on its first attempt; the free contents page and chapter 1 within 5 minutes; a fix that passes on its first attempt within 30 minutes of the request (R35); a rewrite or check with AI that passes on its first attempt within 5 minutes (R42) | Phase 7: 10 sample books across types, tiers and lengths, 3 free previews, 3 fixes and 3 rewrites, timed end to end |
| N3 | Page count | Pages from N to N+2 for N ordered, in 100% of versions, in the screen PDF, the print-ready interior PDF (a title page in the front cover's place, a blank page in the back cover's) and a fixed-layout EPUB. A reflowing EPUB has no fixed pages: it carries the same content as the PDF | The validator counts the pages of those files and compares the reflowing EPUB's content with the PDF's |
| N4 | Nothing left hanging | 100% of accepted orders and fixes end delivered, or refunded (credits returned, or the per-book refund issued), within 24 hours; 100% of rewrites and checks with AI end, or return their credits, within 30 minutes; one not done at 30 minutes (5 for a rewrite or a check with AI) is reported to the user; no step after acceptance waits for the user (R32, R39, R40, R42). A fix that ends unfixed with nothing returned has ended when it is a fix of a book already refunded, or an admin-triggered fix after every fix window of the book has ended (feature-10 AC30, SIGN-OFF.md X1) | Phase 7: the sample books plus forced failures of an order, a fix, a rewrite and a check with AI; the admin view lists any order or fix not yet ended after 30 minutes |
| N5 | Consistency | 0 pages of the PDFs and fixed-layout EPUBs whose fonts, colours or spacing differ from the type's template. In a reflowing EPUB: 0 text styles whose fonts differ from the template, body text at the reading app's default size and line height, and no font colour or background imposed on body text (`book-design` C7.2). Not counted: a page the user saved past a template warning (R28), and in a rewrite or fix a page it did not touch | The validator compares each page, or each style, with the template's values and with C7.2 |
| N6 | Readability | Each chapter scores 4 or more out of 5 for simplicity at the reader level chosen (or the type's default), in all nine languages | The AI judge (F4) on every generated version, and on the part a rewrite with AI or a fix may change; on a user's own edit, only through the paid "check with AI" (R29) |
| N7 | Disclaimer | 100% of ticked books carry the disclaimer page with the admin's wording; 100% of orders whose topic the topic check judges sensitive carry the tick or the user's recorded confirmation before payment; 100% of unticked books the AI judge finds sensitive carry the page, unless the user confirmed they are not (R36) | The validator, on every version; Phase 7 sample orders include an unticked medical topic and an unflagged topic with a medical chapter |
| N8 | Visually appealing ("visual & practical") | 5 people score 10 sample books, covering every type and tier, for looks from 1 to 5: an average of 4 or more, and no book under 3 | Before launch (Phase 7); the owner may be one of the five |

## Constraints and decisions

| # | Constraint | Source |
|---|---|---|
| C1 | Next.js full-stack app on Vercel; two repos | KICKOFF §3 Stack, Repos |
| C2 | A book is structured content (the source of truth) plus its rendered files, stored per user and versioned | KICKOFF §3 Book storage |
| C3 | The AI produces content only; fixed templates do all layout | KICKOFF §3 Layout principle |
| C4 | One style guide per book for every image; uploads follow it, except one the user marks "keep original" (R19), which narrows KICKOFF and is recorded in HANDOFF's decisions. A book's image model is fixed when the order is accepted; only when its provider retires it does the next swap or fix remake every image with the tier's current model | KICKOFF §3 Images; owner 2026-12-22 |
| C5 | Editable parts as in F7, the back-cover description included; cover and page layout fixed; text edits re-render free; AI rewrite is paid | KICKOFF §3 Editable by users |
| C6 | Medical, legal and financial topics allowed, with a disclaimer page the validator checks. The page is added by the user's tick; an unticked order whose topic the order-time check judges sensitive cannot be paid for until the user ticks or confirms (R24); the AI judge also adds the page to an unticked book it finds sensitive, unless the user confirmed it is not (R36); this narrows KICKOFF's "mandatory" and is recorded in HANDOFF's decisions | KICKOFF §3 Sensitive topics; owner 2026-12-22 |
| C7 | A monthly plan is a recurring payment under RBI's e-mandate rules: registration with extra authentication, and a notice from the issuer 24 hours before each debit with a way to opt out; the app itself also tells every plan user 24 hours before each debit, with how to cancel. A renewal that fails pauses the plan (R37) | `payments-india` C4.1, C4.2 (safe form); owner 2026-12-22 |
| C8 | Prices set from measured costs; a Basic book sells at about ₹20 and costs at most ₹10 to make (N1, R34) | KICKOFF §3 Pricing; owner 2026-12-22 |
| C9 | The factory works with any agentic tool | HANDOFF decisions, 2026-12-21 |
| C10 | Syllabus topics and region values come only from the admin's lists and sheets, each with its source; none is guessed at generation (R53) | owner-delegated 2026-12-30 (feature-02 D7, D8) |

## Left to Phase 4

| What | Rests on |
|---|---|
| Each chosen provider's published refund time, for F3's message (R40) | `payments-india` C6.1 (Razorpay only) |
| Payment provider(s), and the business type the owner sells as (not decided yet; it decides how foreign payments work) | `payments-india` C1.1, C1.3 (safe form), C3.7; owner 2026-12-22 |
| AI models per tier, image counts per tier, and Standard's maximum length (between Basic's 50 and Premium's 300) | research risks R3, R4 and checks P4-c, P4-d (`research/INDEX.md`; not this file's R-ids) |
| How long generation runs beyond one server request | research risk R1; `pdf-rendering` C1.1, C9.2 |
| How PDFs, print files and EPUBs are made | research risk R2; checks P4-a, P4-b, P4-e |
| The free readability check's sentence and word length limits for each of the 36 reader-level and language pairs, from 5 sample chapters per pair written for that level and 5 written for the next level up: 90% of chapters the AI judge scores 4 or more pass, and 90% it scores 2 or less fail. Expert, with no level above it, is tested against 5 chapters per language written over-dense on purpose (very long sentences, heavy jargon). Where fewer than 5 harder chapters score 2 or less, harder ones are written until 5 do; where fewer than 5 at-level chapters score 4 or more, more at-level chapters are written until 5 do (R43) | KICKOFF §3 Content validator; N6; owner 2026-12-22 |
| Disclaimer wording per topic: drafted from common practice, approved by the owner before launch; not legal advice | owner 2026-12-22; `book-design` C5.5 |
| Whether credits may expire or be forfeited at account deletion (R48), and GST: for a lawyer and an accountant | `research/INDEX.md` questions 39, 41 |

## Glossary

Every term SPEC.md and the feature files use with an exact meaning is in [GLOSSARY.md](GLOSSARY.md); a term used
by one feature file only is also defined there.

## Traceability

Every requirement R1 to R55, with its source, is in [TRACEABILITY.md](TRACEABILITY.md); the flows, NFRs and
constraints above cite them by id. The owner answers recorded in the feature files are in [ANSWERS-F01-F06.md](ANSWERS-F01-F06.md)
and [ANSWERS-F07-F12.md](ANSWERS-F07-F12.md); what the sign-off decides is in [SIGN-OFF.md](SIGN-OFF.md).
