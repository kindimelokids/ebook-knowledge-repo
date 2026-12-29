# Owner answers — feature files 01 to 06

> Every answer recorded on the cards of feature files 01 to 06 (`p2-02` to `p2-07` and their fix cards), with what it
> changes in [SPEC.md](SPEC.md). Carried in by `p2-15`; files 07 to 12 are in [ANSWERS-F07-F12.md](ANSWERS-F07-F12.md).
> Last updated: 2026-12-23 by s-Prashants-MacBook-Pro-fad310b9 (`p2-20`: the owner kept every delegated answer)

## INDEX
1. [How to read the tables](#how-to-read-the-tables) — read first
2. [Feature 01 — accounts](#feature-01--accounts)
3. [Feature 02 — order](#feature-02--order)
4. [Feature 03 — generation](#feature-03--generation)
5. [Feature 04 — validator](#feature-04--validator)
6. [Feature 05 — book types](#feature-05--book-types)
7. [Feature 06 — images](#feature-06--images)

## How to read the tables

- **Id** is the answer's id in the feature file's Open questions table, where the full question, the options and
  the criteria it settles are.
- **By:** "owner" means the owner picked it in the card's interview, on 2026-12-22 unless another date is given.
  "owner 2026-12-23 (delegated, kept)" was "owner-delegated 2026-12-22: recommended option": the card's writer took the recommended option
  under the owner's instruction of 2026-12-22, repeated on 2026-12-23. The options weighed and the reason are on the
  card's handoff log. At the sign-off on 2026-12-23 the owner kept every one as their own ([SIGN-OFF.md](SIGN-OFF.md) §1).
- **Changes in SPEC.md** names each flow (F), NFR (N), constraint (C) or requirement (R) the answer adds to or
  narrows. "—" means it refines the feature file only. `p2-20` brought SPEC.md in line with every answer
  ([SIGN-OFF.md](SIGN-OFF.md) §3).

## Feature 01 — accounts

[feature-01-accounts.md](features/feature-01-accounts.md); card `p2-02-feature-01-accounts`.

| Id | Answer | By | Changes in SPEC.md |
|---|---|---|---|
| Q1 | A renewal debit already announced when the user deletes the account is not taken; if it is taken anyway, it is refunded in full at once | owner | F1 failure modes, R48 |
| Q2 | This month's plan fee is not refunded at deletion; the allowance left is shown with the unspent credits and given up | owner | F1 failure modes, R48 |
| Q3 | Credits returned after the deletion request by work that fails are given up, and the deletion screen says so first; per-book money refunds are still issued | owner | F1 failure modes, R48 |
| Q4 | Between confirming and the deletion, the account is read-only: sign in, watch running work, download, cancel the deletion | owner | F1 failure modes |
| Q5 | One account per verified email across Google, email link and email and password; a phone-code account is its own | owner | F1 steps, R26 |
| Q6 | An email-and-password sign-up is verified by link first: no sign-in and no sign-up credits until then | owner | F1 steps, R15 |
| Q7 | Phone code 10 minutes; email links 1 hour, single use; 5 wrong tries in a row pause that method 15 minutes; passwords of 8 characters or more | owner | F1 failure modes |
| Q8 | Phone codes for any country | owner | F1 steps, R26 |
| Q9 | Deletion asks for a fresh sign-in if the last one was over 10 minutes ago | owner | F1 failure modes |
| Q10 | When the deletion is done, a final email (SMS for a phone-only account) in the user's language; then the address is not kept | owner | F1 failure modes, R14 (see [SIGN-OFF.md](SIGN-OFF.md) §2, X10) |
| Q11 | Before a language is picked, screens use the browser's language if it is one of the nine, else English | owner | F1 step 2, F12, R5 |
| Q12 | A phone-only account gets SMS wherever other accounts get email | owner 2026-12-23 | F1, F3 and F7 notices (R17) |
| D1 | A waiting email-and-password sign-up is voided when the address gets an account another way | owner 2026-12-23 (delegated, kept) | — |
| D2 | The deletion screen and the final message say that an announced debit taken anyway will be refunded | owner 2026-12-23 (delegated, kept) | F1 failure modes, R40, R48 |
| D3 | A sign-up gets the sign-up credit amount set when the account becomes usable | owner 2026-12-23 (delegated, kept) | F1 step 3, R15 |

## Feature 02 — order

[feature-02-order.md](features/feature-02-order.md); card `p2-03-feature-02-order`.

| Id | Answer | By | Changes in SPEC.md |
|---|---|---|---|
| Q1 | The paid book keeps the previewed contents and chapter 1; page fitting changes only other chapters; a previewed part is regenerated only if it fails the validator itself, and the user is told which and why | owner | F2 step 4, F4, F5, R45 (see [SIGN-OFF.md](SIGN-OFF.md) §2, X9) |
| Q2 | Any change to the order after a preview drops the preview; the user is told before paying; the preview taken still counts toward the 3 | owner | F2 step 4, R45 |
| Q3 | A preview shows "taking longer" after 5 minutes; one that fails or is not done at 30 minutes ends and does not count | owner | F2 step 4, N2, N4 |
| Q4 | The "how much did you learn" checklist is not offered for picture books, and is dropped if the user switches to that type | owner | F2 step 2, R46 |
| Q5 | The per-book price is set by the admin per tier and page range; extras and language do not change it | owner | F2 step 3, F11, R7 |
| Q6 | A price the user saw holds while the order is open and unchanged; otherwise the current price is shown again before paying | owner | F2 step 3, F11, R7 |
| Q7 | "3 free previews a month" is the calendar month, India time | owner | F2 step 4, R45 |
| Q8 | The preview's chapter 1 includes its extras, and the paid book keeps them | owner 2026-12-23 | F2 step 4, R45 |
| Q9 | The preview's chapter 1 includes its images at the tier's quality, and the paid book keeps them | owner 2026-12-23 | F2 step 4, R45, N1, N2 |
| D1 | Ticking the sensitive box, or confirming the book is not sensitive, after a preview keeps the preview | owner 2026-12-23 (delegated, kept) | F2 step 4, R24, N7 |
| D2 | A preview counts toward the 3 from when it is asked for; one that fails is given back | owner 2026-12-23 (delegated, kept) | F2 step 4, R45 |

## Feature 03 — generation

[feature-03-generation.md](features/feature-03-generation.md); cards `p2-04-feature-03-generation` and its `.f1`.

| Id | Answer | By | Changes in SPEC.md |
|---|---|---|---|
| Q1 | A paid order cannot be cancelled; it runs to delivery or to the automatic refund | owner | F3 steps |
| Q2 | A finally failed order leaves no book in the library | owner | F3 failure modes, F8 |
| Q3 | A per-book refund is the full amount paid; the owner bears the provider's kept fee and GST | owner | F3 failure modes, R32, R40 |
| Q4 | A previewed chapter 1 that fails the validator in the full book is regenerated (R49), and the ready notice says it differs from the preview | owner | F3 failure modes, R45 (see [SIGN-OFF.md](SIGN-OFF.md) §2, X9) |
| Q5 | The progress page shows named stages (contents, chapters k of n, images k of m, checking, making files, ready) | owner | F3 steps, R17 |
| Q6 | A retry shows on the progress page as "attempt k of 4", with no reason | owner | F3 steps, R32 |
| Q7 | A change on the progress page shows within 10 seconds, without reloading | owner | F3 steps, R17 |
| Q8 | Every F3 notice (ready, delayed, could not be made) is sent within 1 minute of its event | owner 2026-12-23 | F3 steps, R17 |
| Q9 | An attempt still running when the order ends refunded (attempt 4 failed, or the 24-hour mark passed) is stopped at that moment, and no new one starts | owner 2026-12-23 (delegated, kept) | F3 failure modes, N4 |

## Feature 04 — validator

[feature-04-validator.md](features/feature-04-validator.md); cards `p2-05-feature-04-validator` and its `.f1`, `.f1.f1`.

| Id | Answer | By | Changes in SPEC.md |
|---|---|---|---|
| Q1 | The AI judge's pass mark is 4 or more out of 5 for each chapter on accuracy, repetition and topic fit, as on simplicity | owner | F4 steps, N6, R31 |
| Q2 | The free preview passes the free checks and the AI judge before it is shown; the paid book never regenerates the previewed parts, and a repetition with a later chapter is fixed in the later chapter; a preview that still fails is not shown and not counted | owner | F2 step 4, F4, R45 (see [SIGN-OFF.md](SIGN-OFF.md) §2, X9) |
| Q3 | The disclaimer page carries the admin's wording for each kind (medical, legal, financial) found; a ticked book where none was found carries all three | owner | F4, C6, R13, F11 |
| Q4 | R43's calibration stops at 20 at-level and 20 harder chapters per pair; a pair still short of 5 has no free readability check, and the AI judge alone checks it | owner | Left to Phase 4 (readability limits), R43 |
| D1 | In a rewrite with AI or a one-chapter fix, a check failing only on a part not rewritten is a warning; narrowed by D4 | owner 2026-12-23 (delegated, kept) | F7, F10, N6, R28 |
| D2 | A disclaimer page keeps the wording in force when the book was ordered; an admin's change reaches only later orders | owner 2026-12-23 (delegated, kept) | F11 success, R13 |
| D3 | In the paid book, the AI judge does not judge the previewed parts again; the free checks still run on them | owner 2026-12-23 (delegated, kept) | F2 step 4, F4, R45 |
| D4 | In a rewrite with AI or a one-chapter fix, the page count and characters that cannot be shown decide the result on every page; a template difference on a page not rewritten is a warning | owner 2026-12-23 (delegated, kept) | F7, F10, N5 (see [SIGN-OFF.md](SIGN-OFF.md) §2) |
| D5 | "The previewed parts are never regenerated" governs only the version made for the order; later rewrites, fixes and edits treat them like any part | owner 2026-12-23 (delegated, kept) | F2 step 4, F10, R45 |

## Feature 05 — book types

[feature-05-book-types.md](features/feature-05-book-types.md); card `p2-06-feature-05-book-types`.

| Id | Answer | By | Changes in SPEC.md |
|---|---|---|---|
| Q1 | Course / workbook: each chapter has an opener page, numbered sections with image places and Tip / Key point boxes, a summary, then the extras | owner | F5 steps, glossary "Book type" |
| Q2 | Reference / case book: one page per case, with the seven parts in the same places | owner | F5 steps |
| Q3 | How-to / guide: each chapter has the goal, what you need, numbered steps, common mistakes and how to check | owner | F5 steps |
| Q4 | Picture book: one picture and 1 to 3 sentences per page, in titled parts | owner | F5 steps |
| Q5 | A case book on a non-medical topic uses the same seven places with neutral names | owner | F5 steps (widens KICKOFF §3's seven medical parts) |
| Q6 | A picture book's extras come once, at the end of the book | owner | F2 step 2, R2 |
| Q7 | Extras come in the order tips, worksheet, MCQs, QnA, checklist; every answer is in one answer key at the back | owner | F5 steps, R33 |
| Q8 | Every book has a title page and a copyright page | owner | F5 steps |
| Q9 | The disclaimer page, when there is one, comes right after the copyright page | owner | F5 steps, C6 |
| Q10 | Every chapter starts on a new page; no blank page is ever added | owner | F5 steps, N3 (see [SIGN-OFF.md](SIGN-OFF.md) §2) |
| Q11 | The required image places (cover, course chapter opener, case photo, picture-book page) are filled in every tier; the optional ones up to the tier's image count | owner | F6, R6, N1, Left to Phase 4 (image counts) |
| Q12 | Each book type has one fixed theme | owner | N5, glossary |
| D1 | The back cover holds the title, a short description written with the book, and the author, with the barcode area clear | owner 2026-12-23 (delegated, kept) | F5 steps (see [SIGN-OFF.md](SIGN-OFF.md) §2) |
| D2 | A case book groups its cases into chapters by category, with the extras after each chapter | owner 2026-12-23 (delegated, kept) | F5 steps |
| D3 | Text the user saved past an overflow warning makes its place grow (a taller box, or the page continuing onto the next); nothing is shrunk or cut | owner 2026-12-23 (delegated, kept) | F7 failure modes (R28 unchanged) |
| D4 | Each chapter has 3 tips, 1 worksheet, 5 MCQs, 3 QnA and 4 checklist statements | owner 2026-12-23 (delegated, kept) | F2 step 2, R2 |
| D5 | Page size: A4 for course and case books, 6 × 9 in for how-to, 8.5 × 8.5 in for picture books; IngramSpark's support for A4 and 8.5 × 8.5 is `UNVERIFIED` | owner 2026-12-23 (delegated, kept) | F5 steps, a new R-id, Left to Phase 4 |
| D6 | Whether a case book gets the medical headings is decided by the order-time topic check, and kept for every version | owner 2026-12-23 (delegated, kept) | F2, glossary "Topic check" |
| D7 | Only section and step images carry captions | owner 2026-12-23 (delegated, kept) | F6 |
| D8 | The copyright page carries ©, the year, the author and the title, and nothing about the app | owner 2026-12-23 (delegated, kept) | F5 steps, R21 |
| D9 | A case book's contents page lists every case | owner 2026-12-23 (delegated, kept) | F5 steps |

## Feature 06 — images

[feature-06-images.md](features/feature-06-images.md); cards `p2-07-feature-06-images` and its `.f1`.

| Id | Answer | By | Changes in SPEC.md |
|---|---|---|---|
| O1 | The order form offers preset image styles, each with a sample, and a default per book type | owner | F2 step 1, glossary, a new R-id |
| O2 | The user attaches each upload to a chapter or the cover; it takes that chapter's next image place | owner | F2 step 2, a new R-id |
| O3 | Uploads count within the tier's image count; each replaces one AI image | owner | F2 failure modes, R6 |
| O4 | An editor swap may use an upload (restyled) or a new AI image from the user's description, each for credits; a "keep original" upload is free | owner | F7 steps, C5, F11 (its price) |
| O5 | The AI judge checks each AI image for refused content, fit to place and caption, stray text and broken figures | owner | F4 steps, R10 |
| O6 | In a picture book each main character has one reference picture, used in every image it appears in | owner | F6 steps, a new R-id |
| O7 | An upload under 300 DPI at its printed size gets a warning, and the user decides; nothing is refused | owner | F2, F6 |
| O8 | A rewrite with AI leaves the chapter's images as they were | owner | F6 trigger, R47 |
| O9 | AI images carry no lettering; words go in captions, in the book's language | owner | F6, F12 |
| O10 | The user ticks that they own or may use each upload; it is recorded with the book | owner | F2, a new R-id |
| O11 | A paid swap follows the rewrite's rules: 5 minutes, "taking longer", up to 3 more attempts, credits back | owner | F7 failure modes, R38, R42, N2, N4 |
| O12 | Uploads are JPEG, PNG, WebP or HEIC, up to 20 MB each | owner | F6 failure modes |
| O13 | 4 to 6 preset styles at launch, designed in Phase 3; the admin may add or retire one, and a retired one stays on its books | owner | F11 steps |
| O14 | The AI judge checks a restyled upload for refused content and broken figures or faces; carried-over lettering is allowed | owner 2026-12-23 | F4 steps |
| O15 | A restyled upload still failing in an order or fix goes in as "keep original", the user is told, and the book is delivered | owner 2026-12-23 | F6 failure modes |
| O16 | With no chapters yet, the user picks from the free preview's contents, else describes the place in a few words; it can be moved later, free | owner 2026-12-23 | F2 step 2, F7 |
| O17 | More uploads in a chapter than its image places: the extras go to the nearest chapter with a free place, and the user is told | owner 2026-12-23 | F2 step 2 |
| O18 | Moving an upload onto a place holding an AI image makes the two trade places, free | owner 2026-12-23 | F7 steps |
| O19 | When an upload's place is unknown at payment, the low-resolution warning measures it against the template's largest image place | owner 2026-12-23 (delegated, kept) | F2, F6 |
| O20 | A few-words upload fitting several chapters goes to the first; fitting none, to the first chapter with a free place; the user is told where | owner 2026-12-23 (delegated, kept) | F2 step 2 |
| O21 | When a book's image model is retired by its provider, the next paid swap or fix remakes all its AI images and restyled uploads with the tier's current model; the user is told before a paid swap and may cancel free | owner 2026-12-23 (delegated, kept) | C4, F6, F7, F10 (see [SIGN-OFF.md](SIGN-OFF.md) §2) |
