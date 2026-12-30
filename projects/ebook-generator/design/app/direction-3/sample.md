# Sample sheet: the one set of facts every money, admin and order screen uses

## INDEX
1. [How to read this](#how-to-read-this)
2. [Accounts and balances](#accounts-and-balances)
3. [Prices, packs and plan](#prices-packs-and-plan)
4. [Books](#books) - owner, type, tier, language, pages, topic, status, payment
5. [Versions](#versions) - every version of every book, with its kind and date
6. [Fixes and order attempts](#fixes-and-order-attempts) - who asked, what it covers, each attempt, the result
7. [Payments, refunds and credit movements](#payments-refunds-and-credit-movements) - the full ledger, 27 rows
8. [Overdue and other counts](#overdue-and-other-counts) - the overdue list with its attempt numbers
9. [Later moments](#later-moments) - the states drawn after 09:45
10. [Where each figure is drawn, and the agreement check](#where-each-figure-is-drawn-and-the-agreement-check)

## How to read this

The sample world is the app at 18 Dec, 09:45. Every figure, date, name and status on B01 to B20 and A10 to A12 (and the sample parts of A05, A11 and A18) is taken from the tables below; a screen state that shows a later moment says so in [Later moments](#later-moments). The prices and rates are illustrative, not decided (UNVERIFIED as real prices; the admin sets them, `specs/features/feature-11-admin.md` AC7).

Balances are stated facts, not sums. The ledger below is the sample's own record from 16 Nov, so it does not hold the sign-up credits of the two older accounts (10 Oct, 2 Nov). Within that record the phone account's three credit rows add to its 90, and Ravi's allowance rows (100 added, 42 spent, 58 removed) leave his allowance at 0. Asha's rows are not asked to add to her 12 + 40: with the allowance spent first (f09 AC16), her orders of 9 and 10 Dec would use up a 100-credit month, so her stated allowance of 12 is a sample figure, not a derived one (UNVERIFIED as a closed ledger). Currency: every account bills in rupees; dollar prices appear only on the price pages.

`agree.py`, in this folder, reads this sheet and the rendered HTML and tests every row of the last table. Run `python3 -I agree.py` from this folder.

## Accounts and balances

| Account | Created | App language | Plan | Allowance | Credits | Total | Books |
| --- | --- | --- | --- | --- | --- | --- | --- |
| asha@example.com | 10 Oct | Hindi | active since 28 Nov, renews 28 Dec | 12 | 40 | 52 | 6 |
| ravi@example.net | 2 Nov | English | paused since 16 Dec (renewal failed 16 Dec, retry failed 17 Dec) | 0 | 14 | 14 | 1 |
| +91 91234 56789 | 6 Dec | Tamil | none | 0 | 90 | 90 | 1 |

The admin is `owner@example.com`. Asha (email) is the signed-in user of the user screens. Ravi (email) is the user whose plan is paused: on B04 the paused views are drawn with his name and balance (allowance removed, 0 + 14). The phone account has no email: it gets SMS in place of email (f01 AC17), had 20 free credits at sign-up, a 10-credit goodwill grant on 17 Dec and a 60-credit pack on 18 Dec, so 90 credits and no allowance (A05 and A18 phone-only views use the same number).

## Prices, packs and plan

| Tier | Rupees | Dollars | Credits |
| --- | --- | --- | --- |
| Basic | ₹499 | $7 | 42 |
| Standard | ₹899 | $12 | 75 |
| Premium | ₹1499 | $20 | 120 |

| Pack | Credits | Rupees | Dollars |
| --- | --- | --- | --- |
| Small | 20 | ₹199 | $3 |
| Medium | 60 | ₹499 | $7 |
| Large | 150 | ₹999 | $14 |

The plan on offer: 120 credits a month for ₹899 or $12. The two existing subscribers (Asha, Ravi) keep the terms they signed up at: 100 credits for ₹799 a month, at every renewal. Plan month: 28 Nov to 27 Dec for Asha; Ravi's ran 16 Nov to 15 Dec.

## Books

| Title | Owner | Type | Tier | Language | Pages | Topic | Status | Paid | Paid on |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Kitchen Gardening | asha@example.com | Course / workbook | Basic | Hindi | 32 | Kitchen gardening on a balcony | delivered | 42 credits | 10 Dec |
| Growing vegetables at home | asha@example.com | Course / workbook | Basic | Hindi | 32 | Growing vegetables at home | being made | ₹499 | 18 Dec |
| Python for Beginners | asha@example.com | Course / workbook | Standard | English | 48 | A first course in Python for adults | delivered | ₹899 | 2 Dec |
| தோட்டக்கலை அடிப்படைகள் | asha@example.com | How-to / guide | Basic | Tamil | 32 | Gardening basics for a small plot | delivered | 42 credits | 9 Dec |
| صحت مند کھانا | asha@example.com | Reference / case book | Basic | Urdu | 32 | Healthy eating for the family | refunded | 42 credits | 28 Nov |
| The Snail Who Counted | asha@example.com | Picture book | Basic | English | 32 | A picture book about a snail who learns to count | refunded | ₹499 | 15 Dec |
| Garden Birds Guide | +91 91234 56789 | How-to / guide | Basic | Tamil | 32 | Birds that visit a garden | delivered | ₹499 | 8 Dec |
| Home Budget Basics | ravi@example.net | How-to / guide | Basic | English | 32 | Managing a household budget | delivered | 42 credits | 20 Nov |

Where a topic is drawn: the order record of A10 (Growing vegetables at home), A12 (Kitchen Gardening, Python for Beginners, The Snail Who Counted) and B15 (the same three). The Snail Who Counted was delivered 15 Dec and refunded on 18 Dec (so it is refunded on B14, A11, A12); its per-book payment was refunded and no credits came back. The Urdu book was refunded on 30 Nov with its 42 credits returned. Growing vegetables at home is being made (paid 18 Dec, started 08:40). Two library rows are not books: Tea Garden Guide (an order that failed on 1 Dec, its 42 credits returned at once, no file) and the free preview Birds of the City (18 Nov).

## Versions

| Book | Version | Kind | Date |
| --- | --- | --- | --- |
| Kitchen Gardening | v1 | Order | 10 Dec |
| Kitchen Gardening | v2 | Edit | 12 Dec |
| Kitchen Gardening | v3 | Rewrite (chapter 4) | 14 Dec |
| Python for Beginners | v1 | Order | 2 Dec |
| Python for Beginners | v2 | Edit | 5 Dec |
| தோட்டக்கலை அடிப்படைகள் | v1 | Order | 9 Dec |
| صحت مند کھانا | v1 | Order | 28 Nov |
| The Snail Who Counted | v1 | Order | 15 Dec |
| Garden Birds Guide | v1 | Order | 8 Dec |
| Home Budget Basics | v1 | Order | 20 Nov |

That is 10 versions of 7 books; Growing vegetables at home has none yet. A check report (15 Dec, 5 credits) is kept on Kitchen Gardening v3 only; no other version was checked. Kitchen Gardening's fix window as a whole book ended 17 Dec; the chapter 4 rewrite window runs to 21 Dec. Python for Beginners' window ended 9 Dec, the Urdu book's 5 Dec. The files of a book are made for its latest version.

## Fixes and order attempts

| Fix | Book | Asked by | Asked | Covers | Attempts | Result |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | Kitchen Gardening | asha@example.com | 18 Dec 09:10 | chapter 4 only (v3) | 2 | running: attempt 1 failed 09:24, attempt 2 running, delayed notice since 09:40 |
| 2 | The Snail Who Counted | asha@example.com | 17 Dec 09:10 | the whole book (window to 22 Dec) | 4 | failed 18 Dec 09:10, 24 hours after the request; per-book payment refunded |
| 3 | Python for Beginners | owner@example.com | 18 Dec 09:50 | the whole book, after every window | 4 | failed, nothing returned; the admin may refund |

Orders: Growing vegetables at home is on attempt 2 (attempt 1 failed; started 08:40). Kitchen Gardening was made on attempt 1 and cost ₹33.90 to make (preview ₹3.60, order ₹24.50, edit ₹0.40, rewrite ₹3.60, check ₹1.80); the running fix adds ₹0.90 for attempt 1 and ₹1.40 so far for attempt 2, ₹36.20 in all.

## Payments, refunds and credit movements

| Date | User | What | Amount | Status | Kind |
| --- | --- | --- | --- | --- | --- |
| 16 Nov | ravi@example.net | Plan payment | ₹799 | succeeded | money |
| 16 Nov | ravi@example.net | Credits added: plan allowance, month 16 Nov to 15 Dec | 100 credits | added | credit |
| 20 Nov | ravi@example.net | Credits spent: Home Budget Basics | 42 credits | spent | credit |
| 28 Nov | asha@example.com | Plan payment | ₹799 | succeeded | money |
| 28 Nov | asha@example.com | Credits added: plan allowance, month 28 Nov to 27 Dec | 100 credits | added | credit |
| 28 Nov | asha@example.com | Credits spent: the Urdu book | 42 credits | spent | credit |
| 30 Nov | asha@example.com | Credits returned: refund of the Urdu book | 42 credits | returned | credit |
| 1 Dec | asha@example.com | Credits spent: Tea Garden Guide (order) | 42 credits | spent | credit |
| 1 Dec | asha@example.com | Credits returned: Tea Garden Guide failed | 42 credits | returned | credit |
| 2 Dec | asha@example.com | Per-book payment: Python for Beginners | ₹899 | succeeded | money |
| 6 Dec | +91 91234 56789 | Credits added: sign-up credits | 20 credits | added | credit |
| 8 Dec | +91 91234 56789 | Per-book payment: Garden Birds Guide | ₹499 | succeeded | money |
| 9 Dec | asha@example.com | Credits spent: the Tamil book | 42 credits | spent | credit |
| 10 Dec | asha@example.com | Credits spent: Kitchen Gardening | 42 credits | spent | credit |
| 12 Dec | asha@example.com | Pack payment: Medium, 60 credits | ₹499 | succeeded | money |
| 12 Dec | asha@example.com | Credits added: pack | 60 credits | added | credit |
| 14 Dec | asha@example.com | Credits spent: rewrite, chapter 4 | 8 credits | spent | credit |
| 15 Dec | asha@example.com | Credits spent: check with AI | 5 credits | spent | credit |
| 15 Dec | asha@example.com | Per-book payment: The Snail Who Counted | ₹499 | succeeded | money |
| 16 Dec | ravi@example.net | Plan renewal | ₹799 | failed | money |
| 16 Dec | ravi@example.net | Credits removed: allowance left at month end | 58 credits | removed | credit |
| 17 Dec | ravi@example.net | Plan renewal, retry 1 | ₹799 | failed | money |
| 17 Dec | +91 91234 56789 | Credits granted: goodwill | 10 credits | granted | credit |
| 18 Dec | +91 91234 56789 | Pack payment: Medium, 60 credits | ₹499 | succeeded | money |
| 18 Dec | +91 91234 56789 | Credits added: pack | 60 credits | added | credit |
| 18 Dec | asha@example.com | Per-book payment: Growing vegetables at home | ₹499 | succeeded | money |
| 18 Dec | asha@example.com | Per-book refund: The Snail Who Counted | ₹499 | issued: bank time as the provider publishes it | money |

That is 27 movements: 11 of money and 16 of credits (7 spent, 2 returned, 5 added, 1 granted, 1 removed). B11 and B16 both say 27; B07 lists Asha's money rows only (6 of them). An order, rewrite or check on the admin's own account spends nothing and has no row.

## Overdue and other counts

| Overdue (30 minutes or more) | User | Book | Started | Elapsed | Attempt |
| --- | --- | --- | --- | --- | --- |
| Order | asha@example.com | Growing vegetables at home | 08:40 | 1 h 05 min | 2 |
| Fix | asha@example.com | Kitchen Gardening, chapter 4 | 09:10 | 35 min | 2 |
| File EPUB v2 | asha@example.com | Python for Beginners | 09:05 | 40 min | - |

The file row has no attempt: a remade file is one request. The sidebar badge of every admin screen says 3 until the list changes.

Counts: 3 accounts, 8 books, 10 versions, 3 overdue entries, 1 finding (Kitchen Gardening v3), 27 disclaimer wordings, 3 tiers, 3 packs, 1 plan.

## Later moments

| Screen and state | Moment | What has changed since 09:45 |
| --- | --- | --- |
| B09 #progress | 09:25 | the fix is on attempt 2, started 09:24 |
| B15 #fatal, B18 #success | 18 Dec, later | the admin's fix of Python for Beginners (09:50) has failed; Growing vegetables at home was delivered, the chapter 4 fix ended fixed and the EPUB is ready, so one entry is left and the badge says 1 |
| B09 #fatal, #success | 18 Dec, later | the chapter 4 fix ended: failed (8 credits returned) or fixed (v4) |
| A10 #success | 18 Dec, later | Growing vegetables at home delivered |

## Where each figure is drawn, and the agreement check

The table is the output of `agree.py` run on the generated HTML. A row says "agree" only when every screen named shows the sheet value; the Tests column counts the individual comparisons. It also reads the 184 action ids and the Files table of INDEX.md.

| Figure | Sheet value | Screens checked | Tests | Result |
| --- | --- | --- | --- | --- |
| Accounts | 3 | B11 success tile, B14 tabs and rows in every state | 10 | agree |
| Books | 8 | B11 tile, B14 tabs and Books view, B17 chooser, per-account counts | 21 | agree |
| Asha's books | 6 | A11 success and progress rows and tile, B14 row | 16 | agree |
| Book titles and statuses | Kitchen Gardening: delivered; Growing vegetables at home: being made; Python for Beginners: delivered; தோட்டக்கலை அடிப்படைகள்: delivered; صحت مند کھانا: refunded; The Snail Who Counted: refunded; Garden Birds Guide: delivered; Home Budget Basics: delivered | B14 Books view, A11 success | 1 | agree |
| Versions and their kinds | 10 versions of 7 books | A11 sub-rows, A12 version tables, B15 version tables, downloads headings, B09 version | 26 | agree |
| Topic and order record | topic, type, language, tier, pages, price paid of each book shown | A10 every state, A12 record panels, B15 record panels | 111 | agree |
| Fix attempts | 3 fixes; Kitchen Gardening on attempt 2, Snail 4 failed, Python 4 failed | B09 every state, B15 progress and fatal, B17 progress, B18 progress and success | 30 | agree |
| Overdue entries | 3 | B11 tile and list, sidebar badges, B18 rows, A12 fatal view | 56 | agree |
| Findings | 1 | B11 tile and list, sidebar badges, B19 | 46 | agree |
| Payment and credit movements | 27 (11 money, 16 credit) | B11 tile, B16 success and in-progress rows | 7 | agree |
| Phone and Ravi credit rows | phone 20 + 10 + 60 = 90; Ravi 100 - 42 - 58 = 0 | B16 rows against the balances of B14 and B04 | 2 | agree |
| Asha's payments | 6 rows | B07 success against B16 rows | 1 | agree |
| Balances | Asha 12 + 40 = 52, Ravi 0 + 14 = 14, phone 0 + 90 = 90 | sidebar of A10, A11, A12, B07, B08, B09, B15 user views; B14 rows and detail; B04 paused; B06 pack receipt | 38 | agree |
| Prices | Basic ₹499 / $7 / 42, Standard ₹899 / $12 / 75, Premium ₹1499 / $20 / 120; packs 20 ₹199 $3, 60 ₹499 $7, 150 ₹999 $14; plan 120 credits ₹899 $12 | B01, B03, B12, B05, A08 | 17 | agree |
| Plan terms and month | ₹799, 100 credits; month 28 Nov to 27 Dec, renews 28 Dec | B04, B06 receipt, B07, B12 notes, B16 | 4 | agree |
| Phone-only account number | +91 91234 56789 | B06, B14, B16, A05, A18 | 5 | agree |
| Kannada word for book | U+0CA4 KANNADA TA | B20 | 1 | agree |
| Kitchen Gardening payment | 42 credits paid 10 Dec | A12 record, B15 record, B16, B17 | 4 | agree |
| Snail refund | ₹499 paid 15 Dec, refunded 18 Dec | B16, B07, B09, B14, A11, A12, B15 | 5 | agree |
| Growing vegetables at home | ₹499 paid 18 Dec, being made since 08:40, attempt 2 | B05, B06, B07, B16, A10, B18, B11 | 3 | agree |
| Actions | 184 ticked, each in the state it names | INDEX.md checklist against each state header | 185 | agree |
| INDEX line counts | every row of the Files table equals the file | INDEX.md Files table | 42 | agree |

Result: 22 of 22 figures agree (631 tests).
