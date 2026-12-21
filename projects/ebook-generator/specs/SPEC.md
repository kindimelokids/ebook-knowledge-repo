# SPEC — AI ebook generator

> The single source of truth for what v1 is. Behaviour only; no implementation.
> Status: draft (`p2-01-spec`, `p2-14`); sign-off by the owner is the Phase 2 gate
> Last updated: 2026-12-22 by s-Prashants-MacBook-Pro-fad310b9

## INDEX
1. [Scope](#scope) — what v1 is and is not; read first
2. [Users and roles](#users-and-roles)
3. [Core flows](#core-flows) — the behaviours, in priority order
4. [Feature index](#feature-index) — pointers to feature files
5. [Non-functional requirements](#non-functional-requirements)
6. [Constraints and decisions](#constraints-and-decisions)
7. [Left to Phase 4](#left-to-phase-4) — decided later, on purpose, with what they rest on
8. [Glossary](#glossary)
9. [Traceability](#traceability) — requirement → source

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
- Three files per book: a PDF for screens, a print-ready PDF, and an EPUB (R9).
- A content validator, free text edits, a paid "rewrite with AI", a 7-day fix, and account deletion (R10–R14).

**Explicitly not in v1** — reviewers may not flag these as gaps:
- Prices, pack sizes, plan allowances and free credits as numbers: set by the owner in the admin view, from the
  costs measured in Phase 4 (KICKOFF §3 Pricing).
- Changing a book's cover layout or page layout, or designing one's own template (KICKOFF §3 Editable).
- Novels, poetry, cookbooks, puzzle books and any book type beyond the four above.
- Printing or shipping paper books, and publishing to stores for the user: v1 delivers files only.
- Book languages beyond the nine; scripts that read right to left other than Urdu.
- Choosing the payment provider and the AI models: Phase 4 ([Left to Phase 4](#left-to-phase-4)).

## Users and roles

| Role | Can do | Cannot do |
|---|---|---|
| Visitor | See the public pages, prices and refused-topics list; sign up | Generate anything |
| User | Everything in [Core flows](#core-flows) F1–F10 on their own books and account | See or change another user's books; change a book's layout; remove a disclaimer page |
| Admin (the owner) | Everything a user can; plus F11: prices, credits, every user and book, costs, fixes and refunds, disclaimer wording | Read a user's password; take money back from a user outside F10 |

## Core flows

Priority-ordered. Each flow names its feature file, which holds its acceptance criteria.

### F1 — Sign up, sign in, delete the account → `features/feature-01-accounts.md`
- **Trigger:** a visitor chooses to sign up or sign in.
- **Steps:** 1. Signs in with a Google account, email and password, phone number and one-time code, or an email
  link. 2. Picks the app's language from the nine. 3. A new account receives the free sign-up credits the admin
  has set (R15).
- **Success:** the user is signed in, sees their library and credit balance in their language.
- **Failure modes:** a wrong password or expired code is refused with a way to try again or reset; a user who
  asks to delete their account loses the account, books and files, and only the payment records the law
  requires are kept (R14).

### F2 — Order a book → `features/feature-02-order.md`
- **Trigger:** a signed-in user starts a new book.
- **Steps:** 1. Fills in topic, book type, language, tier and pages (24 to 300, within the tier's maximum).
  2. Optionally: reader level (R25), MCQs with answers, QnA (open questions with model answers, R33), a "how much
  did you learn" check, tips and worksheets after each chapter, uploaded images, and a "this book is medical, legal
  or financial" tick. If the box is not ticked and the topic check judges the topic medical, legal or financial, the user must tick it or confirm that the book is
  not, before paying; the choice is recorded with the order (R24). 3. Sees the price before
  ordering: in credits, and as a fixed price per book (R7). 4. May first get the table of contents and chapter 1
  free (R15). 5. Pays or spends credits.
- **Success:** the order is accepted and generation starts.
- **Failure modes:** a topic on the refused list is refused with the reason, before any charge (R16); too few
  credits offers a pack, the plan, or the per-book price; a page count outside the tier's range is refused.

### F3 — Generate the book, with progress → `features/feature-03-generation.md`
- **Trigger:** an accepted (paid) order.
- **Steps:** 1. A progress page shows each stage. 2. The user may leave; they get an email and an in-app notice
  when the book is ready (R17). 3. The validator checks it (F4). 4. All three files are made (F8).
- **Success:** a book with its files in the library, with a page count of N to N+2 for N pages ordered (R18),
  within 30 minutes of the order (N2).
- **Failure modes:** an attempt that cannot finish or does not pass the validator is made again, up to 3 more
  times (R32). A book not delivered at the 30-minute mark is reported to the user as delayed, by email and in the
  app, to arrive or be refunded within 24 hours. When every attempt has failed, or 24 hours have passed, the
  credits spent return at once and a per-book payment is refunded automatically, with no action from the user
  (R12, R32).

### F4 — Validate the content → `features/feature-04-validator.md`
- **Trigger:** a generated book, and every version made by "rewrite with AI". A user's own edit gets only the
  free checks (F7).
- **Steps:** the free checks (counts, required sections per type, MCQ and QnA answers, readability by sentence
  and word length for the reader level and language, the disclaimer page when there is one, page count), then
  the AI judge (accuracy, simplicity at the reader level (N6), repetition, fit to the topic, and whether the
  content is medical, legal or financial). A failing part is regenerated before the book is delivered.
- **Success:** a pass recorded with the book; the user sees that it passed.
- **Failure modes:** still failing after regeneration → the failure path of what made the version (F3 for an order, F7 for a rewrite, F10 for a fix). The AI judge finds medical, legal or
  financial content in an unticked book → the disclaimer page is added before delivery, within the page count,
  and the user is told why; unless the user confirmed at order time that the book is not, in which case it is
  delivered as it is and the finding is recorded and shown to the admin (R36).

### F5 — Lay out the book by its type → `features/feature-05-book-types.md`
- **Trigger:** every version of a book: generated, rewritten with AI, or edited by the user.
- **Steps:** the content is laid out in its type's fixed section template and layout; the AI supplies content
  only (R3, C3). A book has a front cover, back cover, contents page, the chapters in its type's order, the extras
  ordered (F2) and images where the template puts them, and the disclaimer page when there is one, which counts
  toward the N to N+2 pages (N3). The four templates are defined in the feature file.
- **Success:** every page matches its type's template (N5), and the page count is N to N+2 (N3).
- **Failure modes:** a generated or AI-rewritten version outside N to N+2 pages has parts regenerated (F4), then
  the failure path of what made the version (F3 for an order, F7 for a rewrite, F10 for a fix); a user's edit outside it cannot be saved (F7).

### F6 — Make and place the images → `features/feature-06-images.md`
- **Trigger:** a book being generated or rewritten with AI, or a user uploading or swapping an image.
- **Steps:** every AI image in a book follows the book's one style guide: one model, one style prompt, one
  reference image (C4). Uploads are restyled to that style unless the user marks one "keep original", which then
  gets only the theme's frame and caption style (R19). The tier sets how many images and at what quality (R6).
- **Success:** every image is in the place the template gives it, in the book's style or marked "keep original".
- **Failure modes:** an image that cannot be made is made again (F4), then the failure path of what made the version (F3 for an order, F7 for a rewrite, F10 for a fix). An upload the app
  cannot read, or one showing refused content (R16), is refused with the reason, before any charge.

### F7 — Edit a book → `features/feature-07-editor.md`
- **Trigger:** the user opens a version of their book to edit it.
- **Steps:** the user edits title, subtitle, author, chapter text, tips, worksheet and QnA text, and swaps images.
  A text edit makes a new version at no AI cost; "rewrite with AI" is a separate paid action (C5), validated as
  in F4. After a user's own edit only the free checks run (R28); the app never replaces the user's text. An
  optional paid "check with AI" runs the AI judge on a version and reports what it finds; it changes nothing
  (R29).
- **Success:** a new version, with its three files, in the library (F8).
- **Failure modes:** an edit that takes the book outside N to N+2 pages cannot be saved; the editor shows the
  page count while the user edits (R18, R28). Any other failed check is listed as a warning, and the user may
  fix it or save anyway (R28). A "rewrite with AI" or "check with AI" that fails gets up to 3 more attempts; if all fail, its
  credits return at once and the version stays as it was; the book's own payment is never touched (R38). Too few credits offers a pack or the plan.

### F8 — Library and downloads → `features/feature-08-library.md`
- **Trigger:** the user opens "My Library" or downloads a file.
- **Steps:** every version of every book stays in "My Library", each downloadable any time as a screen PDF, a
  print-ready PDF and an EPUB (R9). The EPUB reflows for text books and keeps fixed pages for children's picture
  books (R20). The user owns the books and may sell, print and publish them anywhere (R21).
- **Success:** the file of the chosen version and format downloads.
- **Failure modes:** a file that cannot be served is made again from the version's stored content (C2), and the
  user is told when it is ready. After account deletion nothing remains to download (R14).

### F9 — Pay → `features/feature-09-payments.md`
- **Trigger:** a user pays per book, buys a pack or subscribes to the plan; or a plan renews.
- **Steps:** per-book price, credit packs, monthly plan (R7). Pack credits never expire; a plan's allowance
  resets each month and does not roll over (R22). India pays in rupees, elsewhere in US dollars (R8). A plan's
  renewal follows the rules for recurring payments (C7).
- **Success:** the payment is confirmed: the order is accepted, or the credits or allowance are added, with a
  receipt.
- **Failure modes:** a payment that fails or is cancelled charges nothing and accepts no order; the user may try
  again. A renewal that fails pauses the plan: no new allowance until a payment succeeds; the user is told and may
  pay or change the payment method; pack credits and books are untouched (R37).

### F10 — Fix or refund → `features/feature-10-fixes-refunds.md`
- **Trigger:** within 7 days of delivery, the user asks for a fix of a version, saying what is wrong.
- **Steps:** the book is regenerated or corrected free and validated (F4), as a new version (R12).
- **Success:** the fixed version is in the library within 30 minutes of the request (R35), and the user is told.
- **Failure modes:** a request after 7 days is refused with the reason (the admin may still trigger a fix, F11).
  A failing fix gets up to 3 more attempts; one not done at 30 minutes is reported to the user as delayed; within
  24 hours it ends fixed, or the book cannot be fixed and gets back what was paid for it: the credits spent, or
  the per-book payment (R12, R39). A failed order is refunded by F3, not here.

### F11 — Admin → `features/feature-11-admin.md`
- **Trigger:** the owner signs in and opens the admin view.
- **Steps:** the admin sets and changes prices, packs, plans and free sign-up credits at any time; sees every
  user, book, payment and the cost of making each book; sees orders older than 30 minutes and sensitive content
  found in confirmed-not books (R36); grants or returns credits and triggers fixes and refunds; and edits the
  disclaimer wording per topic (R13, R23).
- **Success:** a change applies to orders placed after it; a user is charged the price they saw before ordering
  (R7).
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
| 01 | features/feature-01-accounts.md | F1 | must | to write |
| 02 | features/feature-02-order.md | F2 | must | to write |
| 03 | features/feature-03-generation.md | F3 | must | to write |
| 04 | features/feature-04-validator.md | F4 | must | to write |
| 05 | features/feature-05-book-types.md | F5 | must | to write |
| 06 | features/feature-06-images.md | F6 | must | to write |
| 07 | features/feature-07-editor.md | F7 | must | to write |
| 08 | features/feature-08-library.md | F8 | must | to write |
| 09 | features/feature-09-payments.md | F9 | must | to write |
| 10 | features/feature-10-fixes-refunds.md | F10 | must | to write |
| 11 | features/feature-11-admin.md | F11 | must | to write |
| 12 | features/feature-12-languages.md | F12 | must | to write |

## Non-functional requirements

| # | NFR | Measurable target | How it will be verified |
|---|---|---|---|
| N1 | Cost of making a Basic book | ≤ ₹10 to make a 50-page Basic book (AI text, images and rendering), which sells at about ₹20 (R34) | Phase 4 cost model: 3 measured books per tier, adding up the usage of every reply (`research/INDEX.md` P4-c) |
| N2 | Time to a finished book | ≤ 30 minutes from the accepted (paid) order to files, for every book up to 300 pages that passes on its first attempt; the free contents page and chapter 1 within 5 minutes; a fix within 30 minutes of the request (R35) | Phase 7: 10 sample books across types, tiers and lengths, 3 free previews and 3 fixes, timed end to end |
| N3 | Page count | Pages from N to N+2 for N ordered, in 100% of versions, in the screen PDF, the print-ready PDF and a fixed-layout EPUB. A reflowing EPUB has no fixed pages: it carries the same content as the PDF | The validator counts the pages of those files and compares the reflowing EPUB's content with the PDF's |
| N4 | No order left hanging | 100% of accepted orders end delivered, or refunded (credits or per-book payment), within 24 hours; an order not delivered at 30 minutes is reported to the user as delayed; no step after acceptance waits for the user (R32) | Phase 7: the 10 sample books plus forced failures; the admin view lists any order older than 30 minutes |
| N5 | Consistency | 0 pages of the PDFs and fixed-layout EPUBs whose fonts, colours or spacing differ from the type's template. In a reflowing EPUB: 0 text styles whose fonts differ from the template, body text at the reading app's default size and line height, and no font colour or background imposed on body text (`book-design` C7.2) | The validator compares each page, or each style, with the template's values and with C7.2 |
| N6 | Readability | Each chapter scores 4 or more out of 5 for simplicity at the reader level chosen (or the type's default), in all nine languages | The AI judge (F4) on every generated or AI-rewritten version; on a user's own edit, only through the paid "check with AI" (R29) |
| N7 | Disclaimer | 100% of ticked books carry the disclaimer page with the admin's wording; 100% of orders whose topic the topic check judges sensitive carry the tick or the user's recorded confirmation before payment; 100% of unticked books the AI judge finds sensitive carry the page, unless the user confirmed they are not (R36) | The validator, on every version; Phase 7 sample orders include an unticked medical topic and an unflagged topic with a medical chapter |
| N8 | Visually appealing ("visual & practical") | 5 people score 10 sample books, covering every type and tier, for looks from 1 to 5: an average of 4 or more, and no book under 3 | Before launch (Phase 7); the owner may be one of the five |

## Constraints and decisions

| # | Constraint | Source |
|---|---|---|
| C1 | Next.js full-stack app on Vercel; two repos | KICKOFF §3 Stack, Repos |
| C2 | A book is structured content (the source of truth) plus its rendered files, stored per user and versioned | KICKOFF §3 Book storage |
| C3 | The AI produces content only; fixed templates do all layout | KICKOFF §3 Layout principle |
| C4 | One style guide per book for every image; uploads follow it, except one the user marks "keep original" (R19), which narrows KICKOFF and is recorded in HANDOFF's decisions | KICKOFF §3 Images; owner 2026-12-22 |
| C5 | Editable parts as in F7; cover and page layout fixed; text edits re-render free; AI rewrite is paid | KICKOFF §3 Editable by users |
| C6 | Medical, legal and financial topics allowed, with a disclaimer page the validator checks. The page is added by the user's tick; an unticked order whose topic the order-time check judges sensitive cannot be paid for until the user ticks or confirms (R24); this narrows KICKOFF's "mandatory" and is recorded in HANDOFF's decisions | KICKOFF §3 Sensitive topics; owner 2026-12-22 |
| C7 | A monthly plan is a recurring payment under RBI's e-mandate rules: registration with extra authentication, and a notice from the issuer 24 hours before each debit with a way to opt out. A renewal that fails pauses the plan (R37) | `payments-india` C4.1, C4.2 (safe form), C5.1 |
| C8 | Prices set from measured costs; a Basic book sells at about ₹20 and costs at most ₹10 to make (N1, R34) | KICKOFF §3 Pricing; owner 2026-12-22 |
| C9 | The factory works with any agentic tool | HANDOFF decisions, 2026-12-21 |

## Left to Phase 4

| What | Rests on |
|---|---|
| Payment provider(s), and the business type the owner sells as (not decided yet; it decides how foreign payments work) | `payments-india` C1.1, C1.3 (safe form), C3.7; owner 2026-12-22 |
| AI models per tier, image counts per tier, and Standard's maximum length (between Basic's 50 and Premium's 300) | research risks R3, R4 and checks P4-c, P4-d (`research/INDEX.md`; not this file's R-ids) |
| How long generation runs beyond one server request | research risk R1; `pdf-rendering` C1.1, C9.2 |
| How PDFs, print files and EPUBs are made | research risk R2; checks P4-a, P4-b, P4-e |
| The free readability check's sentence and word length limits per reader level and language: set so that the chapters of the Phase 4 measured books that the AI judge scores 4 or more pass | KICKOFF §3 Content validator; N6 |
| Disclaimer wording per topic: drafted from common practice, approved by the owner before launch; not legal advice | owner 2026-12-22; `book-design` C5.5 |
| Whether credits may expire, and GST: for a lawyer and an accountant | `research/INDEX.md` questions 39, 41 |

## Glossary

| Term | Means exactly |
|---|---|
| Owner | The person KICKOFF calls Amit: the product owner, and the app's admin |
| Book type | One of the four section templates in F5 |
| Tier | Basic, Standard or Premium (R27): one price band, writing model, image allowance and maximum length |
| Credit | The unit a user spends on books and AI rewrites; bought in packs, given by a plan, or granted |
| Version | One saved state of a book, with its three files; every edit makes a new one |
| Screen PDF / print-ready PDF | The PDF for reading on screens / the PDF that meets print-on-demand file rules |
| Reader level | Child, teen, adult or expert (R25); sets the readability checks |
| Free checks | F4's programmatic checks; they cost no AI and run on every version |
| AI judge | F4's independent AI check of a generated or AI-rewritten version; also what the paid "check with AI" runs |
| Topic check | The check of an order's topic before payment, for refused topics (R16) and medical, legal or financial content (R24) |
| Check with AI | A paid action: the AI judge on a version the user chooses. It reports and changes nothing; it never adds a disclaimer page (R29) |
| Attempt | One run of generation for an order, a rewrite or a fix; a failed one gets up to 3 more (R32, R38, R39) |
| Fix | A free regeneration or correction of a delivered book, asked for within 7 days |

## Traceability

"owner 2026-12-22" is an answer given in the spec interviews of `p2-01-spec`, its fix card and `p2-14`.

| Requirement | Source | Verified? |
|---|---|---|
| R1 Public app with accounts and payments; admin for the owner | KICKOFF §3 Users, §6 | yes |
| R2 Order form fields and optional extras, QnA included (R33) | KICKOFF §6 Form inputs | yes |
| R3 Four book types | KICKOFF §3 Book types; owner 2026-12-22 | yes |
| R4 Nine book languages | owner 2026-12-22; `competitors` C5.2 | yes |
| R5 App screens and emails in the nine languages | owner 2026-12-22 | yes |
| R6 Three tiers: model, images, length; Basic ≤ 50 pages, Premium ≤ 300 | owner 2026-12-22; KICKOFF §3 Pricing | yes |
| R7 Per-book price shown before ordering, packs and a monthly plan; low launch prices, raised later by the admin | owner 2026-12-22 | yes |
| R8 Rupees in India, US dollars elsewhere | owner 2026-12-22 | yes |
| R9 Screen PDF, print-ready PDF and EPUB per version | owner 2026-12-22; `book-design` C6.1, C6.5 | yes |
| R10 Two-layer validator | KICKOFF §3 Content validator | yes |
| R11 Pages 24 to 300 | owner 2026-12-22; `book-design` C6.1 (24-page minimum) | yes |
| R12 Credits back on failure (after R32's attempts); free fix within 7 days, money back only if unfixable | owner 2026-12-22; `competitors` C3.2; `payments-india` C6.1 | yes |
| R13 Disclaimer wording drafted, approved by the owner, editable by the admin | owner 2026-12-22 | yes |
| R14 Account and all books deleted on request | owner 2026-12-22 | yes |
| R15 Free contents page and chapter 1; free sign-up credits | owner 2026-12-22 | yes |
| R16 Illegal activity, sexual content, hate and harassment refused; public list | owner 2026-12-22 | yes |
| R17 Progress page, email and in-app notice; ≤ 30 minutes | owner 2026-12-22; KICKOFF §6 | yes |
| R18 N to N+2 pages | owner 2026-12-22; KICKOFF §3 Page count | yes |
| R19 Optional "keep original" for uploads | owner 2026-12-22; `image-consistency` C5.2 (safe form) | yes |
| R20 EPUB reflows, fixed for picture books | owner 2026-12-22; `book-design` C7.1 | yes |
| R21 The user owns the book and may sell it | owner 2026-12-22 | yes |
| R22 Pack credits never expire; plan allowance resets monthly | owner 2026-12-22 | yes |
| R23 Admin powers in F11 | owner 2026-12-22; KICKOFF §6 | yes |
| R24 Disclaimer added when the user ticks the box. If the order-time topic check judges an unticked topic medical, legal or financial, the user must tick the box or confirm it is not, before paying; the choice is recorded with the order. Generation never waits for the user | owner 2026-12-22 (three answers); KICKOFF §3 Sensitive topics | yes |
| R25 Reader level child, teen, adult or expert, chosen by the user; else the type's default: child for picture books, expert for reference / case books, adult for the rest | owner 2026-12-22 (three answers) | yes |
| R26 Sign-in by Google, email and password, phone code, email link | owner 2026-12-22 | yes |
| R27 Three tiers: Basic, Standard, Premium | owner 2026-12-22 | yes |
| R28 After a user's own edit: free checks only; must fit N to N+2 pages to save, with the page count shown while editing; other failures are warnings | owner 2026-12-22; KICKOFF §3 Editable by users | yes |
| R29 Optional paid "check with AI" on any version; it reports and changes nothing | owner 2026-12-22 | yes |
| R30 Visual appeal scored by 5 people on 10 sample books (N8) | owner 2026-12-22; KICKOFF §6 NFRs | yes |
| R31 Readability by the AI judge, 4 of 5 or more, in all nine languages (N6); the free checks also check readability | owner 2026-12-22; KICKOFF §3 Content validator | yes |
| R32 A failed order gets up to 3 more attempts; at 30 minutes the user is told it is delayed; it ends delivered or refunded within 24 hours; a per-book payment is refunded automatically | owner 2026-12-22 (three answers) | yes |
| R33 QnA: open questions with model answers after each chapter, separate from MCQs | owner 2026-12-22; KICKOFF §6 Form inputs | yes |
| R34 A Basic book sells at about ₹20 and costs at most ₹10 to make | owner 2026-12-22 (two answers); KICKOFF §3 Pricing | yes |
| R35 Free contents page and chapter 1 within 5 minutes; a fix within 30 minutes of the request | owner 2026-12-22 | yes |
| R36 The AI judge finds medical, legal or financial content in an unticked book: the disclaimer page is added before delivery and the user told; if the user confirmed at order time it is not, delivered as is, the finding recorded and shown to the admin | owner 2026-12-22 (two answers) | yes |
| R37 A failed plan renewal pauses the plan until a payment succeeds; pack credits and books untouched | owner 2026-12-22 | yes |
| R38 A failed "rewrite with AI" or "check with AI": up to 3 more attempts, then its credits back; the version and the book's payment untouched | owner 2026-12-22 | yes |
| R39 A failing fix: up to 3 more attempts, delayed notice at 30 minutes, fixed or refunded within 24 hours | owner 2026-12-22 | yes |
