# Sample sheet: the one set of facts every money, admin and order screen uses

## INDEX
1. [How to read this](#how-to-read-this)
2. [Accounts and balances](#accounts-and-balances)
3. [Books](#books)
4. [Every payment, refund and credit movement, with the balance after each](#every-payment-refund-and-credit-movement-with-the-balance-after-each)
5. [Prices, packs and the plan](#prices-packs-and-the-plan)
6. [Overdue, findings and other counts](#overdue-findings-and-other-counts)
7. [Views that show another moment or an alternative](#views-that-show-another-moment-or-an-alternative)
8. [Where each figure is drawn, and the agreement check](#where-each-figure-is-drawn-and-the-agreement-check)

## How to read this

The sample world is the app at **23 Dec 2026, 12:00 (IST)**. Every account, date, amount, status and balance on B01 to B20 and A10 to A12 (and the sample parts of A05, A06, A11 and A18) comes from the tables below. They are written once, in the generator's `sample.py`; the screens are drawn from it, this sheet is written from it, and the agreement script reads the rendered HTML back against it. A view that shows a different moment, or an alternative that did not happen, says so on the screen and is listed in section 7. All names, figures and times are examples; the admin sets the real prices (f11). Credits are spent from the allowance first (f09), the allowance goes when a plan is paused or ends, and credits returned never expire.

## Accounts and balances

| Account | Created | App language | Plan | Allowance | Never expire | Balance now | Books |
|---|---|---|---|---|---|---|---|
| asha@example.com | 1 Nov 2026 | English | active, month 5 Dec 2026 to 4 Jan 2027, renews 5 Jan 2027 | 15 | 9 | **24** | 6 |
| +91 98765 43210 | 20 Nov 2026 | Hindi | none | 0 | 10 | **10** | 1 |
| ravi@example.com | 20 Oct 2026 | Tamil | paused since 18 Dec 2026 (renewal failed 15 Dec, retries 16, 17 and 18 Dec) | 0 | 13 | **13** | 2 |
| meera@example.com | 28 Oct 2026 | English | none | 0 | 218 | **218** | 2 |
| imran@example.com | 5 Dec 2026 | Urdu | none | 0 | 15 | **15** | 0 |

The admin is `owner@example.com`; the admin is not one of the 5 user accounts, and owns one test book. Asha (email) is the signed-in user of the user screens; Ravi's plan is the paused one; the phone-only account has no email, so its receipts and notices come by SMS, in Hindi, its app language.

## Books

| Book | Owner | Type, tier, pages, language | Status | Ordered | Delivered | Paid | Total cost (B17) | Versions | Windows |
|---|---|---|---|---|---|---|---|---|---|
| Beekeeping on a Rooftop | asha@example.com | How-to guide, Standard, 96 pages, English | Delivered | 2 Dec 2026 at 10:12 | 2 Dec 2026 at 10:42 | 14 credits | ₹55.00 | Version 3 Edit 12 Dec 2026; Version 2 Rewrite with AI, Chapter 3 9 Dec 2026; Version 1 Order 2 Dec 2026 | book window ended 9 Dec 2026 at 10:42; the Chapter 3 rewrite window ended 16 Dec 2026 at 09:15 |
| باغ کی کہانی | asha@example.com | Picture book, Basic, 32 pages, Urdu | Delivered | 28 Nov 2026 at 18:30 | 28 Nov 2026 at 19:00 | 7 credits | ₹41.70 | Version 1 Order 28 Nov 2026 | all ended |
| सेहतमंद रसोई | asha@example.com | Course, Standard, 80 pages, Hindi | Delivered | 10 Nov 2026 at 16:05 | 10 Nov 2026 at 16:35 | ₹499 by card | ₹47.20 | Version 2 Fix 20 Nov 2026; Version 1 Order 10 Nov 2026 | all ended |
| Monsoon Birds of Kerala | asha@example.com | Reference, Standard, 96 pages, English | Being made | 23 Dec 2026 at 10:49 | not yet | ₹499 by card | ₹28.20 so far | none yet | none yet |
| The Little Lantern | asha@example.com | Picture book, Basic, 32 pages, English | Refunded | 3 Nov 2026 at 14:20 | 3 Nov 2026 at 14:50 | ₹249 by card | ₹67.40 | Version 1 Order 3 Nov 2026 | closed by the refund of 5 Nov 2026 |
| Kitchen Garden Basics | asha@example.com | How-to guide, Standard, 120 pages, English | Delivered | 18 Dec 2026 at 09:45 | 18 Dec 2026 at 10:15 | 18 credits | ₹49.80 | Version 1 Order 18 Dec 2026 | book window ends 25 Dec 2026 at 10:15; a fix asked 23 Dec 2026 at 11:05 is running |
| दादी की कहानियाँ | +91 98765 43210 | Picture book, Basic, 40 pages, Hindi | Delivered | 19 Dec 2026 at 09:12 | 19 Dec 2026 at 09:40 | ₹249 by card | ₹36.10 | Version 1 Order 19 Dec 2026 | book window ends 26 Dec 2026 at 09:40 |
| தோட்டக்கலை அடிப்படைகள் | ravi@example.com | Course, Standard, 80 pages, Tamil | Delivered | 3 Nov 2026 at 14:00 | 3 Nov 2026 at 14:30 | 14 credits | ₹52.60 | Version 1 Order 3 Nov 2026 | all ended |
| Tax Basics for Freelancers | ravi@example.com | Reference, Premium, 120 pages, English | Delivered | 10 Dec 2026 at 09:00 | 10 Dec 2026 at 09:30 | 28 credits | ₹118.90 | Version 3 Rewrite with AI, Chapter 4 worksheet 20 Dec 2026; Version 2 Rewrite with AI, Chapter 2 text 18 Dec 2026; Version 1 Order 10 Dec 2026 | book window ended 17 Dec 2026 at 09:30; Chapter 2 text window ends 25 Dec 2026 at 09:00; Chapter 4 worksheet window closed 23 Dec 2026 at 11:50 when its 5 credits were returned |
| Quarterly Tax Basics | meera@example.com | Course, Premium, 120 pages, English | Refunded | 12 Dec 2026 at 10:20 | 12 Dec 2026 at 10:50 | ₹999 by card | ₹131.20 | Version 3 Rewrite with AI, Chapter 3 21 Dec 2026; Version 2 Edit 20 Dec 2026; Version 1 Order 12 Dec 2026 | closed by the refund of 23 Dec 2026 at 11:40 |
| Neighbourhood Safety Handbook | meera@example.com | How-to guide, Basic, 40 pages, English | Delivered | 14 Nov 2026 at 10:30 | 14 Nov 2026 at 11:00 | ₹249 by card | ₹33.50 | Version 1 Order 14 Nov 2026 | all ended on 21 Nov 2026; an admin-triggered fix began 22 Dec 2026 at 15:00 and failed |
| Test book: Bees | Admin (own) | How-to guide, Basic, 40 pages, English | Being made | 23 Dec 2026 at 11:58 | not yet | nothing (the admin's own) | ₹0.00 | none yet | none yet |

That is 12 books: 11 belong to the 5 users and one is the admin's own test book. B11, B14 and B17 count them this way. Rule for windows (f10): a book's window is 7 days from its delivery; a rewrite's window is 7 days from its version; a refund closes every window of the book.

## Every payment, refund and credit movement, with the balance after each

Oldest first. "After" is the account's balance in credits after that row (allowance + never expire = total); a money row moves no credits, so it repeats the previous balance. B16 lists exactly these 47 rows, newest first, and B11 counts them.

| No | When | Account | What | Amount | Status | After |
|---|---|---|---|---|---|---|
| 1 | 20 Oct 2026 12:00 | ravi@example.com | Credits granted: sign-up | +10 credits | Granted | 0 + 10 = 10 |
| 2 | 28 Oct 2026 10:00 | meera@example.com | Credits granted: sign-up | +10 credits | Granted | 0 + 10 = 10 |
| 3 | 28 Oct 2026 18:10 | ravi@example.com | Pack purchase: 20 credits | ₹399 | Succeeded | 0 + 10 = 10 |
| 4 | 28 Oct 2026 18:10 | ravi@example.com | Credits added: pack | +20 credits | Added | 0 + 30 = 30 |
| 5 | 29 Oct 2026 11:30 | meera@example.com | Pack purchase: 150 credits | ₹2,199 | Succeeded | 0 + 10 = 10 |
| 6 | 29 Oct 2026 11:30 | meera@example.com | Credits added: pack | +150 credits | Added | 0 + 160 = 160 |
| 7 | 1 Nov 2026 09:00 | asha@example.com | Credits granted: sign-up | +10 credits | Granted | 0 + 10 = 10 |
| 8 | 3 Nov 2026 14:00 | ravi@example.com | Credits spent: தோட்டக்கலை அடிப்படைகள் | −14 credits | Spent | 0 + 16 = 16 |
| 9 | 3 Nov 2026 14:20 | asha@example.com | Per-book payment: The Little Lantern | ₹249 | Succeeded | 0 + 10 = 10 |
| 10 | 5 Nov 2026 10:00 | asha@example.com | Per-book refund: The Little Lantern | ₹249 | Issued; bank: 3-5 working days at the payment provider, then 5-7 at the bank | 0 + 10 = 10 |
| 11 | 10 Nov 2026 16:05 | asha@example.com | Per-book payment: सेहतमंद रसोई | ₹499 | Succeeded | 0 + 10 = 10 |
| 12 | 14 Nov 2026 10:30 | meera@example.com | Per-book payment: Neighbourhood Safety Handbook | ₹249 | Succeeded | 0 + 160 = 160 |
| 13 | 15 Nov 2026 09:30 | ravi@example.com | Plan payment: month 1 | ₹799 | Succeeded | 0 + 16 = 16 |
| 14 | 15 Nov 2026 09:30 | ravi@example.com | Credits added: plan allowance | +40 credits | Added | 40 + 16 = 56 |
| 15 | 20 Nov 2026 08:40 | +91 98765 43210 | Credits granted: sign-up | +10 credits | Granted | 0 + 10 = 10 |
| 16 | 28 Nov 2026 18:30 | asha@example.com | Credits spent: باغ کی کہانی | −7 credits | Spent | 0 + 3 = 3 |
| 17 | 1 Dec 2026 11:00 | asha@example.com | Pack purchase: 20 credits | ₹399 | Succeeded | 0 + 3 = 3 |
| 18 | 1 Dec 2026 11:00 | asha@example.com | Credits added: pack | +20 credits | Added | 0 + 23 = 23 |
| 19 | 2 Dec 2026 10:12 | asha@example.com | Credits spent: Beekeeping on a Rooftop | −14 credits | Spent | 0 + 9 = 9 |
| 20 | 5 Dec 2026 09:30 | asha@example.com | Plan payment: month 1 | ₹799 | Succeeded | 0 + 9 = 9 |
| 21 | 5 Dec 2026 09:30 | asha@example.com | Credits added: plan allowance | +40 credits | Added | 40 + 9 = 49 |
| 22 | 5 Dec 2026 11:00 | imran@example.com | Credits granted: sign-up | +10 credits | Granted | 0 + 10 = 10 |
| 23 | 9 Dec 2026 09:15 | asha@example.com | Credits spent: rewrite, Chapter 3, Beekeeping on a Rooftop | −3 credits | Spent | 37 + 9 = 46 |
| 24 | 10 Dec 2026 09:00 | ravi@example.com | Credits spent: Tax Basics for Freelancers | −28 credits | Spent | 12 + 16 = 28 |
| 25 | 12 Dec 2026 10:20 | meera@example.com | Per-book payment: Quarterly Tax Basics | ₹999 | Succeeded | 0 + 160 = 160 |
| 26 | 12 Dec 2026 15:00 | asha@example.com | Credits spent: check, Beekeeping on a Rooftop Version 3 | −2 credits | Spent | 35 + 9 = 44 |
| 27 | 15 Dec 2026 09:00 | ravi@example.com | Plan renewal | ₹799 | Failed | 12 + 16 = 28 |
| 28 | 16 Dec 2026 08:00 | ravi@example.com | Plan renewal, retry 1 | ₹799 | Failed | 12 + 16 = 28 |
| 29 | 17 Dec 2026 08:00 | ravi@example.com | Plan renewal, retry 2 | ₹799 | Failed | 12 + 16 = 28 |
| 30 | 18 Dec 2026 08:00 | ravi@example.com | Plan renewal, retry 3 | ₹799 | Failed; plan paused | 12 + 16 = 28 |
| 31 | 18 Dec 2026 08:00 | ravi@example.com | Allowance removed: plan paused | −12 credits | Removed | 0 + 16 = 16 |
| 32 | 18 Dec 2026 09:00 | ravi@example.com | Credits spent: rewrite, Chapter 2 text, Tax Basics for Freelancers | −3 credits | Spent | 0 + 13 = 13 |
| 33 | 18 Dec 2026 09:45 | asha@example.com | Credits spent: Kitchen Garden Basics | −18 credits | Spent | 17 + 9 = 26 |
| 34 | 19 Dec 2026 09:12 | +91 98765 43210 | Per-book payment: दादी की कहानियाँ | ₹249 | Succeeded | 0 + 10 = 10 |
| 35 | 20 Dec 2026 14:00 | ravi@example.com | Credits spent: rewrite, Chapter 4 worksheet, Tax Basics for Freelancers | −5 credits | Spent | 0 + 8 = 8 |
| 36 | 20 Dec 2026 16:30 | meera@example.com | Credits spent: check, Quarterly Tax Basics Version 2 | −2 credits | Spent | 0 + 158 = 158 |
| 37 | 21 Dec 2026 14:00 | meera@example.com | Credits spent: rewrite, Chapter 3, Quarterly Tax Basics | −3 credits | Spent | 0 + 155 = 155 |
| 38 | 21 Dec 2026 15:02 | imran@example.com | Plan payment: first month | $10 | Cancelled | 0 + 10 = 10 |
| 39 | 21 Dec 2026 16:20 | asha@example.com | Credits spent: check, Kitchen Garden Basics Version 1 | −2 credits | Spent | 15 + 9 = 24 |
| 40 | 22 Dec 2026 18:40 | meera@example.com | Pack purchase: 60 credits | ₹999 | Succeeded | 0 + 155 = 155 |
| 41 | 22 Dec 2026 18:40 | meera@example.com | Credits added: pack | +60 credits | Added | 0 + 215 = 215 |
| 42 | 23 Dec 2026 10:49 | asha@example.com | Per-book payment: Monsoon Birds of Kerala | ₹499 | Succeeded | 15 + 9 = 24 |
| 43 | 23 Dec 2026 11:40 | meera@example.com | Per-book refund: Quarterly Tax Basics | ₹999 | Issued; bank: 3-5 working days at the payment provider, then 5-7 at the bank | 0 + 215 = 215 |
| 44 | 23 Dec 2026 11:41 | meera@example.com | Credits returned: rewrite, Chapter 3, Quarterly Tax Basics | +3 credits | Returned | 0 + 218 = 218 |
| 45 | 23 Dec 2026 11:50 | ravi@example.com | Credits returned: failed fix, Chapter 4 worksheet, Tax Basics for Freelancers | +5 credits | Returned | 0 + 13 = 13 |
| 46 | 23 Dec 2026 11:55 | imran@example.com | Credits granted: Welcome | +5 credits | Granted | 0 + 15 = 15 |
| 47 | 23 Dec 2026 11:57 | asha@example.com | Pack purchase: 60 credits | ₹999 | Pending | 15 + 9 = 24 |

## Prices, packs and the plan

| Tier and length | Rupees | Dollars | Credits |
|---|---|---|---|
| Basic, 24 to 50 pages | ₹249 | $4 | 7 |
| Standard, 24 to 100 pages | ₹499 | $7 | 14 |
| Standard, 101 to 150 pages | ₹649 | $9 | 18 |
| Premium, 24 to 150 pages | ₹999 | $14 | 28 |
| Premium, 151 to 300 pages | ₹1,499 | $20 | 40 |

Packs: 20 credits ₹399 or $5; 60 credits ₹999 or $13; 150 credits ₹2,199 or $28. The plan: 40 credits a month for ₹799 or $10; both subscribers keep the terms they signed up at.

## Overdue, findings and other counts

| Overdue (30 minutes or more) | User | Book | Started | Elapsed | Attempt |
|---|---|---|---|---|---|
| Order | asha@example.com | Monsoon Birds of Kerala | 23 Dec 2026 10:50 | 1 h 10 min | 2 of 4 |
| Fix | asha@example.com | Kitchen Garden Basics | 23 Dec 2026 11:05 | 55 min | 3 |
| File, EPUB | asha@example.com | Beekeeping on a Rooftop, Version 2 | 23 Dec 2026 11:20 (asked) | 30 min not ready | |

Counts: 5 accounts, 12 books (11 users' and the admin's own), 47 movements (20 money), 3 overdue entries, 1 finding (Neighbourhood Safety Handbook, Chapter 3 gives legal advice about tenancy), 27 disclaimer wordings (3 topics, 9 languages), 5 tiers and lengths, 3 packs, 1 plan.

## Views that show another moment or an alternative

Each is labelled on its screen. None is a movement of the world above, so none is in B16.

| View | What it shows | Figures |
|---|---|---|
| B09 Fatal, first two frames | the running Kitchen fix fails, if it did (paid in credits; or, alternatively, per book) | balance 24 to 42 (18 credits back); or ₹649 refunded |
| B09 Fatal, third frame | what happened to Ravi's Chapter 4 fix, a real row of the ledger (23 Dec 11:50) | balance 8 to 13 |
| B09 Success; B09 SMS variant | the Kitchen fix ends fixed, at 12:42; the phone account's fix asked 22 Dec 10:00, with two alternative endings | no balance change; ₹249 refunded in the second ending |
| A10 Fatal, both frames | Monsoon's order fails, if it did: as it was paid by card, ₹499 refunded; the first frame is the same order had it been paid in credits | balance 24 unchanged; or 24 to 38 (14 credits) |
| A10 Success | Monsoon delivered at 12:05 | 1 hour 16 minutes after the order |
| A12 refund illustration | this page if the Beekeeping order were refunded (the sample's refunded book is The Little Lantern) | balance 24 to 38 |
| B05 pack extra; B05 and B04 plan views | the pending 60-credit pack succeeds; the phone account (no plan) subscribes | 24 to 84; 10 to 50, renews 23 Jan 2027 |
| B08 ravi frames | before the Chapter 4 fix failed (23 Dec before 11:50) and after | balance 8, then 13 |
| B15 'asked to confirm' | Quarterly Tax Basics a moment before the refund of 11:40 | status Delivered; refund not yet issued |
| B17 Empty and the admin extra | the admin's test book two minutes after it was ordered (₹0.00); and at 12:30 after delivery (₹38.00, Monsoon ₹49.60) | total cost |
| B18 Success | 12:30: Monsoon has left the list | overdue entries 2 and the failed admin-triggered fix |
| B07 Empty, A11 Empty | a brand-new account (0 and 10 free credits) | not one of the five accounts |

## Where each figure is drawn, and the agreement check

The table is the output of `agree.py`, which reads the rendered HTML in this folder (not the generator), takes the text of the named state, and tests each figure against the sheet's data. A figure reads "agree" only when every check under it passes. The script is a generator tool kept outside this folder: `/private/tmp/claude-501/s/379745701382/scratchpad/p3tmp/p3-02/agree.py` (exit code 1 on any disagreement).

| Figure | Sheet value | Screens checked | Checks | Result |
|---|---|---|---|---|
| User accounts | 5 | B11 tile, B14 users list | 2 | agree |
| Books (users' + the admin's own) | 11 + 1 = 12 | B11 tiles, B14 book list, B17 chooser (Empty, Success, extra) | 7 | agree |
| Books per account | asha 6, phone 1, ravi 2, meera 2, imran 0 | B14 users table, A11 (asha) | 2 | agree |
| Payments and credit movements | 47 | B11 tile, B16 rows | 2 | agree |
| Overdue entries | 3 (2 orders or fixes + 1 file) | B11 tile and list, B18 In progress | 5 | agree |
| Findings | 1 | B11 tile, B19 | 2 | agree |
| Disclaimer wordings | 27 | B11 tile, B20 grid | 2 | agree |
| Balance now, every account | asha 24, phone 10, ravi 13, meera 218, imran 15 | B14 users table | 5 | agree |
| Asha's balance split | 15 allowance + 9 never expire = 24 | B07, B14 detail, B04 active, A06 | 6 | agree |
| Ravi's balance around the failed fix | 8 before 11:50, 13 after | B14, B08, B09, B04, B16 | 6 | agree |
| Imran's grant | 10 to 15 | B14, B16 | 2 | agree |
| Asha's balance on the user screens | 24 (and the drawn alternatives) | A10-A12, B04-B09 | 20 | agree |
| Every movement, in order, newest first | 47 rows | B16 Success | 47 | agree |
| Each account's balance after each movement | computed from the ledger | B16 Success, last column | 47 | agree |
| Asha's payments and refunds | 7 rows | B07 history vs B16 | 1 | agree |
| Book status, every book | bee Delivered; urdu Delivered; hindi Delivered; monsoon Being made; lantern Refunded; kitchen Delivered; dadi Delivered; tamil Delivered; taxf Delivered; qtb Refunded; nsh Delivered; bees Being made | B14 book list; A11; B15 header | 18 | agree |
| Kitchen Garden Basics | paid 18 credits 18 Dec 09:45; delivered 18 Dec 10:15; window ends 25 Dec 10:15; V1 only | B15, B16, B08, B09, A11, B17 | 9 | agree |
| Monsoon Birds of Kerala | ₹499 by card 23 Dec 10:49; started 10:50; attempt 2 of 4; delivered 12:05 | A10, B05, B06, B07, B16, B18, B11 | 11 | agree |
| Quarterly Tax Basics (refunded) | paid ₹999 12 Dec 10:20; refunded 23 Dec 11:40; 3 credits back 11:41; V3 21 Dec, V2 20 Dec, V1 12 Dec | B14, B15, B16, B17 | 9 | agree |
| Beekeeping on a Rooftop: times | ordered 2 Dec 10:12, delivered 10:42, 14 credits; 7 days end 9 Dec 10:42; Ch.3 rewrite 9 Dec 09:15, window ends 16 Dec 09:15 | A12, A11, B08, B16, B17 | 8 | agree |
| Phone-only account's book | paid ₹249 19 Dec 09:12; delivered 19 Dec 09:40; window ends 26 Dec 09:40 | B06, B09, B16, A10 | 5 | agree |
| Language of the Hindi account's messages | Hindi (lang="hi", Devanagari, no English sentence) | B06, B09, A10 SMS | 3 | agree |
| Per-book prices (rupees) | Basic 24 to 50 pages ₹249, Standard 24 to 100 pages ₹499, Standard 101 to 150 pages ₹649, Premium 24 to 150 pages ₹999, Premium 151 to 300 pages ₹1,499 | B12 table; B05 (Standard 96 pages ₹499) | 6 | agree |
| Plan | ₹799 a month, 40 credits; asha renews 5 Jan 2027 | B04, B06, B07, B16 | 7 | agree |
| Bank time wording | 3–5 working days at the payment provider, then 5–7 at the bank (f03 AC15); never "a few days" | every file | 5 | agree |
| Stale figures gone | no 'Plan cancelled', '56 credits', '5 / 11', '11 books', '8 left' | every file | 1 | agree |

Result: 26 of 26 figures agree (238 individual checks).
