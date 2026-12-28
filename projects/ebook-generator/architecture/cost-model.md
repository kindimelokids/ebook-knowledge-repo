# Cost model: ₹ per book per tier and type, and the prices it allows

> Card `p4-11-cost-model`, 2026-12-29. **Provisional** (owner, 2026-12-28, "local first"): text is DeepSeek
> `deepseek-flash` as measured by `p4-08`; images are placeholders locally and `UNVERIFIED` here until `p4-09` runs;
> hosting is `UNVERIFIED` until `p4-07` (ADR 0002 M1-M5). Every figure names its input (I1-I16) and its source row.
> This file sets no price: the owner does, in admin (card Out of scope). No API call was made for it.

## INDEX
1. [Answers](#answers) — read first
2. [Inputs](#inputs) — every number used, measured or `UNVERIFIED`, with its source row
3. [Text per book, per tier and type](#text-per-book-per-tier-and-type) — the arithmetic, three columns (AC1, AC5)
4. [The other lines per book](#the-other-lines-per-book) — rendering, messaging, images, storage, payment fees (AC2)
5. [Per book, per tier](#per-book-per-tier) — local now, and hosted at 100 and 1,000 books a month
6. [Refunds and failed books](#refunds-and-failed-books) (AC2)
7. [The sign-up credit loop](#the-sign-up-credit-loop) (AC4)
8. [Prices the owner could set](#prices-the-owner-could-set) — options at stated margins, ₹ and $ (AC3)
9. [Basic's image count and text budget](#basics-image-count-and-text-budget) — for ADR 0004's release bar
10. [UNVERIFIED, and what settles each](#unverified-and-what-settles-each) (AC2)
11. [Owner questions](#owner-questions) — delegated answers, for the `p4-12` bulk review

## Answers

| Question | Answer |
|---|---|
| Basic (50 pages), text, at peak price | Measured **₹0.58–11.35**, mean ₹5.79. All chapters written: mean **₹7.45** (max ₹15.34). Planning bound with page fit and Hindi's word count: mean **₹9.89**, ₹0.58–18.00 ([§3](#text-per-book-per-tier-and-type)). Off-peak is half |
| Premium (300 pages), text, at peak | Measured en ₹3.35–50.82, hi ₹6.01 and ₹62.00. All chapters: mean **₹40.85** (2 of 8 projected). Planning bound: mean **₹62.27**, ₹3.35–112.53 |
| Standard | **Not priced**: its maximum length is not set (SPEC §Left to Phase 4). Text runs ₹0.14–0.21 a page in both measured tiers, so Standard at L pages ≈ L × that, `UNVERIFIED` |
| Does N1 hold (≤ ₹10 to make a Basic book, text, images and rendering)? | **At peak, not for every type.** Text alone on the planning bound exceeds ₹10 for 5 of 8 types (both case books, both how-to, Hindi course). The mean (₹9.89) leaves ₹0.11 for images. Off-peak, the planning mean is ₹4.94, and every type leaves room for at least 2 of the cheapest images except Hindi course (₹9.00, none) |
| Does the ₹20 Basic price hold? | **Locally, at the mean, yes**: ₹9.89 + ₹0.47 Razorpay fee leaves a 48% margin. **Hosted at 100 books a month, no**: the database's $25 a month alone is ₹23.4 a book ([§5](#per-book-per-tier)) |
| Prices the owner could set | Basic ₹21 at 50% margin on the planning mean, local; ₹33 hosted at 1,000 a month; Premium ₹131 local, ₹143 hosted at 1,000. Every option is in [§8](#prices-the-owner-could-set) |
| Sign-up credit loop (f01 AC29) | Each loop is a free book: ≈ ₹10.2 at peak (Basic mean + one India code). Phone sign-ups are capped by L4 at ≈ ₹24,000 a day. **Google and email-link sign-ups have no cap.** A guard is needed. Recommended until one exists: sign-up credits set to 0 (OQ1, delegated) |

## Inputs

₹93.50 = $1: European Central Bank rate for 2026-12-28, from https://api.frankfurter.dev/v1/latest?base=USD&symbols=INR
(fetched 2026-12-28, I16). Every $ figure below is converted at this rate. ADR 0006 used ₹92.31 (18 Dec), and research R3
used it too; their ₹ figures are restated here at ₹93.50 (×1.0129). No GST on the sale is included: GST goes to an
accountant (HANDOFF 2026-12-23, ADR 0001's accountant questions AQ). Razorpay's 18% GST on its own fee is included.

| # | Input | Value | Status | Source row |
|---|---|---|---|---|
| I1 | Text ₹ per book, 14 books, peak, `deepseek-flash` thinking off | per book, [§3](#text-per-book-per-tier-and-type) column A | measured 2026-12-28 | `prototypes/ai-cost/README.md` §Cost per book, table rows 1-15 |
| I2 | Units written / planned per book | ditto | measured | same table, "Units written / planned" |
| I3 | Premium Hindi case ≈ ₹73, how-to ≈ ₹39 | projected from the Basic twin | `UNVERIFIED` (not run) | same table, last two rows |
| I4 | Off-peak = half of peak | DeepSeek price list | published, read 2026-12-28 | ai-cost README §The arithmetic; https://api-docs.deepseek.com/quick_start/pricing |
| I5 | Words written ÷ words in the book, from the page-fit loop: highest 3-seed mean over biases −15% to +15% at 60 / 120 pages: workbook en 1.41 / 1.44, hi 1.26 / 1.65; how-to 1.70 / 2.14; case book 1.056 / 1.058 (part rewrites at +15%: 5.6%, 5.8%); picture book 1.00 (0 story rewrites) | per type and size, **never the pooled 1.44** (AC5) | measured, simulated writer | `prototypes/page-fit/README.md` §A writer biased one way, "What `p4-11` should use" items 1-2 (after `p4-03-page-fit.m2-gathered`) |
| I6 | Hindi books were asked for English words per page; laid-out pages hold 296 Hindi against 269 English words (+10%) | ×1.10 on Hindi text | `UNVERIFIED` (ADR 0004 B8) | `prototypes/page-fit/README.md` §Answers row 1; `adr/known-issues-adr.md` §4, round 1 #7 (+10%, not +20%) |
| I7 | Render, hosted, 200-page bench book × 3 runs: Chrome $0.00266, Typst $0.00060 | ₹0.25 / ₹0.06 a book | `UNVERIFIED` (laptop seconds × published rate) | `adr/0002-hosting-and-jobs.md` §Cost at 100 and 1,000 books, rows 1-2; `prototypes/renderer-bench/README.md` |
| I8 | Renders per book, worst over −15% to +15%: workbook up to 5, how-to 4, case 1, picture 2 | up to 5 / 3 = ×1.67 on I7 | measured, simulated writer | `prototypes/page-fit/README.md`, "What `p4-11` should use" item 1 |
| I9 | Database and files, hosted: $28.12 a month at 100 books, $56.65 at 1,000 (12 months kept) | $0.281 / $0.0567 a book = **₹26.27 / ₹5.30** | `UNVERIFIED` (published prices × assumed sizes) | `adr/0006-data-and-storage.md` §Cost at the expected scale, totals rows |
| I10 | Picture bytes at JPEG 95: photo 428-466 KB, flat art 133 KB (PNG 92), diagram 206 KB | for I9's 0.05 GB a book: a Basic book of 10 photos ≈ 4.6 MB of pictures | measured | `prototypes/print-files/README.md` §Answers rows 2-3 |
| I11 | Worker host | not priced | `UNVERIFIED` (M5) | `adr/0002-hosting-and-jobs.md` table row 4 |
| I12 | Razorpay, rupees: 2% + 18% GST on the fee = **2.36%** of the price; normal refunds free, fee kept | ₹0.47 of ₹20 | published, CONFIRMED | `adr/0001-payment-provider.md` E2, E5, E6 |
| I13 | PayPal, dollars: 4.40% + $0.30, 3.0% conversion spread; fee kept on refund | keeps 0.927 × P − $0.291 | published 28 Mar 2024, `UNVERIFIED` as today's (PQ1) | `adr/0001-payment-provider.md` E25 |
| I14 | Images: ten cost ₹6.5-46.5 at list price (₹6.58-47.10 at I16) | ₹0.66-4.71 a picture | price CONFIRMED; count per tier and the model `UNVERIFIED` (`p4-09`) | `adr/0005-image-ai.md` Q3, E15; research/INDEX.md R3 |
| I15 | Messaging: email ₹0.018 a book (receipt + ready); phone-only ₹0.59-1.18; a sign-up code ₹0.295 (India), ₹1.77 (US) | per book | published, `UNVERIFIED` abroad | `adr/0008-email-and-sms.md` §Cost lines (:192-195); `adr/0007-sign-in.md` §Limits |
| I16 | ₹93.50 = $1 | — | ECB via Frankfurter, 2026-12-28 | URL above |

## Text per book, per tier and type

**A**: measured, I1. **B**: all chapters written = A × planned ÷ written units (I2), the method ai-cost README uses
for N1 (its ₹15.34, ₹12.98 and ₹12.97). **C**: planning bound = B × I5 for the type and size × 1.10 if Hindi (I6).
Basic (50 pages) takes I5's 60-page figure. Premium (300 pages) takes the 120-page one, the largest measured, so
Premium's C is `UNVERIFIED` beyond 120 pages. C counts every rewritten chapter at its full cost, judge calls included.
This is an upper bound: the page-fit rewrites and `p4-08`'s length retries partly overlap.

| Tier | Type, language | A ₹ peak | Units | B ₹ | × I5 | × I6 | **C ₹ peak** | C off-peak |
|---|---|---|---|---|---|---|---|---|
| Basic | course, en | 4.08 | 7 / 7 | 4.08 | 1.41 | — | **5.75** | 2.88 |
| Basic | case, en | 7.67 | 4 / 8 | 15.34 | 1.056 | — | **16.20** | 8.10 |
| Basic | how-to, en | 4.20 | 4 / 6 | 6.30 | 1.70 | — | **10.71** | 5.36 |
| Basic | picture, en | 0.58 | 8 / 8 | 0.58 | 1.00 | — | **0.58** | 0.29 |
| Basic | course, hi | 11.13 | 6 / 7 | 12.98 | 1.26 | 1.10 | **18.00** | 9.00 |
| Basic | case, hi | 11.35 | 7 / 8 | 12.97 | 1.056 | 1.10 | **15.07** | 7.53 |
| Basic | how-to, hi | 6.14 | 6 / 6 | 6.14 | 1.70 | 1.10 | **11.48** | 5.74 |
| Basic | picture, hi | 1.17 | 8 / 8 | 1.17 | 1.00 | 1.10 | **1.29** | 0.64 |
| **Basic** | **mean of 8** | 5.79 | | **7.45** | | | **9.89** | **4.94** |
| Premium | course, en | 30.29 | 43 / 45 | 31.70 | 1.44 | — | **45.65** | 22.82 |
| Premium | case, en | 50.82 | 32 / 50 | 79.41 | 1.058 | — | **84.01** | 42.01 |
| Premium | how-to, en | 30.61 | 35 / 37 | 32.36 | 2.14 | — | **69.25** | 34.62 |
| Premium | picture, en | 3.35 | 51 / 51 | 3.35 | 1.00 | — | **3.35** | 1.68 |
| Premium | course, hi | 62.00 | 43 / 43 | 62.00 | 1.65 | 1.10 | **112.53** | 56.27 |
| Premium | case, hi | ≈ 73 `UNVERIFIED` | not run | 73 | 1.058 | 1.10 | **84.96** `UNVERIFIED` | 42.48 |
| Premium | how-to, hi | ≈ 39 `UNVERIFIED` | not run | 39 | 2.14 | 1.10 | **91.81** `UNVERIFIED` | 45.90 |
| Premium | picture, hi | 6.01 | 51 / 51 | 6.01 | 1.00 | 1.10 | **6.61** | 3.31 |
| **Premium** | **mean of 8** | | | **40.85** | | | **62.27** | **31.14** |

Worked, Basic how-to, Hindi: 6.14 × 6 ÷ 6 = 6.14; × 1.70 (I5, how-to, 60 pages) = 10.44; × 1.10 (I6) = **₹11.48**.
A itself is tokens × price: e.g. course-workbook-basic-en (512 × 0.006 + 27,700 × 0.30 + 29,436 × 1.20) ÷ 10⁶ =
$0.043636 × 93.50 = ₹4.08 (ai-cost README §The arithmetic). I5 has no Hindi how-to figure, so the English how-to figure
is used for both. I5's case-book figure is part rewrites only.

**Why peak.** Orders arrive at any hour, and N2 allows 30 minutes, so a book cannot wait for off-peak. Peak is the
planning price, as in ADR 0004 §Each tier, measured. Off-peak is the floor.

**Languages.** Only en and hi are measured. The other seven (SPEC's nine) are `UNVERIFIED`. Hindi used 3.11-3.30 output
tokens per word against English's 1.46-2.05 (ai-cost README §Answers). An Indic or Arabic-script book is likely nearer
the Hindi rows, but no run shows it.

## The other lines per book

| Line | Locally now | Hosted | Status |
|---|---|---|---|
| Rendering | ₹0 cash (this Mac) | Chrome ₹0.25 (I7) × up to 1.67 (I8) = **₹0.42**; Typst ₹0.06 × 1.67 = ₹0.09 | `UNVERIFIED`: M3 measures the engine on the host; the engine is `p4-13`'s choice |
| Messaging | ₹0 (local log) | email **₹0.018**; a phone-only buyer ₹0.59-1.18 (I15) | published |
| Images | ₹0 (placeholders) | n × ₹0.66-4.71 (I14); n per tier not set | `UNVERIFIED`: `p4-09`, and SPEC's image counts |
| Database and files | ₹0 cash | **₹26.27** a book at 100 a month, **₹5.30** at 1,000 (I9) | `UNVERIFIED`: M5 and real sizes (I10 gives picture bytes) |
| Worker host | ₹0 cash | not priced (I11) | `UNVERIFIED`: M5 |
| Payment fee, ₹ | — | **2.36%** of the price (I12) | published |
| Payment fee, $ | — | 4.40% + $0.30, then 3.0% spread (I13): **7.3% + $0.29** | `UNVERIFIED` today (PQ1) |

## Per book, per tier

Cost to make, at peak, on the planning bound C, images excluded (n = 0). Hosted adds rendering ₹0.42, email ₹0.018 and
I9. The worker host is not priced, so every hosted total is a lower bound.

| Tier | Locally now: mean (range) | Hosted, 1,000 a month: + ₹5.74 | Hosted, 100 a month: + ₹26.71 |
|---|---|---|---|
| Basic | **₹9.89** (₹0.58-18.00) | ₹15.62 (₹6.32-23.74) | ₹36.59 (₹27.29-44.71) |
| Premium | **₹62.27** (₹3.35-112.53) | ₹68.01 | ₹88.98 |
| Standard | not priced | — | — |

Hosted at 100 books a month, the database fee (I9's $25 of $28.12) alone is ₹23.4 a book. That is above the ₹20 Basic
price, as ADR 0006 OQ1 already records.

## Refunds and failed books

- **A refunded book** (normal refund, I12): the making cost is spent and the fee is not returned. Loss = C + 2.36% × P,
  e.g. Basic at ₹20: ₹9.89 + ₹0.47 = **₹10.36**. Instant refunds (₹7.99-14.99) were rejected (ADR 0001 A6). A PayPal
  refund keeps its fee (I13): loss = C + 7.3% × P + $0.29.
- **A failed book**: an attempt that fails the validator is made again, up to 3 more times. When every attempt has
  failed, or at 24 hours, the order is refunded (SPEC F3 failure modes, :95-97). Worst case: 4 attempts × C + fee.
  Basic at ₹20: 4 × 9.89 + 0.47 = **₹40.03**; Premium 4 × 62.27 = ₹249.08 + fee. A book delivered after k failed
  attempts costs (k + 1) × C.
- **Expected cost per delivered book** = C × (1 + attempts wasted per delivered book). How often an attempt fails is
  `UNVERIFIED`. `p4-08`'s per-chapter failure rates come from a looser rubric, with no whole-book validator and no
  release-bar model (ADR 0004). Each 10% of books needing one more attempt adds 10% to C. Settles: Phase 6/7 metering
  on the model that clears ADR 0004's bar.
- **Credits returned** after a failure (SPEC F9 R44) cost what was spent on the failed attempts, as above. The credit is
  not cash out.

## The sign-up credit loop

f01 AC29 lets a deleted account's Google login, address or phone sign up again as new. The admin sets free sign-up
credits (SPEC F1 step 3, F11). The loop is: sign up → order with the sign-up credits → delete → sign up again. **Each
turn is a free book.** It costs C plus the sign-up message, and the attacker pays nothing. Priced at peak, if the
sign-up credits buy one Basic book:

| Route | Cost per turn | Cap per day | Worst day |
|---|---|---|---|
| Phone, India | ₹9.89 + ₹0.295 code = **₹10.18** | L4's cheap part: ₹700 ÷ ₹0.295 = 2,372 codes (ADR 0007 §Limits) | **₹24,147** |
| Phone, US | ₹9.89 + ₹1.77 = ₹11.66 | 395 codes (same row) | ₹4,604 |
| Google, or the email link | ₹9.89 + ₹0.009 email | **none**: L4 counts only codes to new numbers, and "Google and the email link still make an account" (ADR 0007 L4) | unbounded |
| Premium credits instead | ₹62.27 + message | as above | ×6.3 |

So the sign-up credits need a guard. Per AC4, this is put to the owner as OQ1 below, recommended answer taken.

## Prices the owner could set

Options, not decisions. Margin m = (P − fee − cost) ÷ P, so P = cost ÷ (1 − 0.0236 − m) in rupees. In dollars, PayPal
keeps 0.927 × P − 0.291, so P = (cost$ + 0.291) ÷ (0.927 − m). Prices are before any GST on the sale, and are rounded
to the rupee or the cent.

| Tier, cost basis | Cost ₹ | 30% | 50% | 60% |
|---|---|---|---|---|
| Basic, all chapters B, mean, local | 7.45 | ₹11 | ₹16 | ₹20 |
| **Basic, planning C, mean, local** | **9.89** | **₹15** | **₹21** | **₹26** |
| Basic, C, mean, off-peak floor | 4.94 | ₹7 | ₹10 | ₹13 |
| Basic, C, dearest type (Hindi course) | 18.00 | ₹27 | ₹38 | ₹48 |
| Basic, C mean, hosted at 1,000 a month | 15.62 | ₹23 | ₹33 | ₹42 |
| Basic, C mean, hosted at 100 a month | 36.59 | ₹54 | ₹77 | ₹97 |
| Premium, B, mean, local | 40.85 | ₹60 | ₹86 | ₹109 |
| **Premium, C, mean, local** | **62.27** | **₹92** | **₹131** | **₹165** |
| Premium, C, dearest type (Hindi course) | 112.53 | ₹166 | ₹236 | ₹299 |
| Premium, C mean, hosted at 1,000 a month | 68.01 | ₹101 | ₹143 | ₹181 |
| Premium, C mean, hosted at 100 a month | 88.98 | ₹132 | ₹187 | ₹236 |
| **Basic, $, C mean** ($0.106) | — | $0.63 | $0.93 | $1.21 |
| **Premium, $, C mean** ($0.666) | — | $1.53 | $2.24 | $2.92 |

Worked, Basic at 50% on C: 9.89 ÷ (1 − 0.0236 − 0.50) = 9.89 ÷ 0.4764 = ₹20.76 → **₹21**. The SPEC's "about ₹20"
(C8) is a 48% margin on the local planning mean, and a loss hosted at 100 books a month (₹36.59 to make). One flat price per tier
undercharges the dear types: a Hindi course book at ₹21 loses money at peak. **Option**: the owner prices per type or
language, or prices on the dearest type. Packs and plans take the per-book cost above × the books they allow; their
sizes are the owner's (SPEC F9). The $0.30 fixed fee is 32% of a $0.93 Basic book (ADR 0001: "36% of a $1 book").

## Basic's image count and text budget

ADR 0004's release bar asks for text "within that tier's budget from `p4-11` (for Basic, N1 less images and
rendering)", and ADR 0004 says `p4-11` fixes the image count. **Text budget** = ₹10 − n × ₹0.66 (cheapest, I14) −
₹0.42 (hosted render, I7-I8):

| Basic images n | Text budget | Types within it on C, peak | On C, off-peak |
|---|---|---|---|
| 0 | ₹9.58 | 3: course en, both picture books | all 8 |
| **5 (recommended for planning)** | **₹6.29** | 3: course en (5.75), both picture books | 5: course en, both how-to, both picture |
| 10 | ₹2.99 | 2: both picture books | 3: course en, both picture books |

**Recommended planning figure: 5 images in a Basic book, text budget ₹6.29** (*owner-delegated 2026-12-29: recommended
option*, OQ2). 0 images makes N1 trivial and leaves the image feature (F6) empty in Basic. 10 images leaves under ₹3 for
text, which only the English course book meets, and only off-peak. This figure feeds ADR 0004's bar. Feature 06 and `p4-09` set the
product's real count. If they choose more, the text budget shrinks by ₹0.66 for each image. Either way, Basic at peak
clears ₹6.29 only for three types today, so ADR 0004's B1-B4 (fewer retries, length control) must cut text cost by
41-65% on the words books, or Basic plans on the cheapest images and off-peak, which N2 does not allow.

## UNVERIFIED, and what settles each

| Item | Why `UNVERIFIED` | What settles it |
|---|---|---|
| Premium Hindi case and how-to (I3) | not run (budget cap) | run them: ≈ $0.60 billed off-peak (₹73 + ₹39 projected at peak, ÷ 2, ÷ 93.50) when paid calls resume |
| Page-fit multipliers (I5) beyond 120 pages, and for the real bias | simulated writer; `p4-08`'s real overshoot was +1% to +75% (words written / asked), partly outside I5's ±15% | `fit_bias.py WORK RESULTS <b>` at the measured b, locally, free (page-fit README item 4); or the B1-B4 rerun with a page-fit loop |
| Hindi word-count correction (I6) | arithmetic | `layout` fixes Hindi's words per page; ADR 0004 B8 |
| Other seven languages | not run | one Basic book ≈ $0.03 billed (Basic stage $0.2477 ÷ 8); the 4 types ≈ $0.12 a language |
| Text on any model that clears ADR 0004's bar | `deepseek-flash` is not cleared; B1-B9 untested | ADR 0004 B1-B4 rerun ≈ $0.25 (deferred, no paid calls); B6 other providers (owner's keys) |
| Images (I14) | count and model not chosen | `p4-09`, feature 06 |
| Rendering hosted (I7) | laptop seconds × published rate | ADR 0002 M3 |
| Database, files, worker (I9, I11) | published prices × assumed sizes; worker not priced | ADR 0002 M5 (`p4-07`); ADR 0006's S and D measured in Phase 6 |
| PayPal fees (I13) | page dated 28 Mar 2024 | first live dollar payment (ADR 0001 PQ1) |
| Failure rate per book | no whole-book validator run on a cleared model | Phase 6/7 metering (F11 admin costs) |
| GST on the sale | for an accountant | ADR 0001 AQ; owner |
| Standard | maximum length not set | SPEC §Left to Phase 4; then L × the per-page figure, then one run |

## Owner questions

Answered on the owner's autopilot instruction, each **owner-delegated 2026-12-29: recommended option**, for the bulk
review at the `p4-12` gate.

- **OQ1 (AC4; F9 and F1).** "Each sign-up credit grant can be had again by deleting the account and signing up anew
  (f01 AC29). Phone sign-ups are capped by L4 at about ₹24,000 a day; Google and email are not capped. Do sign-up
  credits need a guard?" Options: **(a) yes; keep free sign-up credits at 0 in admin until feature 09 specifies a
  guard (recommended)**: no spec change, reversible in admin, no cost. (b) A guard that remembers a deleted identifier
  (a keyed hash) and grants no second sign-up credit. It needs a legal reading against R14 and R48 (deletion keeps
  only what the law requires). (c) Sign-up credits buy only the table of contents and chapter 1 (SPEC F2 step 4's
  preview), never a whole book. Recommended (a), weighed against (b)'s legal question and (c)'s change to F9.
  Follow-up for Phase 5: the guard goes into feature 09's plan.
- **OQ2 (ADR 0004, SPEC "image counts per tier").** "How many images should a Basic book plan for?" Options: 0, **5
  (recommended)**, 10 ([§9](#basics-image-count-and-text-budget)). It is a planning figure for ADR 0004's text budget.
  Feature 06 and `p4-09` decide the product's count.
- **OQ3 (AC3).** "One price per tier, or per type and language?" Options: **(a) per tier, set on the planning mean,
  with the admin's per-book cost (F11) watched for the dear types (recommended)**; (b) per type and language; (c) per
  tier on the dearest type. (a) keeps the SPEC's three tiers and "about ₹20" for Basic. (b) adds price lines the SPEC
  does not have. (c) prices Basic at ₹38, against C8.
