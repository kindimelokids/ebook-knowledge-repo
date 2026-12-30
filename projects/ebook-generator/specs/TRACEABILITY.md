# Traceability — SPEC.md's requirements and their sources

> Every requirement R1 to R55 of [SPEC.md](SPEC.md), with where it comes from. Moved out of SPEC.md by `p2-16`
> to keep it within 300 lines; SPEC.md's flows, NFRs and constraints cite these ids.
> Last updated: 2026-12-30 by `p2-q3-curriculum-and-region` (R51 to R55, owner-delegated: "delegated" in the last column)

## INDEX
1. [Requirements](#requirements) — R1 to R55, each with its source
2. [Owner answers in the feature files](#owner-answers-in-the-feature-files) — 177 answers, where they are and what they change

## Requirements

"owner 2026-12-22" is an answer given in the spec interviews of `p2-01-spec`, its fix card, `p2-14` and `p2-16` to `p2-19`.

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
| R9 Screen PDF, print-ready PDF and EPUB per version; the print-ready PDF is an interior plus a wrap cover, so four files (feature-08 Q1) | owner 2026-12-22; `book-design` C6.1, C6.5 | yes |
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
| R32 A failed order gets up to 3 more attempts; at 30 minutes the user is told it is delayed; it ends delivered or refunded within 24 hours; a per-book payment's refund is issued automatically | owner 2026-12-22 (three answers) | yes |
| R33 QnA: open questions with model answers after each chapter, separate from MCQs | owner 2026-12-22; KICKOFF §6 Form inputs | yes |
| R34 A Basic book sells at about ₹20 and costs at most ₹10 to make | owner 2026-12-22 (two answers); KICKOFF §3 Pricing | yes |
| R35 Free contents page and chapter 1 within 5 minutes; a fix within 30 minutes of the request | owner 2026-12-22 | yes |
| R36 The AI judge finds medical, legal or financial content in an unticked book: the disclaimer page is added before delivery and the user told; if the user confirmed at order time it is not, delivered as is, the finding recorded and shown to the admin | owner 2026-12-22 (two answers) | yes |
| R37 A failed plan renewal pauses the plan until a payment succeeds; pack credits and books untouched | owner 2026-12-22 | yes |
| R38 A failed "rewrite with AI" or "check with AI": up to 3 more attempts; its credits back when they are used up, and at the latest at 30 minutes (R42); the version and the book's payment untouched | owner 2026-12-22 (two answers) | yes |
| R39 A failing fix: up to 3 more attempts, delayed notice at 30 minutes, fixed or refunded within 24 hours | owner 2026-12-22 | yes |
| R40 A refund is issued at once when an order or fix finally fails, so always within N4's 24 hours; the user is told how long their bank may take to show it, as the chosen provider publishes it (for Razorpay, up to 12 working days: 3-5 at Razorpay, then 5-7 at the bank; confirmed per provider in Phase 4); credits return at once | owner 2026-12-22 (issued, and the bank time told); `payments-india` C6.1 (Razorpay's days) | yes |
| R41 Within the book's 7 days a fix covers the whole book and an unfixable book returns its price; after them, a chapter rewritten with AI has its own 7-day window, covering only that chapter, and a failed fix returns the credits of every rewrite it covered whose window is still open (R50) | owner 2026-12-22 (four answers) | yes |
| R42 A rewrite or check with AI: done within 5 minutes, "taking longer" after 5, credits back if not done by 30 | owner 2026-12-22 | yes |
| R43 The free readability limits are set from 5 sample chapters per reader level and language written for that level and 5 written for the next level up (for expert, 5 written over-dense on purpose); where fewer than 5 harder chapters score 2 or less, harder ones are written until 5 do; where fewer than 5 at-level chapters score 4 or more, more are written until 5 do: 90% of chapters scored 4+ pass, 90% scored 2 or less fail | owner 2026-12-22 (four answers; the at-level rule mirrors the fourth); KICKOFF §3 Content validator | yes |
| R44 Plan-allowance credits returned after a failure never expire, like pack credits | owner 2026-12-22 | yes |
| R45 Up to 3 free previews a month per account; the paid book keeps the previewed contents and chapter 1 | owner 2026-12-22 | yes |
| R46 "How much did you learn": a checklist of each chapter's key points the reader ticks off, at the end of each chapter; not in picture books | owner 2026-12-22; KICKOFF §6 Form inputs | yes |
| R47 One "rewrite with AI" acts on one chapter, or its tips, worksheet or QnA, with the user's instructions | owner 2026-12-22 | yes |
| R48 Account deletion: the user is shown their unspent credits and confirms giving them up; an active plan and every mandate registered for it are cancelled at once, and a plan payment confirmed after the deletion is refunded (feature-09 Q15, Q16; SIGN-OFF.md X10); an order or fix still running ends by its own rules (F3, F10) before everything is deleted; no delivered book is refunded because of a deletion | owner 2026-12-22 (three answers); R14 | yes |
| R49 A failing part is regenerated up to 2 times within an attempt; still failing, the attempt fails and counts as one of the 3 retries | owner 2026-12-22 | yes |
| R50 A failed fix returns only the credits of rewrites whose own 7-day window is still open | owner 2026-12-22 | yes |
| R51 A course / workbook order may name a curriculum: CBSE, class 9 to 12, a subject with a published list and one or more of its units; optional, offered for no other type | owner-delegated 2026-12-30: recommended option (`p2-q3`); `prototypes/book-quality-review/README.md` I3, I4; feature-02 D5, D6; https://cbseacademic.nic.in/curriculum_2026.html | delegated |
| R52 A curriculum book's contents name the topics each section teaches; every required chosen topic is covered and nothing outside the chosen topics or their excluded items is taught, checked before and after writing | owner-delegated 2026-12-30: recommended option (`p2-q3`); `prototypes/book-quality-review/README.md` I3, I4; feature-03 D9; feature-04 D19 | delegated |
| R53 Syllabus lists (one or more sources, the board's syllabus first, each curriculum value citing its own; academic year; versioned, list ids kept) and region sheets (each value with its source) are kept by the admin; none is made by an AI at order time; an out-of-date list is offered only with the user's confirmation | owner-delegated 2026-12-30: recommended option (`p2-q3`); `prototypes/book-quality-review/README.md` I3; feature-02 D7 | delegated |
| R54 Every book follows its region, the account's billing country (India until one is set), for units, mains values, currency and examples; a value from another region is a judge entry, a curriculum's own value winning | owner-delegated 2026-12-30: recommended option (`p2-q3`); `prototypes/book-quality-review/README.md` I5; feature-02 D8; feature-04 D20 | delegated |
| R55 The form shows before paying how many pages a chosen syllabus needs, and refuses fewer | owner-delegated 2026-12-30: recommended option (`p2-q3`); `prototypes/book-quality-review/README.md` I3; feature-02 D9 | delegated |

## Owner answers in the feature files

The interviews of the twelve feature cards (`p2-02` to `p2-13`) and their fix cards recorded 177 more answers. To keep
this file within 300 lines they are in two files, one row per answer, each with the SPEC.md flows, NFRs, constraints
and requirements it changes: [ANSWERS-F01-F06.md](ANSWERS-F01-F06.md) and [ANSWERS-F07-F12.md](ANSWERS-F07-F12.md). `p2-20` brought SPEC.md's
flows, NFRs and constraints in line with them. "Delegated" answers were taken on the owner's behalf; the owner kept all of them on 2026-12-23, and settled the conflicts between answers: [SIGN-OFF.md](SIGN-OFF.md).

| Feature file | Owner's own answers | Delegated (kept 2026-12-23) | Where |
|---|---|---|---|
| [feature-01-accounts.md](features/feature-01-accounts.md) | 12 | 3 | [ANSWERS-F01-F06.md](ANSWERS-F01-F06.md#feature-01--accounts) |
| [feature-02-order.md](features/feature-02-order.md) | 9 | 2 | [ANSWERS-F01-F06.md](ANSWERS-F01-F06.md#feature-02--order) |
| [feature-03-generation.md](features/feature-03-generation.md) | 8 | 1 | [ANSWERS-F01-F06.md](ANSWERS-F01-F06.md#feature-03--generation) |
| [feature-04-validator.md](features/feature-04-validator.md) | 4 | 5 | [ANSWERS-F01-F06.md](ANSWERS-F01-F06.md#feature-04--validator) |
| [feature-05-book-types.md](features/feature-05-book-types.md) | 12 | 9 | [ANSWERS-F01-F06.md](ANSWERS-F01-F06.md#feature-05--book-types) |
| [feature-06-images.md](features/feature-06-images.md) | 18 | 3 | [ANSWERS-F01-F06.md](ANSWERS-F01-F06.md#feature-06--images) |
| [feature-07-editor.md](features/feature-07-editor.md) | 11 | 2 | [ANSWERS-F07-F12.md](ANSWERS-F07-F12.md#feature-07--editor) |
| [feature-08-library.md](features/feature-08-library.md) | 16 | 5 | [ANSWERS-F07-F12.md](ANSWERS-F07-F12.md#feature-08--library) |
| [feature-09-payments.md](features/feature-09-payments.md) | 11 | 5 | [ANSWERS-F07-F12.md](ANSWERS-F07-F12.md#feature-09--payments) |
| [feature-10-fixes-refunds.md](features/feature-10-fixes-refunds.md) | 12 | 1 | [ANSWERS-F07-F12.md](ANSWERS-F07-F12.md#feature-10--fixes-and-refunds) |
| [feature-11-admin.md](features/feature-11-admin.md) | 11 | 5 | [ANSWERS-F07-F12.md](ANSWERS-F07-F12.md#feature-11--admin) |
| [feature-12-languages.md](features/feature-12-languages.md) | 10 | 2 | [ANSWERS-F07-F12.md](ANSWERS-F07-F12.md#feature-12--languages) |
| Total | 134 | 43 | |
