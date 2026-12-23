# Owner answers — feature files 07 to 12

> Every answer recorded on the cards of feature files 07 to 12 (`p2-08` to `p2-13` and their fix cards), with what it
> changes in [SPEC.md](SPEC.md). Carried in by `p2-15`; files 01 to 06, and how to read the tables, are in
> [ANSWERS-F01-F06.md](ANSWERS-F01-F06.md#how-to-read-the-tables).
> Last updated: 2026-12-23 by s-Prashants-MacBook-Pro-fad310b9 (`p2-20`: the owner kept every delegated answer)

## INDEX
1. [Feature 07 — editor](#feature-07--editor)
2. [Feature 08 — library](#feature-08--library)
3. [Feature 09 — payments](#feature-09--payments)
4. [Feature 10 — fixes and refunds](#feature-10--fixes-and-refunds)
5. [Feature 11 — admin](#feature-11--admin)
6. [Feature 12 — languages](#feature-12--languages)

"owner" is an answer the owner picked, on 2026-12-22 unless dated; "owner 2026-12-23 (delegated, kept)" is an
"owner-delegated 2026-12-22: recommended option" the owner kept as their own on 2026-12-23 ([SIGN-OFF.md](SIGN-OFF.md) §1). "—" changes nothing in SPEC.md.

## Feature 07 — editor

[feature-07-editor.md](features/feature-07-editor.md); cards `p2-08-feature-07-editor`, its `.f1` and `.f1.f1`.

| Id | Answer | By | Changes in SPEC.md |
|---|---|---|---|
| Q1 | A chapter rewrite with AI also remakes that chapter's MCQs and checklist, at no extra cost; tips, worksheet and QnA stay | owner | F7 steps, R47 |
| Q2 | The user may edit MCQs (question, options, marked answer) and checklist statements by hand | owner | F7 steps, C5 |
| Q3 | An image may be swapped for the user's upload (restyled for credits, or "keep original" free) or a new AI image from their description, for credits | owner | F7 steps, F6, C5 |
| Q4 | The user may edit while a rewrite runs; the rewrite ends as its own version, made from the version it started on | owner | F7 steps |
| Q5 | A paid image swap that fails follows the rewrite's rules: up to 3 more attempts, 5 minutes, credits back | owner | F7 failure modes, R38, R42, N2, N4 |
| Q6 | Unsaved edits are kept as a draft per version until saved or discarded | owner | F7 steps |
| Q7 | Title, subtitle and author are capped at what the fixed cover fits | owner | F7 failure modes, N5 |
| Q8 | A user away from the app is told by in-app notice and email when a paid AI action ends or its credits return | owner | F7 steps (like R17) |
| Q9 | A paid image swap's result is saved at once as its own version | owner | F7 success |
| Q10 | The front cover's image may be swapped like any image; the cover layout stays fixed | owner | F7 steps, C5 |
| Q11 | A "check with AI" report is kept with the version it checked | owner | F7 steps, R29 |
| Q12 | A free "keep original" swap joins the user's unsaved edits and is saved with them | owner 2026-12-23 (delegated, kept) | F7 steps |
| Q13 | In a rewrite, only the rewritten part is judged and may be regenerated; a check failing elsewhere is a warning (feature-04 D1, D4) | owner 2026-12-23 (delegated, kept) | F7 steps, N6 (see [SIGN-OFF.md](SIGN-OFF.md) §2) |

## Feature 08 — library

[feature-08-library.md](features/feature-08-library.md); cards `p2-09-feature-08-library` and its `.f1`.

| Id | Answer | By | Changes in SPEC.md |
|---|---|---|---|
| Q1 | Print-ready is an interior PDF plus a separate wrap-cover PDF (back, spine, front) sized to the page count: four files per version | owner | Scope, R9, F3 step 4, F7 success, F8, glossary "Version" |
| Q2 | The print files meet both KDP's and IngramSpark's file rules | owner | R9, glossary "print-ready PDF" |
| Q3 | A book refunded as unfixable stays in My Library, every version downloadable, marked "refunded" | owner | F8, F10, R12 |
| Q4 | A user may delete a whole book, never a single version, after confirming it cannot be undone | owner | F8, Users and roles, R14 |
| Q5 | My Library also lists orders being made, refunded failed orders (nothing to download) and free previews (screen PDF only) | owner | F8 steps |
| Q6 | A file that cannot be served is made again within 5 minutes, up to 3 more attempts; then the user is told and the admin view lists it | owner | F8 failure modes, F11 |
| Q7 | No file mentions the app: no watermark, logo, "made with" line or copy protection | owner | R21 |
| Q8 | Deleting a book while a fix, rewrite or check with AI runs is refused until it ends | owner | F8 failure modes |
| Q9 | Only the signed-in owner of the book starts a download; its link expires | owner | F8 steps |
| Q10 | An order still being made cannot be deleted until delivered or refunded | owner | F8 failure modes |
| Q11 | Deleting a delivered book returns nothing, and its open fix windows end | owner | F8, R48 |
| Q12 | A download link lasts 15 minutes | owner | F8 steps |
| Q13 | A remade file ends, ready or reported, within 30 minutes of the request | owner | F8, N4 |
| Q14 | The wrap cover's spine follows the printer the user picks at download (KDP or IngramSpark), colour on white paper | owner | F8 steps |
| Q15 | Print files are for colour printing only | owner | F8, Scope |
| Q16 | The admin may download any user's version files from the admin view, with the same 15-minute links | owner | F11, R23 |
| D1 | The spine carries the title and author when the print interior has 80 pages or more, nothing below 80 | owner 2026-12-23 (delegated, kept) | F5, F8 |
| D2 | Downloads are free and unlimited | owner 2026-12-23 (delegated, kept) | F8 |
| D3 | The print interior has the screen PDF's page count: a title page in the front cover's place, a blank page in the back cover's; the covers are only on the wrap | owner 2026-12-23 (delegated, kept) | N3, F5 (see [SIGN-OFF.md](SIGN-OFF.md) §2) |
| D4 | After "not available yet", a later download request starts the remake again | owner 2026-12-23 (delegated, kept) | F8 failure modes |
| D5 | Each version shows when it was made and what made it (order, edit, rewrite with AI, fix) | owner 2026-12-23 (delegated, kept) | F8 steps |

## Feature 09 — payments

[feature-09-payments.md](features/feature-09-payments.md); cards `p2-10-feature-09-payments`, its `.f1`, `.f2` and `.f2.f1`.

| Id | Answer | By | Changes in SPEC.md |
|---|---|---|---|
| Q1 | The plan's allowance is spent before credits that never expire | owner | F9 steps, R22 |
| Q2 | A user may cancel the plan: no more debits, mandate cancelled, allowance usable to the end of the paid month, nothing refunded | owner | F9 steps, C7 |
| Q3 | A paused plan stays paused until paid or cancelled; when paid, a new month starts that day | owner | F9 failure modes, R37 |
| Q4 | There is one monthly plan | owner | F11 ("plans" becomes "the plan"), R7 |
| Q5 | The billing country (India or not), picked once, sets rupees or dollars for every payment; only the admin can change it | owner | F9 steps, F11, R8 |
| Q6 | The admin sets every price in rupees and in dollars separately | owner | F11 steps, R8 |
| Q7 | A change to the plan's price or allowance: current subscribers keep their terms until they cancel | owner | F11 success |
| Q8 | A payment confirmed late shows as pending, applies when confirmed, and the user is told; a second payment for the same thing is refunded in full | owner | F9 failure modes |
| Q9 | Visitors see prices in both currencies; a signed-in user is asked the billing country the first time a price is shown | owner | F9 steps, R8 |
| Q10 | A cancelled plan may have its cancellation undone before its end date, with no payment | owner | F9 steps |
| Q11 | A failed renewal debit is retried once a day for up to 3 days; then the plan waits for the user | owner | F9 failure modes, R37 |
| Q12 | While a payment is pending the user may pay again; the first confirmed applies, any later one is refunded in full | owner 2026-12-23 (delegated, kept) | F9 failure modes |
| Q13 | Every plan is registered with extra authentication, and the app tells every plan user 24 hours before each debit, with how to cancel | owner 2026-12-23 (delegated, kept) | C7 |
| Q14 | A payment that ends unconfirmed after another for the same purchase applied takes nothing; the user is told the purchase is already paid | owner 2026-12-23 (delegated, kept) | F9 failure modes |
| Q15 | A plan keeps only the mandate of the payment that applied; every other mandate is cancelled at once | owner 2026-12-23 (delegated, kept) | F9, C7, F1 and R48 (every mandate cancelled at deletion) |
| Q16 | A plan payment confirmed after the user cancelled the plan or deleted the account is refunded in full and its mandate cancelled | owner 2026-12-23 (delegated, kept) | F9, F1 failure modes, R48 (see [SIGN-OFF.md](SIGN-OFF.md) §2, X10) |

## Feature 10 — fixes and refunds

[feature-10-fixes-refunds.md](features/feature-10-fixes-refunds.md); cards `p2-11-feature-10-fixes-refunds` and its `.f1`.

| Id | Answer | By | Changes in SPEC.md |
|---|---|---|---|
| O1 | A rewrite's fix window covers only the part rewritten: the chapter text, or its tips, worksheet or QnA | owner | F10 steps, R41, glossary "Fix" |
| O2 | R50's "window still open" is judged at the fix request | owner | R50 |
| O3 | A fix succeeds when its version passes the validator; the complaint guides it but is not judged | owner | F10 success |
| O4 | Up to 3 fix requests per window, one at a time | owner | F10 steps |
| O5 | A fix leaves text the user edited untouched unless the request names that part | owner | F10 steps, F7 |
| O6 | "7 days" is exactly 168 hours from delivery, or from the rewritten version | owner | F10 steps, R12, R41 |
| O7 | A book refunded as unfixable stays in My Library, downloadable and editable | owner | F10 failure modes, F8 |
| O8 | A failed whole-book fix returns the book's price only, not rewrite credits | owner | F10 failure modes, R41 |
| O9 | A fix never opens or extends a window | owner | F10 steps |
| O10 | An admin-triggered fix after the windows that fails returns nothing automatically; the admin decides | owner | F10, F11 (see [SIGN-OFF.md](SIGN-OFF.md) §2) |
| O11 | A book refund closes every fix window on the book, rewrites' included | owner | F10 failure modes |
| O12 | Returning a rewrite's credits closes that rewrite's window; other windows stay | owner | F10, R50 |
| D1 | Parts a fix may not touch are not judged by the content checks; the whole-book checks apply to the whole version; an untouched part's failed free check is a warning | owner 2026-12-23 (delegated, kept) | F10, F4 (see [SIGN-OFF.md](SIGN-OFF.md) §2) |

## Feature 11 — admin

[feature-11-admin.md](features/feature-11-admin.md); cards `p2-12-feature-11-admin` and its `.f1`. Ids are the file's numbers.

| Id | Answer | By | Changes in SPEC.md |
|---|---|---|---|
| 1 | An admin refund outside F10 returns exactly one book's cost, at any time; the user keeps the book | owner | F11 steps, R23 |
| 2 | A failed admin-triggered fix, even after the book's 7 days, follows F10: what was paid returns | owner | F11, F10 (see [SIGN-OFF.md](SIGN-OFF.md) §2) |
| 3 | Credits the admin grants never expire; the user is told the amount and the admin's note | owner | F11 steps, R22 |
| 4 | A change to the plan's price or allowance applies to new subscriptions only | owner | F11 success |
| 5 | The admin sets each topic's disclaimer wording in each of the nine languages; never translated | owner | F11, R13 (see [SIGN-OFF.md](SIGN-OFF.md) §2) |
| 6 | The admin sets every price in rupees and in dollars, separately | owner | F11 steps, R8 |
| 7 | The admin's own orders, rewrites and checks are free, with no preview limit; their cost is recorded | owner | F11 steps |
| 8 | An R36 finding in a book confirmed not sensitive is shown to the admin only; no action is offered | owner | F11, R36 |
| 9 | A book's cost in the admin view is every AI, image and rendering cost tied to it, per item and totalled, next to what was paid | owner | F11 steps |
| 10 | A per-book payment the provider can no longer refund is returned as credits, and the user is told why | owner | F11 failure modes, R40 |
| 11 | The admin may open any version of any user's book and download its files, read-only | owner | F11 steps, R23 |
| 12 | Every price is greater than zero | owner 2026-12-23 (delegated, kept) | F11 failure modes |
| 13 | A refunded book's own fix requests are refused (feature-10 O7, O11); the admin may still fix it, and a failed fix of it returns nothing | owner 2026-12-23 (delegated, kept) | F11, F10 |
| 14 | A book keeps the disclaimer wording of its order date in every later version | owner 2026-12-23 (delegated, kept) | F11 success, R13 |
| 15 | The admin returning a rewrite's credits closes that rewrite's fix window | owner 2026-12-23 (delegated, kept) | F11, F10, R50 |
| 16 | The admin may not refund or return credits while a run that may pay the same thing back is still going | owner 2026-12-23 (delegated, kept) | F11 failure modes |

## Feature 12 — languages

[feature-12-languages.md](features/feature-12-languages.md); card `p2-13-feature-12-languages`. Ids are the file's numbers.

| Id | Answer | By | Changes in SPEC.md |
|---|---|---|---|
| 1 | Urdu books are fully right to left: text, mirrored layout and page order; bound on the right; the EPUB turns right to left | owner | F12, R4 |
| 2 | A user's edit holding characters the book's language cannot show cannot be saved; the editor names them | owner | F7 failure modes, F12, R28 (narrowed) |
| 3 | Books in the eight Indian languages write technical terms in their script, English optionally in brackets; a whole English sentence fails the free checks | owner | F4, F12 |
| 4 | Digits 0 to 9 in every language, in books and on screens | owner | F12 |
| 5 | A visitor's language is the browser's if one of the nine, else English; a switcher on every page; the choice carries into sign-up | owner | F1, F12, R5 |
| 6 | Disclaimer wording: the admin writes it once, the app translates it into the other eight, and the admin approves or edits each before use | owner | F11, R13, N7 (see [SIGN-OFF.md](SIGN-OFF.md) §2) |
| 7 | One fluent reader per language reads every screen and email and signs off before launch | owner | R5 |
| 8 | A book's price does not depend on its language | owner | F2, R7 |
| 9 | Urdu books use the Nastaliq style | owner | F12 |
| 10 | N1's ₹10 for a 50-page Basic book holds in each of the nine languages, measured in each in Phase 4 | owner | N1, R34 |
| 11 | English as a book's subject (code, quotations, English lessons) is allowed when set apart as example, quotation or code | owner 2026-12-23 (delegated, kept) | F4 |
| 12 | Every topic's disclaimer wording is approved in all nine languages before the app opens to users | owner 2026-12-23 (delegated, kept) | R13, N7, F11 |
