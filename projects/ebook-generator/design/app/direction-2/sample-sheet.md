# Sample sheet: every figure the money and admin screens use

## INDEX
1. [The moment and the rules](#the-moment-and-the-rules)
2. [Accounts and balances](#accounts-and-balances)
3. [Books, payments and windows](#books-payments-and-windows)
4. [The credit and payment ledger](#the-credit-and-payment-ledger)
5. [Prices, packs and the plan](#prices-packs-and-the-plan)
6. [Frames that are not "now"](#frames-that-are-not-now)
7. [Where each figure appears](#where-each-figure-appears)

## The moment and the rules

All of Part B (B01 to B20) is drawn from this sheet. "Now" is **23 Dec 2026, 11:00 India time**. A screen that shows another moment says so on the frame (section 6). Money is in rupees for the sample user (billing country India). A fix window is 168 hours (7 days) from delivery, and a rewrite's window is 168 hours from the rewrite. Allowance is spent first, then credits that never expire. A returned or granted credit never expires. The ledger on B16 lists every entry from 17 Dec 00:00.

## Accounts and balances

| Account | Created | App language | Balance now | Plan | Books |
|---|---|---|---|---|---|
| maya@example.com | 14 Oct | English | 42 | Active | 4 |
| +91 98765 43210 | 2 Nov | Hindi | 20 | None | 1 |
| ravi@example.com | 1 Nov | Tamil | 0 | Paused | 2 |
| sana@example.com | 2 Jun | Urdu | 12 | Cancelled | 2 |
| dev@example.com | 20 Nov | English | 15 | None | 1 |

Maya (maya@example.com): balance 42 = allowance 10 + credits that never expire 32. Her plan was paid on 12 Dec 20:10 (₹ 399, Visa ending 4242) and added 40 credits; she has used 30 of them (check 5 on 14 Dec, rewrite 8 on 20 Dec, order 9 on 21 Dec, rewrite 8 on 23 Dec). The plan month is 12 Dec to 12 Jan, so the next renewal is 12 Jan. Her credits that never expire were 15 on 12 Dec and still 15 on 17 Dec; the 9 and 8 credits returned on 22 and 23 Dec brought them to 32.

Opening balances on 17 Dec 00:00, to which the ledger entries are added: maya 50 (allowance 35 + 15), +91 98765 43210 10, ravi 0, sana 12, dev 7. The script in section 7 adds the entries and checks each result against the balance in B14.

## Books, payments and windows

| # | Owner | Title | Tier | Language | Status now |
|---|---|---|---|---|---|
| 1 | maya@example.com | Growing vegetables on a balcony | Premium | English | Delivered |
| 2 | maya@example.com | Weekend sourdough | Standard | English | Delivered |
| 3 | maya@example.com | बालकनी में सब्ज़ियाँ उगाना | Standard | Hindi | Delivered |
| 4 | maya@example.com | بالکونی میں سبزیاں اگانا | Standard | Urdu | Refunded |
| 5 | +91 98765 43210 | खेती की शुरुआत | Basic | Hindi | Delivered |
| 6 | ravi@example.com | மண் அடிப்படைகள் | Premium | Tamil | Being made |
| 7 | ravi@example.com | Pots and planters | Standard | English | Delivered |
| 8 | sana@example.com | Home remedies for colds | Basic | English | Delivered |
| 9 | sana@example.com | بچوں کی اردو نظمیں | Standard | Urdu | Refunded |
| 10 | dev@example.com | Pots and gardens | Standard | English | Delivered |

The books with a story on the screens:

| Book | Paid | Delivered | Book window (168 h) | What happened |
|---|---|---|---|---|
| Growing vegetables on a balcony (Premium, 120 pages) | 18 credits, 1 Dec 14:05 | 1 Dec 14:30 | ended 8 Dec 14:30 | v2 rewrite of chapter 2 on 5 Dec 10:40 for 8 credits (its window ended 12 Dec 10:40); v3 edit 12 Dec; Check with AI on v3 on 14 Dec for 5 credits; rewrite of chapter 4 running since 23 Dec 10:58 for 8 credits; an admin-triggered fix on 22 Dec 09:00 ended unfixed, nothing returned |
| Weekend sourdough (Standard, 80 pages) | ₹ 149 per book, 21 Dec 14:02 | 21 Dec 14:30 | ends 28 Dec 14:30 | fix asked 23 Dec 10:20, attempt 2 of 4, must end by 24 Dec 10:20; 2 of 3 requests left |
| बालकनी में सब्ज़ियाँ उगाना (Hindi, Standard) | 9 credits, 10 Dec 14:30 | 10 Dec 15:00 | ended 17 Dec 15:00 | chapter 2 rewritten 20 Dec 18:10 for 8 credits (window to 27 Dec 18:10); a fix asked 22 Dec 18:00 for that part failed on 23 Dec 06:10 and the 8 credits came back, the book's price did not |
| بالکونی میں سبزیاں اگانا (Urdu, Standard) | 9 credits, 21 Dec 09:00 | 21 Dec 09:30 | ends 28 Dec 09:30 | fix asked 22 Dec 09:30 failed on 22 Dec 21:40 and the 9 credits came back; the book is Refunded |
| Chess for beginners (maya, Basic, 40 pages), an order that made no book | 6 credits, 18 Dec 10:00 | never made | n/a | no attempt started in 24 hours, so on 19 Dec 10:00 the 6 credits came back and no book exists (f03 AC14, AC16). Both movements are in the ledger (B16, 18 Dec 10:00 and 19 Dec 10:00). A11 lists it as an ended order with no file and links to the A10 frame "Fatal: not started", which says what ended, why and what came back. B14 lists no book for it. B17 shows an order with no cost lines and a total of ₹ 0.00 |
| Home remedies for colds (sana, Basic) | ₹ 99 per book, 2 Jun | 2 Jun | long ended | the finding on B19; a refund now would be too old for money (over 6 months), so 6 credits |
| மண் அடிப்படைகள் (ravi, Premium) | ₹ 249 per book, 23 Dec 09:40 | being made | n/a | order attempt 2 of 4, started 23 Dec 09:40, 1 h 20 min old |

## The credit and payment ledger

| Date | User | What | Amount | Status |
|---|---|---|---|---|
| 23 Dec 10:58 | maya@example.com | Credits spent: rewrite, chapter 4 of Growing vegetables on a balcony | 8 credits | Done |
| 23 Dec 10:02 | maya@example.com | Pack purchase: 60 credits | ₹ 499 | Pending |
| 23 Dec 09:55 | ravi@example.com | Plan renewal | ₹ 399 | Failed |
| 23 Dec 09:40 | ravi@example.com | Per-book payment: மண் அடிப்படைகள் | ₹ 249 | Succeeded |
| 23 Dec 08:25 | ravi@example.com | Per-book payment: Pots and planters | ₹ 149 | Succeeded |
| 23 Dec 06:10 | maya@example.com | Credits returned: the fix of the Hindi book's chapter 2 rewrite failed | 8 credits | Done |
| 22 Dec 21:40 | maya@example.com | Credits returned: the fix of the Urdu book failed | 9 credits | Done |
| 21 Dec 14:02 | maya@example.com | Per-book payment: Weekend sourdough | ₹ 149 | Succeeded |
| 21 Dec 09:00 | maya@example.com | Credits spent: an order (the Urdu book) | 9 credits | Done |
| 20 Dec 18:10 | maya@example.com | Credits spent: rewrite, chapter 2 of the Hindi book | 8 credits | Done |
| 20 Dec 12:10 | sana@example.com | Refund: per-book payment for the children's Urdu rhymes | ₹ 149 | Refunded, bank takes up to 7 working days |
| 19 Dec 18:20 | dev@example.com | Credits returned: failed rewrite | 8 credits | Done |
| 19 Dec 10:00 | maya@example.com | Credits returned: the order for Chess for beginners was not started in 24 hours, so no book was made | 6 credits | Done |
| 18 Dec 11:00 | +91 98765 43210 | Credits granted (note: "thanks for the feedback") | 10 credits | Done |
| 18 Dec 10:00 | maya@example.com | Credits spent: an order (Chess for beginners) | 6 credits | Done |
| 17 Dec 08:05 | sana@example.com | Plan renewal | ₹ 399 | Cancelled |

Older payments Maya sees on B07 are not on B16 (it starts on 17 Dec): the plan month on 12 Dec (₹ 399), the pack on 12 Nov (₹ 499) and the book on 21 Dec is on both.

## Prices, packs and the plan

| Item | Rupees | Dollars |
|---|---|---|
| Basic, 24 to 50 pages | ₹ 99 | $ 1.49 |
| Standard, 24 to 100 pages | ₹ 149 | $ 1.99 |
| Standard, 101 to 150 pages | ₹ 199 | $ 2.49 |
| Premium, 24 to 100 pages | ₹ 199 | $ 2.99 |
| Premium, 101 to 300 pages | ₹ 249 | $ 3.49 |
| Small pack, 20 credits | ₹ 199 | $ 2.99 |
| Standard pack, 60 credits | ₹ 499 | $ 6.99 |
| Large pack, 150 credits | ₹ 999 | $ 13.99 |
| Monthly plan, 40 credits a month | ₹ 399 | $ 4.99 |

Every price has been in force since 20 Dec except Standard, 101 to 150 pages: it was ₹ 179 and $ 2.29, and has been ₹ 199 and $ 2.49 since 23 Dec. Every B12 state that shows the price grid says so.

Credit prices of a book (sample): Basic 6, Standard 9, Premium 18. A rewrite costs 8 credits and a Check with AI 5. Free sign-up credits are set at 20 today; B13 shows the admin changing it to 25. Nothing on the sheet changes the plan price: B04 says only that a subscriber keeps their terms.

## Frames that are not "now"

- B04 "No plan yet" and "Registering the method": 12 Dec 20:05, balance 15. B04 "You are subscribed": 12 Dec 20:10, balance 55 (15 + 40). The other B04 frames are now.
- A11 "In progress" frame: 21 Dec 14:10, Weekend sourdough still being made; its "Watch it" link opens the A10 frame "Other order", the sourdough's own record.
- B08 second request form (the Hindi book, versions v1 order 10 Dec and v2 rewrite 20 Dec): 22 Dec 17:55, before the fix of the Hindi book's chapter 2 rewrite was asked. B09 "rewrite credits returned" is how that fix ended on 23 Dec 06:10. Now, that rewrite's window is closed (credits returned close it, f10 AC28), which B08 "Refused" says.
- B09 "credits returned" (alternative A): the Urdu book's fix, asked 22 Dec 09:30, ended 22 Dec 21:40.
- B09 "refund issued" (alternative B): how the sourdough fix running now would end if it failed (by 24 Dec 10:20). The running frames are now.
- B05 "pending" and B03 "pending": the pack bought on 23 Dec 10:02. B03 "credits added" is the same pack once it is confirmed: 42 + 60 = 102.
- B14 "after a grant": the 10 credits given in the form, 42 + 10 = 52. It is an alternative future, like every refund outcome on B15.

## Where each figure appears

Generated by a script that reads the built pages (`check_sample.py`, kept with the generator scripts outside the repository). A row says where the value must appear; "agrees" means every listed state contains it, and an "absent" row means none of the pages contains it.

| Figure | Value | Where | Result |
|---|---|---|---|
| Maya balance | Balance 42 credits | b07#success | agrees |
| Maya allowance left | Plan allowance 10 ends 12 Jan | b07#success | agrees |
| Maya never-expire | Never expire 32 | b07#success | agrees |
| Plan card allowance | 10 left | b04#progress | agrees |
| Plan ending allowance | 10 credits left | b04#ending | agrees |
| Paused: credits kept | 32 credits that never expire | b04#paused | agrees |
| Topbar before the plan, 12 Dec (credits that never expire then) | 15 credits English | b04#empty, b04#loading | agrees |
| Topbar with the allowance removed, now | 32 credits English | b04#paused, b04#recov | agrees |
| Balance after subscribing on 12 Dec (15 + 40) | now 55 | b04#success | agrees |
| Balance today in the topbar | 42 credits English | b04#progress, b03#recov, b07#progress | agrees |
| Pack on top of 42 | now 102 credits | b03#success | agrees |
| Admin grant on top of 42 | balance is now 52 | b14#granted | agrees |
| Ledger arithmetic maya@example.com | 50 -8 = 42 | B16 entries, B14 balance | agrees |
| Ledger arithmetic +91 98765 43210 | 10 +10 = 20 | B16 entries, B14 balance | agrees |
| Ledger arithmetic ravi@example.com | 0 +0 = 0 | B16 entries, B14 balance | agrees |
| Ledger arithmetic sana@example.com | 12 +0 = 12 | B16 entries, B14 balance | agrees |
| Ledger arithmetic dev@example.com | 7 +8 = 15 | B16 entries, B14 balance | agrees |
| Ledger count in B16 | 16 entries | b16#success | agrees |
| Ledger count on the home | 16 entries | b11#success | agrees |
| Accounts count | 5 accounts | b14#success, b11#success | agrees |
| Books count | 10 books | b14#success, b11#success | agrees |
| Books of maya@example.com | 4 = column 4 | B14 list | agrees |
| Books of +91 98765 43210 | 1 = column 1 | B14 list | agrees |
| Books of ravi@example.com | 2 = column 2 | B14 list | agrees |
| Books of sana@example.com | 2 = column 2 | B14 list | agrees |
| Books of dev@example.com | 1 = column 1 | B14 list | agrees |
| Plan paid 12 Dec, month 12 Dec to 12 Jan | Plan month: 12 Dec to 12 Jan | b06#success | agrees |
| Plan receipt date | 12 Dec 2026 | b06#success | agrees |
| Pack receipt date | 12 Nov 2026 | b06#success | agrees |
| Book receipt date | 21 Dec 2026 | b06#success | agrees |
| Payments list dates | 12 Dec Plan month ₹ 399 | b07#success | agrees |
| Renewal | Next renewal 12 Jan | b04#progress, b04#success | agrees |
| Renewal on the account | renews 12 Jan | b14#success | agrees |
| Old plan dates | absent: 28 Nov | b01, b02, b03, b04, b05, b06, b07, b08, b09, b10, b11, b12, b13, b14, b15, b16, b17, b18, b19, b20 | agrees |
| Old renewal date | absent: (renew|Renewal|Ends on)[^.]{0,30}28 Dec | b01, b02, b03, b04, b05, b06, b07, b08, b09, b10, b11, b12, b13, b14, b15, b16, b17, b18, b19, b20 | agrees |
| Price change on 20 Dec only on the sheet | absent: ₹ 449 | b01, b02, b03, b04, b05, b06, b07, b08, b09, b10, b11, b12, b13, b14, b15, b16, b17, b18, b19, b20 | agrees |
| Book window end: Weekend sourdough (delivered 21 Dec 14:30 + 168 h) | 28 Dec 14:30 | b08#progress, b09#success | agrees |
| Book window end: The Hindi book (delivered 10 Dec 15:00 + 168 h) | 17 Dec 15:00 | b08#progress, b09#fatalr | agrees |
| Book window end: Growing vegetables (delivered 1 Dec 14:30 + 168 h) | 8 Dec 2026, 14:30 | b08#recov | agrees |
| Rewrite window end: chapter 2 of the Hindi book (20 Dec 18:10 + 168 h) | 27 Dec 18:10 | b08#progress, b09#fatalr | agrees |
| Rewrite window end: chapter 2 of Growing vegetables (5 Dec 10:40 + 168 h) | 12 Dec 10:40 | b15#success, b15#o4 | agrees |
| No stale "window is open" on the 5 Dec rewrite | absent: window is open | b15#success, b15#progress | agrees |
| Standard 24 to 100 = ₹ 149 | ₹ 149 | b01#success, b05#empty, b06#success, b07#success, b09#fatalm, b15#o2 | agrees |
| Pack 60 = ₹ 499 | ₹ 499 | b01#success, b03#list, b05#pack, b07#progress | agrees |
| Pack 60 = 499 in the admin form | 60 499 6.99 | b12#success | agrees |
| Plan = ₹ 399 | ₹ 399 | b01#success, b04#progress, b06#success | agrees |
| Premium 120 pages paid 18 credits | 18 credits | b15#success, b15#o1, b17#success | agrees |
| Urdu book 9 credits in the failure frame | 9 credits | b09#fatal | agrees |
| Hindi rewrite 8 credits in the failure frame | 8 credits | b09#fatalr | agrees |
| B09 A does not claim 18 credits | absent: 18 credits | b09#fatal | agrees |
| Too-old refund: Basic ₹ 99 paid 2 Jun | ₹ 99, 2 Jun | b15#o3 | agrees |
| Sana joined 2 Jun | 2 Jun | b14#success | agrees |
| B17 Empty: a chosen order with no costs | Chess for beginners.*Ended, credits returned.*No costs yet ₹ 0.00 Total cost ₹ 0.00 | b17#empty | agrees |
| A11: Chess is an ended order with no file | Chess for beginners.*no file.*Nothing to download | a11#success | agrees |
| Chess is not a book in B14 | absent: Chess for beginners | b14#success, b14#empty | agrees |
| B12 Standard 101 to 150 in force since 23 Dec (was 179) | Standard 101 to 150 pages 199 2.49 in force since 23 Dec \(was ₹ 179 and \$ 2.29 ?\) | b12#progress, b12#recov, b12#success, b12#phone | agrees |
| B08 Hindi book history shows v1 and v2 | v1 · Order · 10 Dec v2 · Rewrite with AI · 20 Dec | b08#progress, b08#phone | agrees |
| B08 Refused: Hindi rewrite window closed, 8 credits back | 8 credits for the rewrite of chapter 2 of the Hindi book came back on 23 Dec 06:10 | b08#recov | agrees |
| B08 Refused names no window of another book | absent: until 27 Dec 18:10 | b08#recov | agrees |
| Old title | absent: Soil basics | b01, b02, b03, b04, b05, b06, b07, b08, b09, b10, b11, b12, b13, b14, b15, b16, b17, b18, b19, b20 | agrees |
| Latin Hindi title | absent: Kheti ki | b01, b02, b03, b04, b05, b06, b07, b08, b09, b10, b11, b12, b13, b14, b15, b16, b17, b18, b19, b20 | agrees |
| Chess under an admin fix | absent: Chess for beginners (admin | b01, b02, b03, b04, b05, b06, b07, b08, b09, b10, b11, b12, b13, b14, b15, b16, b17, b18, b19, b20 | agrees |
| Pay screens use the sourdough, not the 120-page book | absent: Growing vegetables | b05#empty, b05#success, b05#progress, b06#success | agrees |
| Overdue count | 2 orders or fixes, 1 file | b11#success | agrees |
| Overdue list count | (2) | b18#progress | agrees |
| Findings count | Findings: 1 | b11#progress | agrees |
| Finding date | 2 Jun | b19#success | agrees |
| Free sign-up credits (current setting) | 20 free credits | b11#success | agrees |
| Wordings | 27 wordings, 4 waiting | b11#success | agrees |
| Wordings waiting | Translations waiting for you (4) | b20#progress | agrees |
| Running rewrite is the chapter 4 one, 8 credits | chapter 4 started 23 Dec 10:58 | b15#progress | agrees |
| Running rewrite in the ledger | 23 Dec 10:58 maya@example.com Credits spent: rewrite, chapter 4 | b16#success | agrees |
| Costs total with the running rewrite | ₹ 39.30 | b17#success | agrees |
| Credits paid total | 39 credits | b17#success | agrees |
| Sourdough fix running (B09, B11, B18) | 23 Dec 10:20 | b09#progress, b11#progress, b18#progress | agrees |
| B14 every state: Maya has 4 books | 4 in each user row and detail | b14, all states | agrees |
| B16: Chess spend is in the window | 18 Dec 10:00 maya@example.com Credits spent: an order (Chess for beginners) 6 credits | b16#success | agrees |
| B16: Chess return is in the window | 19 Dec 10:00 maya@example.com Credits returned: the order for Chess for beginners was not started in 24 hours, so no book was made 6 credits | b16#success | agrees |
| B16: table rows equal the ledger | 16 = 16 rows | b16#success | agrees |
| B16 carries the entry count | 16 entries from 17 Dec 00:00 | b16 | agrees |
| A11 version count: Growing vegetables on a  | 3 stated = 3, v-rows 3 | a11#success | agrees |
| A11 version count: बालकनी में सब्ज़ियाँ उगा | 2 stated = 2, v-rows 2 | a11#success | agrees |
| A11 version count: بالکونی میں سبزیاں اگانا | 1 stated = 1, v-rows 1 | a11#success | agrees |
| B08 Hindi book has v1 and v2 like A11 | v1 · Order · 10 Dec v2 · Rewrite with AI · 20 Dec | b08#progress | agrees |
| A11 link "Weekend sourdough" -> a10-order-progress.html#s-sour is about the same order | Weekend sourdough | a10-order-progress.html#s-sour | agrees |
| A11 link "Growing vegetables on a balcony" -> a12-book-page.html is about the same order | Growing vegetables on a balcony | a12-book-page.html | agrees |
| A11 link "Chess for beginners" -> a10-order-progress.html#s-fatalz is about the same order | Chess for beginners | a10-order-progress.html#s-fatalz | agrees |
| A11 link "Growing vegetables on a balcony" -> a12-book-page.html is about the same order | Growing vegetables on a balcony | a12-book-page.html | agrees |
| A11 link "Growing vegetables on a balcony" -> a12-book-page.html is about the same order | Growing vegetables on a balcony | a12-book-page.html | agrees |
| A11 link "Growing vegetables on a balcony" -> a12-book-page.html is about the same order | Growing vegetables on a balcony | a12-book-page.html | agrees |
| B13 retired style: short pill | Retired Books already made keep it | b13#success | agrees |
| B13: the long pill is gone | absent: Retired: books keep it | b13#success | agrees |
| No spec ids in UI text of a01 | none inside frames | a01-public-home.html | agrees |
| No spec ids in UI text of a02 | none inside frames | a02-sign-up.html | agrees |
| No spec ids in UI text of a03 | none inside frames | a03-sign-in.html | agrees |
| No spec ids in UI text of a04 | none inside frames | a04-links-and-password-reset.html | agrees |
| No spec ids in UI text of a05 | none inside frames | a05-account-settings.html | agrees |
| No spec ids in UI text of a06 | none inside frames | a06-delete-account.html | agrees |
| No spec ids in UI text of a07 | none inside frames | a07-order-form.html | agrees |
| No spec ids in UI text of a08 | none inside frames | a08-order-summary-and-price.html | agrees |
| No spec ids in UI text of a09 | none inside frames | a09-free-preview.html | agrees |
| No spec ids in UI text of a10 | none inside frames | a10-order-progress.html | agrees |
| No spec ids in UI text of a11 | none inside frames | a11-my-library.html | agrees |
| No spec ids in UI text of a12 | none inside frames | a12-book-page.html | agrees |
| No spec ids in UI text of a13 | none inside frames | a13-link-or-access-refused.html | agrees |
| No spec ids in UI text of a14 | none inside frames | a14-editor.html | agrees |
| No spec ids in UI text of a15 | none inside frames | a15-image-swap.html | agrees |
| No spec ids in UI text of a16 | none inside frames | a16-rewrite-with-ai.html | agrees |
| No spec ids in UI text of a17 | none inside frames | a17-check-with-ai.html | agrees |
| No spec ids in UI text of a18 | none inside frames | a18-notices.html | agrees |
| No spec ids in UI text of b01 | none inside frames | b01-prices.html | agrees |
| No spec ids in UI text of b02 | none inside frames | b02-billing-country.html | agrees |
| No spec ids in UI text of b03 | none inside frames | b03-credit-packs.html | agrees |
| No spec ids in UI text of b04 | none inside frames | b04-monthly-plan.html | agrees |
| No spec ids in UI text of b05 | none inside frames | b05-pay.html | agrees |
| No spec ids in UI text of b06 | none inside frames | b06-receipt.html | agrees |
| No spec ids in UI text of b07 | none inside frames | b07-billing-and-balance.html | agrees |
| No spec ids in UI text of b08 | none inside frames | b08-request-a-fix.html | agrees |
| No spec ids in UI text of b09 | none inside frames | b09-fix-progress-and-result.html | agrees |
| No spec ids in UI text of b10 | none inside frames | b10-admin-gate.html | agrees |
| No spec ids in UI text of b11 | none inside frames | b11-admin-home.html | agrees |
| No spec ids in UI text of b12 | none inside frames | b12-admin-prices-packs-and-plan.html | agrees |
| No spec ids in UI text of b13 | none inside frames | b13-admin-settings.html | agrees |
| No spec ids in UI text of b14 | none inside frames | b14-admin-users-and-books.html | agrees |
| No spec ids in UI text of b15 | none inside frames | b15-admin-book.html | agrees |
| No spec ids in UI text of b16 | none inside frames | b16-admin-payments-and-credits.html | agrees |
| No spec ids in UI text of b17 | none inside frames | b17-admin-costs.html | agrees |
| No spec ids in UI text of b18 | none inside frames | b18-admin-overdue-list.html | agrees |
| No spec ids in UI text of b19 | none inside frames | b19-admin-findings-list.html | agrees |
| No spec ids in UI text of b20 | none inside frames | b20-admin-disclaimer-wording.html | agrees |
| Credit order never "Refunded in full" | absent: Refunded in full | b17#empty | agrees |
| B17 Empty calls Chess an order, not a book | Book or order Chess for beginners (maya@example.com), order | b17#empty | agrees |
| B17 Empty header says order | Order by maya@example.com. No book was made. | b17#empty | agrees |
| A11 Chess row: order ended, credits returned | Chess for beginners Order ended, no book was made · no file Credits returned | a11#success | agrees |
| A11 Chess row not called Refunded | absent: Chess for beginners Order ended, no book was made · no file Refunded | a11#success | agrees |
