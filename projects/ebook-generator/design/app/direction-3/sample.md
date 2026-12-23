# Sample sheet: the one set of facts every money, admin and order screen uses

## INDEX
1. [How to read this](#how-to-read-this)
2. [Accounts and balances](#accounts-and-balances)
3. [Prices, packs and plan](#prices-packs-and-plan)
4. [Books](#books)
5. [Payments, refunds and credit movements](#payments-refunds-and-credit-movements)
6. [Overdue and other counts](#overdue-and-other-counts)
7. [Where each figure is drawn, and the agreement check](#where-each-figure-is-drawn-and-the-agreement-check)

## How to read this

The sample world is the app at 18 Dec, 09:45. Every figure, date, name and status on B01 to B20 and A10 to A12 (and the sample parts of A05, A11 and A18) is taken from the tables below; a screen state that shows a later moment says so in its description. The prices and rates are illustrative, not decided (UNVERIFIED as real prices; the admin sets them, `specs/features/feature-11-admin.md` AC7). Balances are stated facts: the movement list is the sample's own record from 16 Nov, not a full ledger back to sign-up, so it is not meant to add up to the balances. Currency: every account bills in rupees; dollar prices appear only on the price pages.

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

The plan on offer: 120 credits a month for ₹899 or $12. The two existing subscribers (Asha, Ravi) keep the terms they signed up at: 100 credits for ₹799 a month, at every renewal. Plan month: 28 Nov to 27 Dec for Asha; Ravi's runs from the 16th.

## Books

| Title | Owner | Type | Tier | Language | Status | Paid | Paid on | Latest version | Version date |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Kitchen Gardening | asha@example.com | Course / workbook | Basic | Hindi | delivered | 42 credits | 10 Dec | v3 | 14 Dec |
| Growing vegetables at home | asha@example.com | Course / workbook | Basic | Hindi | being made | ₹499 | 18 Dec | none yet | 18 Dec |
| Python for Beginners | asha@example.com | Course / workbook | Standard | English | delivered | ₹899 | 2 Dec | v2 | 5 Dec |
| தோட்டக்கலை அடிப்படைகள் | asha@example.com | How-to / guide | Basic | Tamil | delivered | 42 credits | 9 Dec | v1 | 9 Dec |
| صحت مند کھانا | asha@example.com | Reference / case book | Basic | Urdu | refunded | 42 credits | 28 Nov | v1 | 28 Nov |
| The Snail Who Counted | asha@example.com | Picture book | Basic | English | refunded | ₹499 | 15 Dec | v1 | 15 Dec |
| Garden Birds Guide | +91 91234 56789 | How-to / guide | Basic | Tamil | delivered | ₹499 | 8 Dec | v1 | 8 Dec |
| Home Budget Basics | ravi@example.net | How-to / guide | Basic | English | delivered | 42 credits | 20 Nov | v1 | 20 Nov |

Kitchen Gardening: v1 Order 10 Dec, v2 Edit 12 Dec, v3 Rewrite (chapter 4) 14 Dec; a check report is kept on v3 (15 Dec). Its fix window as a whole book ended 17 Dec 10:20; the chapter 4 rewrite window runs to 21 Dec. Python for Beginners: v1 Order 2 Dec, v2 Edit 5 Dec. The Snail Who Counted was delivered 15 Dec, a fix asked 17 Dec 09:10 failed after 24 hours, and its per-book payment was refunded on 18 Dec (so it is refunded on B14, A11, A12). The Urdu book was refunded on 30 Nov with its 42 credits returned. Growing vegetables at home is being made (paid 18 Dec, started 08:40). Two library rows are not books: Tea Garden Guide (an order that failed on 1 Dec, its 42 credits returned at once, no file) and the free preview Birds of the City (18 Nov).

## Payments, refunds and credit movements

| Date | User | What | Amount | Status | Kind |
| --- | --- | --- | --- | --- | --- |
| 16 Nov | ravi@example.net | Plan payment | ₹799 | succeeded | money |
| 20 Nov | ravi@example.net | Credits spent: Home Budget Basics | 42 credits | spent | credit |
| 28 Nov | asha@example.com | Plan payment | ₹799 | succeeded | money |
| 28 Nov | asha@example.com | Credits spent: the Urdu book | 42 credits | spent | credit |
| 30 Nov | asha@example.com | Credits returned: refund of the Urdu book | 42 credits | returned | credit |
| 1 Dec | asha@example.com | Credits spent: Tea Garden Guide (order) | 42 credits | spent | credit |
| 1 Dec | asha@example.com | Credits returned: Tea Garden Guide failed | 42 credits | returned | credit |
| 2 Dec | asha@example.com | Per-book payment: Python for Beginners | ₹899 | succeeded | money |
| 8 Dec | +91 91234 56789 | Per-book payment: Garden Birds Guide | ₹499 | succeeded | money |
| 9 Dec | asha@example.com | Credits spent: the Tamil book | 42 credits | spent | credit |
| 10 Dec | asha@example.com | Credits spent: Kitchen Gardening | 42 credits | spent | credit |
| 12 Dec | asha@example.com | Pack payment: Medium, 60 credits | ₹499 | succeeded | money |
| 12 Dec | asha@example.com | Credits added: pack | 60 credits | added | credit |
| 14 Dec | asha@example.com | Credits spent: rewrite, chapter 4 | 8 credits | spent | credit |
| 15 Dec | asha@example.com | Credits spent: check with AI | 5 credits | spent | credit |
| 15 Dec | asha@example.com | Per-book payment: The Snail Who Counted | ₹499 | succeeded | money |
| 16 Dec | ravi@example.net | Plan renewal | ₹799 | failed | money |
| 17 Dec | ravi@example.net | Plan renewal, retry 1 | ₹799 | failed | money |
| 17 Dec | +91 91234 56789 | Credits granted: goodwill | 10 credits | granted | credit |
| 18 Dec | +91 91234 56789 | Pack payment: Medium, 60 credits | ₹499 | succeeded | money |
| 18 Dec | +91 91234 56789 | Credits added: pack | 60 credits | added | credit |
| 18 Dec | asha@example.com | Per-book payment: Growing vegetables at home | ₹499 | succeeded | money |
| 18 Dec | asha@example.com | Per-book refund: The Snail Who Counted | ₹499 | issued: bank time as the provider publishes it | money |

That is 23 movements, 11 of them money. B11 and B16 both say 23; B07 lists Asha's money rows only.

## Overdue and other counts

| Overdue (30 minutes or more) | User | Book | Started | Elapsed |
| --- | --- | --- | --- | --- |
| Order | asha@example.com | Growing vegetables at home | 08:40 | 1 h 05 min |
| Fix | asha@example.com | Kitchen Gardening, chapter 4 | 09:10 | 35 min |
| File EPUB v2 | asha@example.com | Python for Beginners | 09:05 | 40 min |

Counts: 3 accounts, 8 books, 3 overdue entries, 1 finding (Kitchen Gardening v3), 27 disclaimer wordings, 3 tiers, 3 packs, 1 plan.

## Where each figure is drawn, and the agreement check

The table is the output of the agreement script run on the generated HTML (it reads each file, takes the text of the state named, and tests the figure). A row says "agree" only when every screen named shows the sheet value. The script is a generator tool kept outside this folder.

| Figure | Sheet value | Screens checked | Result |
| --- | --- | --- | --- |
| Accounts | 3 | B11 success tile, B14 tab, B14 list rows | agree |
| Books | 8 | B11 tile, B14 tab and Books view rows, B17 chooser, B14 per-account counts | agree |
| Asha's books | 6 | A11 success tile and rows, A11 progress tile, B14 account row | agree |
| Asha's book titles | Kitchen Gardening, Growing vegetables at home, Python for Beginners, தோட்டக்கலை அடிப்படைகள், صحت مند کھانا, The Snail Who Counted | A11 success rows vs B14 Books view | agree |
| Book status | Kitchen Gardening: delivered, Growing vegetables at home: being made, Python for Beginners: delivered, தோட்டக்கலை அடிப்படைகள்: delivered, صحت مند کھانا: refunded, The Snail Who Counted: refunded, Garden Birds Guide: delivered, Home Budget Basics: delivered | B14 Books view | agree |
| Book status (library) | same, 'ready' = delivered | A11 success | agree |
| Payment and credit movements | 23 | B11 tile, B16 rows | agree |
| Asha's payments | 6 rows | B07 success vs B16 success | agree |
| Every movement | 23 rows | B16 success | agree |
| Snail refund | ₹499 paid 15 Dec, refunded 18 Dec | B16, B07, B09 fatal view, B14, A11, A12 refunded view, B15 recoverable, B15 outcomes | agree |
| Growing vegetables at home | ₹499 paid 18 Dec, being made since 08:40 | B05, B06, B07 pending, B16, A10 record and fatal, B18, B11 | agree |
| Kitchen Gardening | 42 credits paid 10 Dec; v1 10 Dec, v2 12 Dec, v3 14 Dec | A12 record and versions, B15, B16, B17, B08 | agree |
| Asha balance | 12 + 40 = 52 | sidebar of A10, A11, A12, B07, B08, B09, B15 user views; B14 detail; B04 active | agree |
| Ravi balance | 0 + 14 = 14 | B14 row, B04 paused and recoverable sidebar and owner | agree |
| Phone account balance | 0 + 90 = 90 after the 18 Dec pack | B14 row, B06 pack receipt sidebar, B16 pack rows | agree |
| Plan terms kept by both subscribers | ₹799, 100 credits | B04 active, B06 plan receipt, B07, B12 notes, B16 | agree |
| Plan month | 28 Nov to 27 Dec, renews 28 Dec | B04, B06 receipt and date, B07, B16 | agree |
| Plan offer | 120 credits, ₹899, $12 | B04 no-plan view, B12 plan form, B01 | agree |
| Per-book prices | Basic ₹499 / $7 / 42 credits, Standard ₹899 / $12 / 75 credits, Premium ₹1499 / $20 / 120 credits | B01, B12 table, B05 (Basic), A08 (Basic 42 credits) | agree |
| Pack prices | Small 20 credits ₹199 / $3, Medium 60 credits ₹499 / $7, Large 150 credits ₹999 / $14 | B01, B03, B12 | agree |
| Overdue entries | 3 | B11 tile and list, sidebar badge, B18 rows | agree |
| Phone-only account number | +91 91234 56789 | B06, B14, B16, A05, A18 | agree |
| Kannada word for 'book' | U+0CA4 KANNADA TA | B20 | agree |

Result: 23 of 23 figures agree.

