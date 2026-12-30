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
10. [What the Phase 5 plans added](#what-the-phase-5-plans-added) — the picture rule per type, `p4-09`'s ceiling per type, downloads, regeneration, calibration
11. [UNVERIFIED, and what settles each](#unverified-and-what-settles-each) (AC2)
12. [Owner questions](#owner-questions) — delegated answers, for the owner's next gate; OQ4 flagged, not answered
13. [Quality checks](cost-model-quality-checks.md) — in a file of its own: feature-04's checks break N1, C8 and both prices; OQ4's options

## Answers

| Question | Answer |
|---|---|
| Basic (50 pages), text, at peak price | Measured **₹0.58-11.35**, mean ₹5.79. All chapters written: mean **₹7.45** (max ₹15.34). Planning figure C, with page fit at the measured writer bias and Hindi's word count: mean **₹10.98**, ₹0.58-17.27 ([§3](#text-per-book-per-tier-and-type)). **C is `UNVERIFIED` and not a ceiling**: 4 of 8 Basic books overshoot beyond the tested +25%, and fixing the chapters kept failing is not costed. Off-peak is half |
| Premium (300 pages), text, at peak | Measured en ₹3.35-50.82, hi ₹6.01 and ₹62.00. All chapters: mean **₹40.85** (2 of 8 projected). Planning figure C: mean **₹58.11**, ₹3.35-89.70, `UNVERIFIED` as for Basic |
| Standard | **Not priced**: its maximum length is not set (SPEC §Left to Phase 4). Text runs ₹0.14-0.22 a page in both measured tiers (B and C), so Standard at L pages ≈ L × that, `UNVERIFIED` |
| Does N1 hold (≤ ₹10 to make a Basic book, text, images and rendering)? | **At peak, no**: the planning mean (₹10.98) is over ₹10 on text alone, and so are 5 of 8 types (both case books, both how-to, Hindi course). Off-peak, the mean is ₹5.49, and every type leaves room for at least 1 of the cheapest images. **With feature-04's quality checks, a paying Basic Course book misses N1 and C8 at peak and off-peak**: English ₹34.18 / ₹17.09, Hindi ₹64.29 / ₹32.15 on text and checks alone, modelled, `UNVERIFIED` ([quality checks](cost-model-quality-checks.md)) |
| Does the ₹20 Basic price hold? | **Locally, at the mean, yes**: ₹10.98 + ₹0.47 Razorpay fee leaves a 43% margin. **Hosted at 100 books a month, no**: the database's $25 a month alone is ₹23.4 a book ([§5](#per-book-per-tier)). **With the quality checks, no, even locally**: a paying Basic English Course book costs ₹34.18 to make at peak, a loss of ₹11.72 at ₹23 (modelled, `UNVERIFIED`) |
| Prices the owner could set | Basic ₹23 at 50% margin on the planning mean, local, or ₹35 hosted at 1,000 a month. Premium ₹122 local, or ₹135 hosted at 1,000. Every option is in [§8](#prices-the-owner-could-set) |
| Quality checks (feature-04 AC16, AC31-AC34, §I) | Add ₹29.77 (Basic en) to ₹557.86 (Premium hi) a Course book on D11's `v4-pro` judge, planning, `UNVERIFIED`: **N1, C8, ₹23 and ₹122 are all missed**, and OQ4's option (a) alone does not fix them. Closest without dropping a check: (a) with another company's cheap judge, Basic English ₹7.77 ([quality checks](cost-model-quality-checks.md), OQ4) |
| Sign-up credit loop (f01 AC29) | Each loop is a free book: ≈ ₹11.28 at peak (Basic mean + one India code). Phone sign-ups are capped by L4 at ≈ ₹27,000 a day. **Google and email-link sign-ups have no cap.** A guard is needed. Recommended until one exists: sign-up credits set to 0 (OQ1, delegated) |

## Inputs

₹93.50 = $1: European Central Bank rate for 2026-12-28, from https://api.frankfurter.dev/v1/latest?base=USD&symbols=INR
(fetched 2026-12-28, I16). Every $ figure below is converted at this rate. ADRs 0005-0008 and research R3 used ₹92.31
(18 Dec); their ₹ figures are restated here × 93.50 / 92.31 = × 1.0129. No GST on the sale is included: GST goes to an
accountant (HANDOFF 2026-12-23, ADR 0001's accountant questions AQ). Razorpay's 18% GST on its own fee is included.

| # | Input | Value | Status | Source row |
|---|---|---|---|---|
| I1 | Text ₹ per book, 14 books, peak, `deepseek-flash` thinking off | per book, [§3](#text-per-book-per-tier-and-type) column A | measured 2026-12-28 | `prototypes/ai-cost/README.md` §Cost per book, table rows 1-15 |
| I2 | Units written / planned per book, and words written / words asked for those units (the writer's bias b) | per book, §3 | measured | same table, "Units" and "Words" columns |
| I3 | Premium Hindi case ≈ ₹73, how-to ≈ ₹39 | projected from the Basic twin | `UNVERIFIED` (not run) | same table, last two rows |
| I4 | Off-peak = half of peak. Peak is 01:00-04:00 and 06:00-10:00 UTC, Monday to Friday: 35 of 168 hours a week | DeepSeek price list | published, read 2026-12-28 | ai-cost README §The arithmetic; https://api-docs.deepseek.com/quick_start/pricing |
| I5 | Words written ÷ words in the book from the page-fit loop, per type and size, **never the pooled 1.44** (AC5), at **the tested bias of the same sign and at least as large as the measured b** (page-fit README item 4). Values at 60 / 120 pages from `ac2_bias_books.csv` (3-seed means): workbook en +25% 1.08 / 1.54; workbook hi +5% 1.13, +10% 1.11 (120); how-to +25% 2.46 / 2.02; case book (part rewrites ÷ first words, `ac2_bias_parts.csv`, 15-run means) +25% 1.126 / 1.117; picture book 1.00 at any bias (0 story rewrites) | §3 | measured on a simulated writer; **`UNVERIFIED` beyond +25%**, where +25% is used as a floor | `prototypes/page-fit/README.md` §A writer biased one way, "What `p4-11` should use" items 1, 2, 4 (after `p4-03-page-fit.m2-gathered`); the CSVs beside it |
| I6 | Hindi books were asked for English words per page; laid-out pages hold 296 Hindi against 269 English words (+10%) | ×1.10 on Hindi text | `UNVERIFIED` (ADR 0004 B8) | `prototypes/page-fit/README.md` §Answers row 1; `adr/known-issues-adr.md` §4, round 1 #7 (+10%, not +20%) |
| I7 | Render, hosted, 200-page bench book × 3 runs (2 fit renders + 1 contents render): Chrome $0.00266, Typst $0.00060 | ₹0.25 / ₹0.06 | `UNVERIFIED` (laptop seconds × published rate) | `adr/0002-hosting-and-jobs.md` §Cost at 100 and 1,000 books, rows 1-2 and :174-175; `prototypes/renderer-bench/README.md` |
| I8 | Fit renders per book, worst over −15% to +25%: up to 5 (6 at +25%), plus the contents render | up to 6 / 3 = ×2 on I7; Premium (300 pages) × 300 / 200 | measured, simulated writer | `prototypes/page-fit/README.md` table and item 1; `adr/known-issues-adr.md` §ADR 0002 #7 |
| I9 | Database and files, hosted: $28.12 a month at 100 books, $56.65 at 1,000 (12 months kept) | $0.2812 / $0.05665 a book = **₹26.29 / ₹5.30** | `UNVERIFIED` (published prices × assumed sizes) | `adr/0006-data-and-storage.md` §Cost at the expected scale, totals rows |
| I10 | Picture bytes at JPEG 95: photo 428-466 KB, flat art 133 KB (PNG 92), diagram 206 KB | sizes behind I9's 0.05 GB a book: a Basic book of 10 photos ≈ 4.6 MB of pictures | measured | `prototypes/print-files/README.md` §Answers rows 2-3 |
| I11 | Worker host | not priced | `UNVERIFIED` (M5) | `adr/0002-hosting-and-jobs.md` table row 4 |
| I12 | Razorpay, rupees: 2% + 18% GST on the fee = **2.36%** of the price; normal refunds free, fee kept | ₹0.47 of ₹20 | published, CONFIRMED | `adr/0001-payment-provider.md` E2, E5, E6 |
| I13 | PayPal, dollars: 4.40% + $0.30, 3.0% conversion spread; fee kept on refund | keeps 0.9273 × P − $0.2910 | published 28 Mar 2024, `UNVERIFIED` as today's (PQ1) | `adr/0001-payment-provider.md` E25 |
| I14 | Images: ten cost ₹6.5-46.5 at list price (₹6.58-47.10 at I16) | ₹0.658-4.71 a picture | price CONFIRMED; count per tier and the model `UNVERIFIED` (`p4-09`) | `adr/0005-image-ai.md` Q3, E15; research/INDEX.md R3 |
| I15 | Messaging, restated: email ₹0.018 a book (receipt + ready); a phone-only buyer ₹0.60-1.20; a sign-up code ₹0.299 (India), ₹1.79 (US); a notice ₹0.896 (India) | per book | published, `UNVERIFIED` abroad | `adr/0008-email-and-sms.md` §Cost lines (:192-195); `adr/0007-sign-in.md` §Limits |
| I16 | ₹93.50 = $1 | — | ECB via Frankfurter, 2026-12-28 | URL above |

## Text per book, per tier and type

**A**: measured, I1. **B**: all chapters written = A × planned ÷ written units (I2), the method the ai-cost README uses
for N1 (its ₹15.34, ₹12.98 and ₹12.97). **C**: planning figure = B × I5 at the book's measured bias b × 1.10 if Hindi
(I6). Basic (50 pages) takes I5's 60-page figure. Premium (300 pages) takes the 120-page one, the largest measured.

**C is a planning figure, not a ceiling** (`UNVERIFIED`), for three reasons:
1. Of the 16 books, 8 overshoot beyond the tested +25% or were not run. For those, I5 at +25% is a floor.
2. B leaves out the cost of fixing the 73 chapters `p4-08` kept although they still failed the checks. Fixing them
   "would cost more again" (ai-cost README §Cost per book, paragraph after the table).
3. Page-fit rewrites and `p4-08`'s length retries partly overlap. This is the only reason C may be high.

The direction of the error is therefore not known; reasons 1-2 point up. What settles it is in
[§10](#unverified-and-what-settles-each).

| Tier | Type, language | A ₹ peak | Units | B ₹ | b measured → I5 at | × I5 | × I6 | **C ₹ peak** | C off-peak |
|---|---|---|---|---|---|---|---|---|---|
| Basic | course, en | 4.08 | 7 / 7 | 4.08 | +24% → +25% | 1.08 | — | **4.41** | 2.20 |
| Basic | case, en | 7.67 | 4 / 8 | 15.34 | +73% → +25% floor | 1.126 | — | **17.27** `UNVERIFIED` | 8.64 |
| Basic | how-to, en | 4.20 | 4 / 6 | 6.30 | +75% → +25% floor | 2.46 | — | **15.50** `UNVERIFIED` | 7.75 |
| Basic | picture, en | 0.58 | 8 / 8 | 0.58 | −29% → any | 1.00 | — | **0.58** | 0.29 |
| Basic | course, hi | 11.13 | 6 / 7 | 12.98 | +1% → +5% | 1.13 | 1.10 | **16.14** | 8.07 |
| Basic | case, hi | 11.35 | 7 / 8 | 12.97 | +47% → +25% floor | 1.126 | 1.10 | **16.06** `UNVERIFIED` | 8.03 |
| Basic | how-to, hi | 6.14 | 6 / 6 | 6.14 | +34% → +25% floor | 2.46 | 1.10 | **16.61** `UNVERIFIED` | 8.31 |
| Basic | picture, hi | 1.17 | 8 / 8 | 1.17 | −18% → any | 1.00 | 1.10 | **1.29** | 0.64 |
| **Basic** | **mean of 8** | 5.79 | | **7.45** | | | | **10.98** | **5.49** |
| Premium | course, en | 30.29 | 43 / 45 | 31.70 | +20% → +25% | 1.54 | — | **48.82** | 24.41 |
| Premium | case, en | 50.82 | 32 / 50 | 79.41 | +76% → +25% floor | 1.117 | — | **88.70** `UNVERIFIED` | 44.35 |
| Premium | how-to, en | 30.61 | 35 / 37 | 32.36 | +74% → +25% floor | 2.02 | — | **65.37** `UNVERIFIED` | 32.68 |
| Premium | picture, en | 3.35 | 51 / 51 | 3.35 | −18% → any | 1.00 | — | **3.35** | 1.68 |
| Premium | course, hi | 62.00 | 43 / 43 | 62.00 | +10% → +10% | 1.11 | 1.10 | **75.70** | 37.85 |
| Premium | case, hi | ≈ 73 `UNVERIFIED` | not run | 73 | twin +47% → +25% floor | 1.117 | 1.10 | **89.70** `UNVERIFIED` | 44.85 |
| Premium | how-to, hi | ≈ 39 `UNVERIFIED` | not run | 39 | twin +34% → +25% floor | 2.02 | 1.10 | **86.66** `UNVERIFIED` | 43.33 |
| Premium | picture, hi | 6.01 | 51 / 51 | 6.01 | → any | 1.00 | 1.10 | **6.61** | 3.31 |
| **Premium** | **mean of 8** | | | **40.85** | | | | **58.11** | **29.06** |

Worked, Basic how-to, Hindi: b = 7,791 ÷ 5,796 − 1 = +34%. The tested bias of the same sign and at least as large is
+25%, the largest, so this is a floor. B = 6.14 × 6 ÷ 6 = 6.14; × 2.46 (how-to, 60 pages, +25%) = 15.10; × 1.10 (I6) =
**₹16.61**. A itself is tokens × price, e.g. course-workbook-basic-en (512 × 0.006 + 27,700 × 0.30 + 29,436 × 1.20)
÷ 10⁶ = $0.043636 × 93.50 = ₹4.08 (ai-cost README §The arithmetic). I5 has no Hindi how-to figure, so English
how-to's is used. I5's case-book figure counts part rewrites only. I5 is not monotonic in b (how-to at 120 pages:
2.14 at +15%, 2.02 at +25%), one more reason C is not a bound.

**Why peak.** ADR 0004 plans on peak (§Each tier, measured), and so does this model. Peak covers 35 of 168 hours a
week (I4). In IST that is 06:30-09:30 and 11:30-15:30 on weekdays, Indian daytime. If orders arrived evenly across the
week, the average price would be 0.60 × peak. The real arrival pattern is unmeasured, so peak is the planning price and
off-peak the floor.

**Languages.** Only en and hi are measured. The other seven (SPEC's nine) are `UNVERIFIED`. Hindi used 3.11-3.30 output
tokens per word against English's 1.46-2.05 (ai-cost README §Answers). An Indic or Arabic-script book is likely nearer
the Hindi rows, but no run shows it.

## The other lines per book

| Line | Locally now | Hosted | Status |
|---|---|---|---|
| Rendering | ₹0 cash (this Mac) | Chrome ₹0.25 (I7) × 2 (I8) = **₹0.50** Basic (the 200-page bench, so high for 50 pages); × 1.5 for 300 pages = **₹0.75** Premium; Typst ₹0.12 / ₹0.18 | `UNVERIFIED`: M3 measures the engine on the host; the engine is `p4-13`'s choice |
| Messaging | ₹0 (local log) | email **₹0.018**; a phone-only buyer ₹0.60-1.20 (I15) | published |
| Images | ₹0 (placeholders) | n × ₹0.658-4.71 (I14); n per tier not set | `UNVERIFIED`: `p4-09`, and SPEC's image counts |
| Database and files | ₹0 cash | **₹26.29** a book at 100 a month, **₹5.30** at 1,000 (I9) | `UNVERIFIED`: M5 and real sizes (I10 gives picture bytes) |
| Worker host | ₹0 cash | not priced (I11) | `UNVERIFIED`: M5 |
| Payment fee, ₹ | — | **2.36%** of the price (I12) | published |
| Payment fee, $ | — | 4.40% + $0.30, then 3.0% spread (I13): **7.27% + $0.291** | `UNVERIFIED` today (PQ1) |

## Per book, per tier

Cost to make, at peak, on the planning figure C, images excluded (n = 0). Hosted adds rendering, email and I9: Basic
₹0.50 + 0.018 + I9, Premium ₹0.75 + 0.018 + I9. The worker host is not priced, so every hosted total is a lower bound.

| Tier | Locally now: mean (range) | Hosted, 1,000 a month | Hosted, 100 a month |
|---|---|---|---|
| Basic | **₹10.98** (₹0.58-17.27) | + ₹5.82 = ₹16.80 (₹6.40-23.09) | + ₹26.81 = ₹37.79 (₹27.39-44.08) |
| Premium | **₹58.11** (₹3.35-89.70) | + ₹6.07 = ₹64.18 | + ₹27.06 = ₹85.17 |
| Standard | not priced | — | — |

Hosted at 100 books a month, the database fee (I9's $25 of $28.12) alone is ₹23.4 a book. That is above the ₹20 Basic
price, as ADR 0006 OQ1 already records.

## Refunds and failed books

- **A refunded book** (normal refund, I12): the making cost is spent and the fee is not returned. Loss = C + 2.36% × P,
  e.g. Basic at ₹20: ₹10.98 + ₹0.47 = **₹11.45**. Instant refunds (₹7.99-14.99) were rejected (ADR 0001 A6). A PayPal
  refund keeps its fee (I13): loss = C + 7.27% × P + $0.291.
- **A failed book**: an attempt that fails the validator is made again, up to 3 more times. When every attempt has
  failed, or at 24 hours, the order is refunded (SPEC F3 failure modes, :95-97). Worst case: 4 attempts × C + fee.
  Basic at ₹20: 4 × 10.98 + 0.47 = **₹44.40**; Premium 4 × 58.11 = ₹232.45 + fee. A book delivered after k failed
  attempts costs (k + 1) × C.
- **Expected cost per delivered book** = C × (1 + attempts wasted per delivered book). How often an attempt fails is
  `UNVERIFIED`. `p4-08`'s per-chapter failure rates come from a looser rubric, with no whole-book validator and no
  release-bar model (ADR 0004). Each 10% of books needing one more attempt adds 10% to C. Settles: Phase 6/7 metering
  on the model that clears ADR 0004's bar.
- **Credits returned** after a failure (SPEC F9, R44) cost what was spent on the failed attempts, as above. The credit
  is not cash out.

## The sign-up credit loop

f01 AC29 lets a deleted account's Google login, address or phone number sign up afresh as a new account. The admin sets
free sign-up credits (SPEC F1 step 3, F11). The loop is: sign up → order with the sign-up credits → delete → sign up
again. **Each turn is a free book.** It costs C plus the messages, and the attacker pays nothing. Priced at peak, if the
sign-up credits buy one Basic book:

| Route | Cost per turn | Cap per day | Worst day |
|---|---|---|---|
| Phone, India | ₹10.98 + ₹0.299 code = **₹11.28** | L4's cheap part: ₹700 at ₹0.295 = 2,372 codes (ADR 0007 §Limits) | ₹26,761 + the ready and final texts (₹0.896 each, L6's notice share, at most ₹325 a day) ≈ **₹27,086** |
| Phone, US | ₹10.98 + ₹1.79 = ₹12.77 | 395 codes (same row) | ₹5,045 + up to ₹325 |
| Google, or the email link | ₹10.98 + ₹0.009 email | **none**: L4 counts only codes to new numbers, and "Google and the email link still make an account" (ADR 0007 L4) | unbounded |
| Premium credits instead | ₹58.11 + messages | as above | ×5.3 |

So the sign-up credits need a guard. Per AC4, this is put to the owner as OQ1 below, recommended answer taken.

## Prices the owner could set

These are options, not decisions. Margin m = (P − fee − cost) ÷ P, so in rupees P = cost ÷ (1 − 0.0236 − m). In
dollars PayPal keeps 0.9273 × P − 0.2910, so P = (cost$ + 0.2910) ÷ (0.9273 − m). Prices are before any GST on the
sale, rounded to the rupee or the cent. Because C is `UNVERIFIED` and not a ceiling ([§3](#text-per-book-per-tier-and-type)),
each margin is a target, not a guarantee.

| Tier, cost basis | Cost ₹ | 30% | 50% | 60% |
|---|---|---|---|---|
| Basic, all chapters B, mean, local | 7.45 | ₹11 | ₹16 | ₹20 |
| **Basic, planning C, mean, local** | **10.98** | **₹16** | **₹23** | **₹29** |
| Basic, C, mean, off-peak floor | 5.49 | ₹8 | ₹12 | ₹15 |
| Basic, C, dearest type (English case) | 17.27 | ₹26 | ₹36 | ₹46 |
| Basic, C mean, hosted at 1,000 a month | 16.80 | ₹25 | ₹35 | ₹45 |
| Basic, C mean, hosted at 100 a month | 37.79 | ₹56 | ₹79 | ₹100 |
| Premium, B, mean, local | 40.85 | ₹60 | ₹86 | ₹109 |
| **Premium, C, mean, local** | **58.11** | **₹86** | **₹122** | **₹154** |
| Premium, C, dearest type (Hindi case) | 89.70 | ₹133 | ₹188 | ₹238 |
| Premium, C mean, hosted at 1,000 a month | 64.18 | ₹95 | ₹135 | ₹171 |
| Premium, C mean, hosted at 100 a month | 85.17 | ₹126 | ₹179 | ₹226 |
| **Basic, $, C mean** ($0.117) | — | $0.65 | $0.96 | $1.25 |
| **Premium, $, C mean** ($0.622) | — | $1.45 | $2.14 | $2.79 |

Worked, Basic at 50% on C: 10.98 ÷ (1 − 0.0236 − 0.50) = 10.98 ÷ 0.4764 = ₹23.05, so **₹23**. The SPEC's "about ₹20"
(C8) is a 43% margin on the local planning mean, and a loss hosted at 100 books a month (₹37.79 to make).

A flat price per tier earns less on the dear types. At ₹23, the dearest Basic type (₹17.27) still clears ₹5.19 locally
but loses ₹0.63 hosted at 1,000 a month. **Option**: the owner prices per type or language, or prices on the dearest
type. Packs and plans take the per-book cost above × the books they allow; their sizes are the owner's (SPEC F9).

PayPal's whole take on a $0.96 Basic book is $0.36 (7.27% + $0.291), or 38%. ADR 0001 gives 36% on a $1 book for the
same three parts.

## Basic's image count and text budget

ADR 0004's release bar asks for text "within that tier's budget from `p4-11` (for Basic, N1 less images and
rendering)", and ADR 0004 says `p4-11` fixes the image count. **Text budget** = ₹10 − n × ₹0.658 (cheapest, I14) −
₹0.50 (hosted render, I7-I8):

| Basic images n | Text budget | Types within it on C, peak | On C, off-peak |
|---|---|---|---|
| 0 | ₹9.50 | 3: course en, both picture books | all 8 |
| **5 (recommended for planning)** | **₹6.21** | 3: course en (4.41), both picture books | 3: the same |
| 10 | ₹2.92 | 2: both picture books | 3: course en, both picture books |

These budgets exclude feature-04's quality checks: with the checks as specified no Course book fits them ([quality checks](cost-model-quality-checks.md)).

**Recommended planning figure: 5 images in a Basic book, text budget ₹6.21** (*owner-delegated 2026-12-29: recommended
option*, OQ2). 0 images makes N1 easy but leaves the image feature (F6) empty in Basic. 10 images leaves under ₹3 for
text, which only the English course book and the picture books meet, and the course book only off-peak. This figure
feeds ADR 0004's bar. Feature 06 and `p4-09` set the product's real count; each image above 5 takes ₹0.66 from the text
budget. Either way, Basic at peak clears ₹6.21 for only three types today. So ADR 0004's B1-B4 (fewer retries, length
control, which also lower b and so I5) must cut the other five types' text cost by 60-64%. **Superseded for the Course
book by Phase 5's picture rule:** 8 pictures leave ₹4.24 ([§10](#what-the-phase-5-plans-added), row 3).

## What the Phase 5 plans added

Carried by `p5-10-pre-build-coordinator-edits`, 2026-12-29; each row's figures are its plan's, rechecked here. Prices G5 (Basic
₹23, Premium ₹122); C at peak from [§3](#text-per-book-per-tier-and-type) (`UNVERIFIED`, and not a floor beyond +25%:
known-issues-architecture §4 finding 1); pictures at I14's ₹0.658 (cheap) and ₹4.71 (dear). Locally every picture is ₹0.

| # | Result | Figure and arithmetic | Status | Source |
|---|---|---|---|---|
| 1 | The picture rule | m = max(T, R): R = 1 + chapters (course), 1 + cases (case), 1 (how-to), 1 + story pages (picture); K caps the outline's chapters (course, how-to, case), never cases or a picture book's parts. T and K are admin data: Basic T 5, K 7; Premium T 10, K 45 | owner-delegated 2026-12-28 | f03 plan Risk 18 (e), feature-03 D7; f05 plan §Type interface, Risk 5; `p6-f02-06` AC2 |
| 2 | Course, worst case a book | Basic 8 pictures: ₹5.26 cheap, ₹6.80 at ₹0.85, ₹37.68 dear. Premium 46: ₹30.27, ₹39.10, ₹216.66. Make cost (C + pictures), Hindi: Basic ₹21.40 / ₹22.94 / ₹53.82 against ₹23; Premium ₹105.97 / ₹114.80 / ₹292.36 against ₹122; English at the dear end ₹42.09 and ₹265.48. **Both tiers lose money at the dear price** | pictures `UNVERIFIED` (`p4-09`) | f03 plan Risk 18 |
| 3 | Basic text budget at 8 pictures | ₹10 − 8 × ₹0.658 − ₹0.50 = **₹4.24** (not §9's ₹6.21); Basic course en then breaks N1 at peak: ₹4.41 + ₹5.26 + ₹0.50 = ₹10.17 | C `UNVERIFIED` | f03 plan Risk 12 |
| 4 | Course image-price ceiling (`p4-09`'s condition) | (₹23 − ₹0.54 fee − ₹0.50 render − ₹16.14 Basic Hindi course C) ÷ 8 = **₹0.73 a picture hosted** (₹0.79 before the render line; D7's ₹0.85 counts C and pictures only); Premium alone allows (₹122 − ₹75.70) ÷ 46 = ₹1.00. Above it the admin lowers K and T, or the price changes. **Excludes the quality checks: with them as specified no Course ceiling remains until OQ4 is answered** ([quality checks](cost-model-quality-checks.md)) | binds `p4-09` | `board/todo/p4-09-image-consistency.md` (price condition); known-issues-f03 §…f1 round 2 finding 1 |
| 5 | How-to (R 1, so m = T) | Basic ₹19.33-20.44, Premium ₹74.83-96.12 at the cheap end; at the dear end Basic ₹39.59-40.70 and Premium Hindi ₹136.64 lose (English ₹115.35 does not): the Course ceiling applies | C `UNVERIFIED` | f05 plan Risk 4 |
| 6 | Case and picture books, worst case with no extras (+ 2.36% fee) | Basic case R 45: ₹46.21-47.42 cheap (₹228-230 dear); Basic picture R 46: ₹31.39-32.10 (₹218); Premium case R ≈ 287: ₹280-281 (₹1,443); Premium picture R ≈ 294: ₹200-203 (₹1,391). **Break-even a picture**: Basic case ₹0.12-0.14, Basic picture ₹0.46-0.48, Premium case ₹0.10, Premium picture ₹0.38-0.39, all under I14's cheapest: they lose at every listed price, so `p6-f05-11` holds them off sale (feature-05 D10) | C `UNVERIFIED`; the hosted render line (₹0.12-0.18) is left out, so break-even is a little high (known-issues-f05 §p5-04 round 1 findings 3, 10) | f05 plan Risk 4 |
| 7 | `p4-09`'s condition per type | course and how-to: row 4's ₹0.73; case and picture books: at or under row 6's break-even. Passing it does not put a type on sale: that is the owner's call under D10 | as rows 4, 6 | f05 plan Risk 9 |
| 8 | Hindi Basic course C against feature-12 AC28 | C at peak **₹16.14 > AC28's ₹10**: AC28 is not met at peak (G3: ADR 0004's B1-B4 rerun first) | C `UNVERIFIED` | f12 plan Risk 15 |
| 9 | Regeneration after a `language` failure | one Hindi chapter ₹16.14 ÷ 7 = ₹2.31 at Basic (₹1.15 off-peak), ₹75.70 ÷ 43 = ₹1.76 at Premium; its 2 regenerations ₹4.61 and ₹3.52. The writer's prompt lines ≈ 100 input tokens a call ≈ ₹0.04 a book. One wording into 8 languages ≈ ₹0.45 (later, not core) | C `UNVERIFIED` | f12 plan Risk 15 |
| 10 | Downloads | origin egress $0.317 a GB ≈ ₹0.030 a MB (I16); ADR 0006's assumed 25 MB file ≈ ₹0.74 a download; a 300-page photo book ≈ 140 MB (ADR 0006 E20) ≈ ₹4.15; a remake is one render ≈ ₹0.03 (300 pages, ADR 0003's cost row) | sizes `UNVERIFIED`: `p6-f08-11` AC4 measures on placeholder pictures, which understate them (known-issues-f08 §4 finding 6) | f08 plan Risk 12 |
| 11 | A passed-on link | anyone holding a link may open it for 15 minutes, each a fresh origin read: 500 opens of a 140 MB book = 70 GB × $0.317 ≈ ₹2,075 (≈ ₹2,050 at ₹92.31) against ₹122 | `UNVERIFIED`; owner bulk review | known-issues-f08 §4 finding 7 |
| 12 | Readability calibration (feature-04 AC30) | 8 pairs (4 levels × en, hi), 10-40 chapters each, ₹0.6 (en) and ₹2.3 (hi) a chapter at peak: 4 × 10-40 × (₹0.6 + ₹2.3) ≈ **₹116-464**, against a DeepSeek balance of $0.43 (≈ ₹40). The owner's spend before launch; AI judge only until then | `UNVERIFIED` | f04 plan Risk 5 |

## UNVERIFIED, and what settles each

| Item | Why `UNVERIFIED` | What settles it |
|---|---|---|
| Page-fit multipliers (I5) for the 8 books beyond +25% or not run, and beyond 120 pages | simulated writer; `p4-08`'s real overshoot was −29% to +76% (words written / asked) | `fit_bias.py WORK RESULTS <b>` at each measured b (+34%, +47%, +73%, +74%, +75%, +76%), locally, free (page-fit README item 4); or the B1-B4 rerun, which should bring b inside ±25% |
| Fixing the 73 chapters kept failing (B) | not run | the B1-B4 rerun counts every planned chapter to a passing answer |
| Premium Hindi case and how-to (I3) | not run (budget cap) | run them: ≈ $0.60 billed off-peak (₹73 + ₹39 projected at peak, ÷ 2, ÷ 93.50) when paid calls resume |
| Hindi word-count correction (I6) | arithmetic | `layout` fixes Hindi's words per page; ADR 0004 B8 |
| Other seven languages | not run | one Basic book ≈ $0.03 billed (Basic stage $0.2477 ÷ 8); the 4 types ≈ $0.12 a language |
| Text on any model that clears ADR 0004's bar | `deepseek-flash` is not cleared; B1-B9 untested | ADR 0004 B1-B4 rerun ≈ $0.25 (deferred, no paid calls); B6 other providers (owner's keys) |
| Order arrival by hour (peak share) | no orders yet | Phase 8 metering; then a time-weighted price |
| Images (I14) | count now m = max(T, R) ([§10](#what-the-phase-5-plans-added)); model not chosen | `p4-09` against §10's ceiling per type; feature 06 |
| Download sizes (§10 rows 10-11) | measured only on placeholder pictures | `p6-f08-11` AC4 again with real pictures, after `p4-09` |
| Rendering hosted (I7, I8) | laptop seconds × published rate | ADR 0002 M3 |
| Database, files, worker (I9, I11) | published prices × assumed sizes; worker not priced | ADR 0002 M5 (`p4-07`); ADR 0006's S and D measured in Phase 6 |
| PayPal fees (I13) | page dated 28 Mar 2024 | first live dollar payment (ADR 0001 PQ1) |
| Failure rate per book | no whole-book validator run on a cleared model | Phase 6/7 metering (F11 admin costs) |
| GST on the sale | for an accountant | ADR 0001 AQ; owner |
| Standard | maximum length not set | SPEC §Left to Phase 4; then L × the per-page figure, then one run |
| Quality checks (cost-model-quality-checks.md) | modelled: answer sizes, entries, rewrites and catches not run | `p4-measure-quality-check-cost.m1-live-runs` (L1-L3 ≈ $0.61 off-peak), after an owner top-up of ≈ $0.30 |

## Owner questions

OQ1-OQ3 answered on the owner's autopilot, each **owner-delegated 2026-12-29: recommended option**, for the owner's next gate.

- **OQ1 (AC4; F9 and F1).** "Each sign-up credit grant can be had again by deleting the account and signing up anew
  (f01 AC29). Phone sign-ups are capped by L4 at about ₹27,000 a day; Google and email are not capped. Do sign-up
  credits need a guard?" Options: **(a) yes; keep free sign-up credits at 0 in admin until feature 09 specifies a guard
  (recommended)**: no spec change, reversible in admin, no cost; (b) a guard that remembers a deleted identifier (a
  keyed hash) and grants no second sign-up credit, which needs a legal reading against R14 and R48 (deletion keeps only
  what the law requires); (c) sign-up credits buy only the table of contents and chapter 1 (SPEC F2 step 4's preview),
  never a whole book. Recommended (a), weighed against (b)'s legal question and (c)'s change to F9. Follow-up for Phase
  5: the guard goes into feature 09's plan.
- **OQ2 (ADR 0004, SPEC "image counts per tier").** "How many images should a Basic book plan for?" Options: 0, **5
  (recommended)**, 10 ([§9](#basics-image-count-and-text-budget)). It is a planning figure for ADR 0004's text budget.
  Feature 06 and `p4-09` decide the product's count.
- **OQ3 (AC3).** "One price per tier, or per type and language?" Options: **(a) per tier, set on the planning mean,
  with the admin's per-book cost (F11) watched for the dear types (recommended)**; (b) per type and language; (c) per
  tier on the dearest type. (a) keeps the SPEC's three tiers and "about ₹20" for Basic. (b) adds price lines the SPEC
  does not have. (c) prices Basic at ₹36, against C8.
- **OQ4 (flagged 2026-12-31, `p4-measure-quality-check-cost`; not answered: each option changes a spec, a price or a
  target).** "The quality checks break N1, C8 and both prices. Which way?" Seven options, each with its effect on N1,
  C8, ₹23 and ₹122, and the recommendation ((a) with another company's cheap judge; no paying tier until then), are
  in [cost-model-quality-checks.md §4](cost-model-quality-checks.md#oq4-the-owners-question).

## Quality checks

Moved to [cost-model-quality-checks.md](cost-model-quality-checks.md) (2026-12-31) so that both files stay within 300
lines.
