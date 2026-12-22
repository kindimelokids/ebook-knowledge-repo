# SPEC — AI ebook generator

> The single source of truth for what v1 is. Behaviour only; no implementation.
> Status: draft (`p2-01-spec`, `p2-14` to `p2-19`, `p2-15`); sign-off by the owner is the Phase 2 gate ([SIGN-OFF.md](SIGN-OFF.md))
> Last updated: 2026-12-23 by s-Prashants-MacBook-Pro-fad310b9

## INDEX
1. [Scope](#scope) — what v1 is and is not; read first
2. [Users and roles](#users-and-roles)
3. [Core flows](#core-flows) — the behaviours, in priority order
4. [Feature index](#feature-index) — pointers to feature files
5. [Non-functional requirements](#non-functional-requirements)
6. [Constraints and decisions](#constraints-and-decisions)
7. [Left to Phase 4](#left-to-phase-4) — decided later, on purpose, with what they rest on
8. [Glossary](#glossary)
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

Priority-ordered. Each flow names its feature file, which holds its acceptance criteria. "Changed by" lists the
feature-file answers that add to or narrow the flow, as "<feature file> <id>" from [ANSWERS-F01-F06.md](ANSWERS-F01-F06.md) and
[ANSWERS-F07-F12.md](ANSWERS-F07-F12.md) (#n: files 11 and 12 number their answers). Where a flow's text and an answer differ, the
answer holds, except the conflicts in [SIGN-OFF.md](SIGN-OFF.md) §2; the text is brought in line after the sign-off (§3).

### F1 — Sign up, sign in, delete the account → `features/feature-01-accounts.md`
- **Trigger:** a visitor chooses to sign up or sign in.
- **Steps:** 1. Signs in with a Google account, email and password, phone number and one-time code, or an email
  link. 2. Picks the app's language from the nine. 3. A new account receives the free sign-up credits the admin
  has set (R15).
- **Success:** the user is signed in, sees their library and credit balance in their language.
- **Failure modes:** a wrong password or expired code is refused with a way to try again or reset; a user who
  asks to delete their account is shown their unspent credits and confirms they give them up. An active plan and
  its mandate are cancelled at once. An order or fix still running ends by its own rules (F3, F10), delivered,
  fixed or refunded; no delivered book is refunded because of a deletion. Then the account, books, files and
  credits are deleted, and only the payment records the law requires are kept (R14, R48).
- **Changed by:** 01 Q1–Q12, D2, D3; 09 Q15, Q16; 12 #5.

### F2 — Order a book → `features/feature-02-order.md`
- **Trigger:** a signed-in user starts a new book.
- **Steps:** 1. Fills in topic, book type, language, tier and pages (24 to 300, within the tier's maximum).
  2. Optionally: reader level (R25), MCQs with answers, QnA (open questions with model answers, R33), a "how much
  did you learn" checklist (R46), tips and worksheets after each chapter, uploaded images, and a "this book is medical, legal
  or financial" tick. If the box is not ticked and the topic check judges the topic medical, legal or financial, the user must tick it or confirm that the book is
  not, before paying; the choice is recorded with the order (R24). 3. Sees the price before
  ordering: in credits, and as a fixed price per book (R7). 4. May first get the table of contents and chapter 1
  free, up to 3 free previews a month per account; the paid book keeps them as previewed (R15, R45). 5. Pays or spends credits.
- **Success:** the order is accepted and generation starts.
- **Failure modes:** a topic on the refused list is refused with the reason, before any charge (R16); too few
  credits offers a pack, the plan, or the per-book price; a page count outside the tier's range is refused.
- **Changed by:** 02 Q1–Q9, D1, D2; 04 Q2, D3, D5; 05 Q6, D4, D6; 06 O1–O3, O7, O10, O16, O17, O19, O20; 12 #8.

### F3 — Generate the book, with progress → `features/feature-03-generation.md`
- **Trigger:** an accepted (paid) order.
- **Steps:** 1. A progress page shows each stage. 2. The user may leave; they get an email and an in-app notice
  when the book is ready (R17). 3. The validator checks it (F4). 4. All three files are made (F8).
- **Success:** a book with its files in the library, with a page count of N to N+2 for N pages ordered (R18),
  within 30 minutes of the order (N2).
- **Failure modes:** an attempt that cannot finish or does not pass the validator is made again, up to 3 more
  times (R32). A book not delivered at the 30-minute mark is reported to the user as delayed, by email and in the
  app, to arrive or be refunded within 24 hours. When every attempt has failed, or 24 hours have passed, the
  credits spent return at once and a per-book payment's refund is issued at once, with no action from the user;
  the user is told how long their bank may take to show it, as the payment provider publishes it (R12, R32, R40).
- **Changed by:** 01 Q12; 03 Q1–Q9; 08 Q1.

### F4 — Validate the content → `features/feature-04-validator.md`
- **Trigger:** a generated book, and every version made by "rewrite with AI". A user's own edit gets only the
  free checks (F7).
- **Steps:** the free checks (counts, required sections per type, MCQ and QnA answers, readability by sentence
  and word length for the reader level and language, the disclaimer page when there is one, page count), then
  the AI judge (accuracy, simplicity at the reader level (N6), repetition, fit to the topic, and whether the
  content is medical, legal or financial). A failing part is regenerated up to 2 times within the attempt; if it still fails, the attempt fails and
  counts as one of the 3 retries (R49).
- **Success:** a pass recorded with the book; the user sees that it passed.
- **Failure modes:** still failing after regeneration → the failure path of what made the version (F3 for an order, F7 for a rewrite, F10 for a fix). The AI judge finds medical, legal or
  financial content in an unticked book → the disclaimer page is added before delivery, within the page count,
  and the user is told why; unless the user confirmed at order time that the book is not, in which case it is
  delivered as it is and the finding is recorded and shown to the admin (R36).
- **Changed by:** 02 Q1; 04 Q1–Q3, D3; 06 O5, O14; 10 D1; 12 #3, #11.

### F5 — Lay out the book by its type → `features/feature-05-book-types.md`
- **Trigger:** every version of a book: generated, rewritten with AI, or edited by the user.
- **Steps:** the content is laid out in its type's fixed section template and layout; the AI supplies content
  only (R3, C3). A book has a front cover, back cover, contents page, the chapters in its type's order, the extras
  ordered (F2) and images where the template puts them, and the disclaimer page when there is one, which counts
  toward the N to N+2 pages (N3). The four templates are defined in the feature file.
- **Success:** every page matches its type's template (N5), and the page count is N to N+2 (N3).
- **Failure modes:** a generated or AI-rewritten version outside N to N+2 pages has parts regenerated (F4), then
  the failure path of what made the version (F3 for an order, F7 for a rewrite, F10 for a fix); a user's edit outside it cannot be saved (F7).
- **Changed by:** 02 Q1; 05 Q1–Q5, Q7–Q10, D1, D2, D5, D8, D9; 08 D1, D3.

### F6 — Make and place the images → `features/feature-06-images.md`
- **Trigger:** a book being generated or rewritten with AI, or a user uploading or swapping an image.
- **Steps:** every AI image in a book follows the book's one style guide: one model, one style prompt, one
  reference image (C4). Uploads are restyled to that style unless the user marks one "keep original", which then
  gets only the theme's frame and caption style (R19). The tier sets how many images and at what quality (R6).
- **Success:** every image is in the place the template gives it, in the book's style or marked "keep original".
- **Failure modes:** an image that cannot be made is made again (F4), then the failure path of what made the version (F3 for an order, F7 for a rewrite, F10 for a fix). An upload the app
  cannot read, or one showing refused content (R16), is refused with the reason, before any charge.
- **Changed by:** 05 Q11, D7; 06 O6–O9, O12, O15, O19, O21; 07 Q3.

### F7 — Edit a book → `features/feature-07-editor.md`
- **Trigger:** the user opens a version of their book to edit it.
- **Steps:** the user edits title, subtitle, author, chapter text, tips, worksheet and QnA text, and swaps images.
  A text edit makes a new version at no AI cost; "rewrite with AI" is a separate paid action on one chapter,
  or its tips, worksheet or QnA, with the user's instructions (C5, R47), validated as in F4. After a user's own edit only the free checks run (R28); the app never replaces the user's text. An
  optional paid "check with AI" runs the AI judge on a version and reports what it finds; it changes nothing
  (R29).
- **Success:** a new version, with its three files, in the library (F8).
- **Failure modes:** an edit that takes the book outside N to N+2 pages cannot be saved; the editor shows the
  page count while the user edits (R18, R28). Any other failed check is listed as a warning, and the user may
  fix it or save anyway (R28). A "rewrite with AI" or "check with AI" is done within 5 minutes; after 5 the
  user sees that it is taking longer. One that fails (cannot finish, or a rewrite that does not pass the validator; a check that reports problems
  has not failed)
  gets up to 3 more attempts; when they are used up, and at the latest at 30 minutes, its credits return at once
  and the version stays as it was; the book's own payment is never touched (R38, R42). Too few credits offers a pack or the plan.
- **Changed by:** 01 Q12; 04 D1, D4; 05 D3; 06 O4, O11, O16, O18, O21; 07 Q1–Q13; 08 Q1; 10 O5; 12 #2.

### F8 — Library and downloads → `features/feature-08-library.md`
- **Trigger:** the user opens "My Library" or downloads a file.
- **Steps:** every version of every book stays in "My Library", each downloadable any time as a screen PDF, a
  print-ready PDF and an EPUB (R9). The EPUB reflows for text books and keeps fixed pages for children's picture
  books (R20). The user owns the books and may sell, print and publish them anywhere (R21).
- **Success:** the file of the chosen version and format downloads.
- **Failure modes:** a file that cannot be served is made again from the version's stored content (C2), and the
  user is told when it is ready. After account deletion nothing remains to download (R14).
- **Changed by:** 03 Q2; 08 Q1, Q3–Q6, Q8–Q15, D1, D2, D4, D5; 10 O7.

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
- **Changed by:** 09 Q1–Q3, Q5, Q8–Q12, Q14–Q16.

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
- **Changed by:** 04 D1, D4, D5; 06 O21; 08 Q3; 10 O1, O3–O12, D1; 11 #2, #13, #15.

### F11 — Admin → `features/feature-11-admin.md`
- **Trigger:** the owner signs in and opens the admin view.
- **Steps:** the admin sets and changes prices, packs, plans and free sign-up credits at any time; sees every
  user, book, payment and the cost of making each book; sees orders and fixes not yet ended after 30 minutes, and sensitive content
  found in confirmed-not books (R36); grants or returns credits and triggers fixes and refunds; and edits the
  disclaimer wording per topic (R13, R23).
- **Success:** a change applies to orders placed after it; a user is charged the price they saw before ordering
  (R7).
- **Failure modes:** anyone but the admin is refused the admin view.
- **Changed by:** 02 Q5, Q6; 04 Q3, D2; 06 O4, O13; 08 Q6, Q16; 09 Q4–Q7; 10 O10; 11 #1–#16; 12 #6, #12.

### F12 — Languages → `features/feature-12-languages.md`
- **Trigger:** the user picks the app's language (F1) or a book's language (F2).
- **Steps:** every screen, email and book page renders in the language chosen, one of the nine, Urdu right to
  left (R4, R5).
- **Success:** no missing or broken characters, and every page passes N5.
- **Failure modes:** a book page that cannot show its characters fails the validator (F4), then the failure path of what made the version (F3 for an order, F7 for a rewrite, F10 for a fix).
- **Changed by:** 01 Q11; 06 O9; 12 #1–#5, #9.

## Feature index

| # | Feature file | Flow | Priority | Status |
|---|---|---|---|---|
| 01 | [features/feature-01-accounts.md](features/feature-01-accounts.md) | F1 | must | written, reviewed |
| 02 | [features/feature-02-order.md](features/feature-02-order.md) | F2 | must | written, reviewed |
| 03 | [features/feature-03-generation.md](features/feature-03-generation.md) | F3 | must | written, reviewed |
| 04 | [features/feature-04-validator.md](features/feature-04-validator.md) | F4 | must | written, reviewed |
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
| N3 | Page count | Pages from N to N+2 for N ordered, in 100% of versions, in the screen PDF, the print-ready PDF and a fixed-layout EPUB. A reflowing EPUB has no fixed pages: it carries the same content as the PDF | The validator counts the pages of those files and compares the reflowing EPUB's content with the PDF's |
| N4 | Nothing left hanging | 100% of accepted orders and fixes end delivered, or refunded (credits returned, or the per-book refund issued), within 24 hours; 100% of rewrites and checks with AI end, or return their credits, within 30 minutes; one not done at 30 minutes (5 for a rewrite or a check with AI) is reported to the user; no step after acceptance waits for the user (R32, R39, R40, R42) | Phase 7: the sample books plus forced failures of an order, a fix, a rewrite and a check with AI; the admin view lists any order or fix not yet ended after 30 minutes |
| N5 | Consistency | 0 pages of the PDFs and fixed-layout EPUBs whose fonts, colours or spacing differ from the type's template. In a reflowing EPUB: 0 text styles whose fonts differ from the template, body text at the reading app's default size and line height, and no font colour or background imposed on body text (`book-design` C7.2) | The validator compares each page, or each style, with the template's values and with C7.2 |
| N6 | Readability | Each chapter scores 4 or more out of 5 for simplicity at the reader level chosen (or the type's default), in all nine languages | The AI judge (F4) on every generated or AI-rewritten version; on a user's own edit, only through the paid "check with AI" (R29) |
| N7 | Disclaimer | 100% of ticked books carry the disclaimer page with the admin's wording; 100% of orders whose topic the topic check judges sensitive carry the tick or the user's recorded confirmation before payment; 100% of unticked books the AI judge finds sensitive carry the page, unless the user confirmed they are not (R36) | The validator, on every version; Phase 7 sample orders include an unticked medical topic and an unflagged topic with a medical chapter |
| N8 | Visually appealing ("visual & practical") | 5 people score 10 sample books, covering every type and tier, for looks from 1 to 5: an average of 4 or more, and no book under 3 | Before launch (Phase 7); the owner may be one of the five |

Changed by: N1 ← 02 Q9; 05 Q11; 12 #10 · N2 ← 02 Q3, Q9; 06 O11; 07 Q5 · N3 ← 05 Q10; 08 D3 · N4 ← 02 Q3; 03 Q9;
06 O11; 07 Q5; 08 Q13 · N5 ← 04 D4; 05 Q12; 07 Q7 · N6 ← 04 Q1, D1; 07 Q13 · N7 ← 12 #6, #12.

## Constraints and decisions

| # | Constraint | Source |
|---|---|---|
| C1 | Next.js full-stack app on Vercel; two repos | KICKOFF §3 Stack, Repos |
| C2 | A book is structured content (the source of truth) plus its rendered files, stored per user and versioned | KICKOFF §3 Book storage |
| C3 | The AI produces content only; fixed templates do all layout | KICKOFF §3 Layout principle |
| C4 | One style guide per book for every image; uploads follow it, except one the user marks "keep original" (R19), which narrows KICKOFF and is recorded in HANDOFF's decisions | KICKOFF §3 Images; owner 2026-12-22 |
| C5 | Editable parts as in F7; cover and page layout fixed; text edits re-render free; AI rewrite is paid | KICKOFF §3 Editable by users |
| C6 | Medical, legal and financial topics allowed, with a disclaimer page the validator checks. The page is added by the user's tick; an unticked order whose topic the order-time check judges sensitive cannot be paid for until the user ticks or confirms (R24); the AI judge also adds the page to an unticked book it finds sensitive, unless the user confirmed it is not (R36); this narrows KICKOFF's "mandatory" and is recorded in HANDOFF's decisions | KICKOFF §3 Sensitive topics; owner 2026-12-22 |
| C7 | A monthly plan is a recurring payment under RBI's e-mandate rules: registration with extra authentication, and a notice from the issuer 24 hours before each debit with a way to opt out. A renewal that fails pauses the plan (R37) | `payments-india` C4.1, C4.2 (safe form); owner 2026-12-22 |
| C8 | Prices set from measured costs; a Basic book sells at about ₹20 and costs at most ₹10 to make (N1, R34) | KICKOFF §3 Pricing; owner 2026-12-22 |
| C9 | The factory works with any agentic tool | HANDOFF decisions, 2026-12-21 |

Changed by: C4 ← 06 O21 · C5 ← 06 O4; 07 Q2, Q3, Q10 · C6 ← 04 Q3; 05 Q9 · C7 ← 09 Q2, Q13, Q15.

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
| Attempt | One run for an order, a fix, a rewrite or a check with AI; a failed one (it could not finish, or a generated version did not pass the validator) gets up to 3 more (R32, R38, R39) |
| Fix | A free regeneration or correction: of the whole book within 7 days of delivery, or of a chapter rewritten with AI within 7 days of the rewrite (R41) |
| Rewrite with AI | A paid action on one chapter, or its tips, worksheet or QnA, following the user's instructions (R47) |
| "How much did you learn" checklist | At the end of each chapter, its key points as statements the reader ticks off (R46); not in picture books |

## Traceability

Every requirement R1 to R50, with its source, is in [TRACEABILITY.md](TRACEABILITY.md); the flows, NFRs and
constraints above cite them by id. The owner answers recorded in the feature files are in [ANSWERS-F01-F06.md](ANSWERS-F01-F06.md)
and [ANSWERS-F07-F12.md](ANSWERS-F07-F12.md); what the sign-off decides is in [SIGN-OFF.md](SIGN-OFF.md).
