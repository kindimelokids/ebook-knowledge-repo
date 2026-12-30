# Prototype: what the quality checks add to a Course book, per check and per tier, in tokens, ₹ and minutes

> Card `p4-measure-quality-check-cost`, 2026-12-31. **No paid AI call was made** (coordinator's instruction for this
> card: no live provider calls). So no check was run on a model. Every token count here is either **measured** in a
> committed run (`p4-08` `ai-cost`, the demo physics book's own run record) or **counted** from a prompt and an answer
> written in this folder in the shape feature-04 asks for. Answer sizes, entry counts, rewrites and anything caught are
> `UNVERIFIED` until the live runs in [§9](#live-runs-that-settle-each-number). The free check AC35 was run for real.
> Code: `model.py` (offline, no API call), thrown away after Phase 4.

## INDEX
1. [Answers](#answers) — read first
2. [Per check, per book (AC1)](#per-check-per-book-ac1)
3. [Rewrites caused, and the total per book](#rewrites-caused-and-the-total-per-book)
4. [Against N1, C8 and the tier prices (AC3)](#against-n1-c8-and-the-tier-prices-ac3)
5. [Which of I1-I12 each check catches (AC2)](#which-of-i1-i12-each-check-catches-ac2)
6. [Method and the arithmetic](#method-and-the-arithmetic)
7. [Levers, not tested](#levers-not-tested)
8. [Spend (AC4)](#spend-ac4)
9. [Live runs that settle each number](#live-runs-that-settle-each-number)
10. [Files](#files)

## Answers

₹ at **peak** list price, ₹93.50 = $1. *Planning* = the rewrites the physics review's known issues would cause
([§3](#rewrites-caused-and-the-total-per-book)). Judge = `deepseek-v4-pro`, the different model D11 needs for a paying
tier when the writer is `deepseek-flash`. "`flash`" = the checks on the writer's own model, allowed only locally (AC16b).

| Question | Answer |
|---|---|
| What do the checks add to a Basic-sized Course book? | Judge `v4-pro`, planning: **₹27.54** (physics, 60 pages, 8 chapters), **₹29.77** (finance, English, 50 pages), **₹48.15** (Hindi). On `flash`: ₹7.89, ₹8.28, ₹13.80. All `UNVERIFIED` (modelled from measured inputs) |
| ... to a Premium Course book (300 pages, 43-45 chapters)? | `v4-pro`, planning: **₹363** (English), **₹558** (Hindi); first pass alone, no rewrite: ₹238, ₹371. On `flash`: ₹93, ₹144 |
| Which check costs most? | **AC32, the contradiction check**: each chapter's call carries the whole contents and every earlier chapter's claims list, so its input grows with chapters squared. On Premium English it is 1.16 million input tokens, **₹149 of the first pass's ₹238** |
| Minutes added? | Basic **1.3-2.8**, Premium **5.8-11.0** (planning), most of it AC32, which runs chapter after chapter. The demo physics book took 63 s to write and render (`inputs/physics-demo-run.json`). Long-input prefill is not in these figures |
| Rewrites caused? | Planning: **7 chapter rewrites and 1 contents rewrite per 8 chapters** (AC16 4, AC32 1, AC33 2, AC34 0). `p4-08`'s old judge caused 8 in 305 |
| Do N1, C8 and the prices still hold? | **No, with the `v4-pro` judge, on any scenario: flagged for the owner** ([§4](#against-n1-c8-and-the-tier-prices-ac3)). A paying Basic Course book misses N1 and C8 (≤ ₹10 to make) at peak and off-peak: English ₹34.18 / ₹17.09, Hindi ₹64.29 / ₹32.15, before any picture. It also misses ₹23 (₹22.46 after the fee); Premium English costs ₹412 against ₹119. Even on `flash`, Premium loses and Basic Hindi loses |
| Does OQ4's option (a) fix it? | **No**: Basic English ₹27.18 / ₹13.59, Premium English ₹243.55 / ₹121.78. Closest to N1 without dropping a check: (a) with another company's cheap judge, Basic English ₹7.77 / ₹5.57 ([cost-model-quality-checks.md §3](../../architecture/cost-model-quality-checks.md#option-a-and-the-further-levers), `levers.csv`) |
| Which issues does each check catch? | **By design** I1, I2, I3, I4, I5, I6, I8, I12 each have a check that names them in its must-fail cases; I7 and I11 have none; I9 is listed by AC35 (run here: found in all 8 chapters) but fails nothing; I10 has nothing to catch. **Caught on a model: not run, `UNVERIFIED`** |
| Spend for this card | **$0.00**. Settling the live-only numbers on the three physics books costs ≈ **$0.61 off-peak** with the `v4-pro` judge, more than the $0.43 balance ([§9](#live-runs-that-settle-each-number)) |

## Per check, per book (AC1)

First pass, no failure. Calls, then tokens in / out, then ₹ at peak with the checks on `flash`, on `v4-pro`, and on
`v4-pro` if each check's shared prefix were a cache hit after its first call ([§7](#levers-not-tested)); then wall
seconds on `flash` / `v4-pro`. "Old judge" is `p4-08`'s per-chapter judge, which the new AC16 judge replaces, so it is
subtracted (measured for the finance books, modelled for physics). Every row is `results.csv`.

**Physics, 60 pages, the book of the review** (8 chapters; chapter tokens measured, `inputs/physics-demo-run.json`):

| Check | Calls | Tokens in / out | ₹ flash | ₹ v4-pro | ₹ cached | Seconds |
|---|---|---|---|---|---|---|
| AC16 judge, every error (+ AC40-43, 46 inside it) | 8 | 28,828 / 1,082 | 0.93 | 3.96 | 2.91 | 2 / 2 |
| Old judge, removed | 8 | −17,176 / −1,304 | −0.63 | −0.63 | −0.63 | −2 / −2 |
| AC31 contents and conventions | 1 | 4,398 / 276 | 0.15 | 0.64 | 0.64 | 2 / 4 |
| AC32 contradiction | 8 | 51,904 / 2,733 | 1.76 | 7.42 | 4.51 | 20 / 34 |
| AC33 promise | 8 | 22,512 / 583 | 0.70 | 2.99 | 2.26 | 1 / 2 |
| AC34 solver | 8 | 19,694 / 609 | 0.62 | 2.66 | 2.09 | 2 / 2 |
| AC35 repeats, AC39 coverage (free) | 0 | 0 | 0 | 0 | 0 | AC35 0.02 |
| **First pass**, net of the old judge | 33 | 110,160 / 3,979 | **3.53** | **17.04** | 11.78 | 25 / 41 |

**Physics, 24 and 120 pages**: `UNVERIFIED` projections, the 60-page book's chapters scaled to 3 and 16 chapters (the
demo's 120-page run failed at its outline, `inputs/physics-120-demo-run-failed.json`). First pass ₹1.14 / ₹5.53
(24 pages) and ₹9.05 / ₹42.82 (120 pages), `flash` / `v4-pro`; AC32 is ₹22.55 of the 120-page ₹42.82.

**Finance Course books of `p4-08`** (chapter tokens measured from their judge calls; `v4-pro` columns; `flash` in brackets):

| Check | Basic en, 7 ch | Basic hi, 7 ch | Premium en, 45 ch | Premium hi, 43 ch |
|---|---|---|---|---|
| AC16 judge, tokens in / out | 34,534 / 947 | 52,888 / 1,651 | 220,072 / 6,088 | 349,784 / 10,142 |
| AC16 judge, ₹ | 4.61 (1.07) | 7.14 (1.67) | 29.42 (6.86) | 46.93 (10.95) |
| Old judge removed, ₹ | −0.81 | −1.44 | −5.23 | −9.66 |
| AC31, ₹ | 0.60 (0.14) | 0.96 (0.23) | 2.18 (0.50) | 3.82 (0.88) |
| AC32, tokens in | 51,307 | 86,758 | **1,163,019** | **1,864,355** |
| AC32, ₹ | 7.22 (1.71) | 11.87 (2.79) | **149.23** (34.35) | **237.26** (54.47) |
| AC33, ₹ | 3.70 (0.85) | 6.07 (1.40) | 41.25 (9.47) | 56.43 (12.96) |
| AC34, ₹ | 3.36 (0.78) | 5.40 (1.24) | 21.37 (4.95) | 35.92 (8.25) |
| **First pass, ₹** | **18.68** (3.74) | **30.00** (5.89) | **238.22** (50.90) | **370.70** (77.85) |
| Wall seconds, v4-pro | 37 | 47 | 215 (AC32 191) | 259 (AC32 228) |

## Rewrites caused, and the total per book

Three scenarios (`regens.csv`). A rewrite is one `flash` writer call for the chapter plus the re-checks AC38 and D18
require: after AC16, AC16 again; after AC32, AC16 and AC32 against every other chapter's list; after AC33, those and
AC33. A contents rewrite is one outline call and AC31 again.

| Scenario | Rewrites per 8 chapters | Where it comes from |
|---|---|---|
| Low | 0.21 (AC16 only) | `p4-08`'s lenient judge failed 8 of 305 chapters at the first call |
| **Planning** | **7 chapter + 1 contents** | The physics review: AC16 fails chapters 1, 5, 6, 7 (I2, I12, I5); AC32 chapter 8 (I1); AC33 chapters 1 and 8 (I6); the contents once (I8, with AC39's I3 and AC40's I4 in the same rewrite); AC34 none (I10) |
| Cap | 16 chapter + 2 contents | AC18's limit: every chapter rewritten twice, the dearest way (after AC33). Past it the attempt fails ([cost-model §6](../../architecture/cost-model.md#refunds-and-failed-books)) |

| Book | Planning rewrites | ₹ added, v4-pro: low / **planning** / cap | ₹ added, flash: planning | Minutes added, planning (flash / v4-pro) |
|---|---|---|---|---|
| Physics 24 (projected) | 2.6 + 1 | 5.59 / **9.19** / 17.38 | 2.72 | 0.8 / 1.0 |
| Physics 60 | 7 + 1 | 17.21 / **27.54** / 54.73 | 7.89 | 1.3 / 1.7 |
| Physics 120 (projected) | 14 + 1 | 43.15 / **67.62** / 140.46 | 18.61 | 2.1 / 2.8 |
| Finance Basic en | 6.1 + 1 | 18.87 / **29.77** / 58.21 | 8.28 | 1.4 / 1.8 |
| Finance Basic hi | 6.1 + 1 | 30.31 / **48.15** / 93.96 | 13.80 | 2.2 / 2.8 |
| Finance Premium en | 39.4 + 1 | 239.45 / **363.38** / 795.41 | 92.78 | 5.8 / 7.5 |
| Finance Premium hi | 37.6 + 1 | 372.74 / **557.86** / 1,175.29 | 144.35 | 8.6 / 11.0 |

One rewrite costs, `v4-pro`: ₹0.80 (physics 60) to ₹1.82 (Premium hindi) after AC16, ₹2.24 to ₹9.20 after AC33, the
difference being AC32's re-check against the whole book. The planning rate is one book's issues scaled by chapters:
`UNVERIFIED`.

## Against N1, C8 and the tier prices (AC3)

Make cost = `cost-model.md` C (text, peak, the old judge in it) + the checks added (planning, peak). After Razorpay's
2.36% fee, ₹23 leaves **₹22.46** (₹10.96 at the 50% margin G5 priced on) and ₹122 leaves **₹119.12** (₹58.12).

| Book type | C | + checks v4-pro | Make cost | ₹23 / ₹122 met? | + checks flash (local only) | Make cost |
|---|---|---|---|---|---|---|
| Basic Course, en | 4.41 | 29.77 | **34.18** | **No: −₹11.72 a book** | 8.28 | 12.69: yes, margin 42% |
| Basic Course, hi | 16.14 | 48.15 | **64.29** | **No: −₹41.83** | 13.80 | 29.94: no |
| Premium Course, en | 48.82 | 363.38 | **412.20** | **No: −₹293.08** | 92.78 | 141.60: no |
| Premium Course, hi | 75.70 | 557.86 | **633.56** | **No: −₹514.44** | 144.35 | 220.05: no |

- **Low scenario** (almost no rewrites), `v4-pro`: Basic English ₹23.28 (−₹0.82), Premium English ₹288 (−₹169): still no.
- **Off-peak** halves every figure: Basic English ₹17.09, a 23% margin; Premium English ₹206: still a loss.
- **N1 and C8** (a Basic book costs at most ₹10 to make, text, images and rendering; the owner kept N1 on 2026-12-29,
  HANDOFF G3): **missed at peak and off-peak** by every paying Basic Course book above, on text and checks alone.
- **The checks that break a price, flagged for the owner (AC3), not dropped:** AC32 breaks Premium on its own
  (₹149 English, ₹237 Hindi on `v4-pro`, first pass, against ₹122); D11's `v4-pro` judge breaks Basic (AC16, AC33,
  AC34 and AC32 together ₹18.68 on the English book, first pass). Owner question OQ4, its seven
  options against N1, C8 and both prices, and option (a)'s figures: [cost-model-quality-checks.md](../../architecture/cost-model-quality-checks.md).
- Only Course books were modelled. The checks run on every type (AC16, AC31-AC34; AC43 and AC46 on every book):
  the other types' figures are not modelled.

## Which of I1-I12 each check catches (AC2)

"Designed" = the spec names the issue among the check's must-fail cases. **No AI check was run, so "caught" is
`UNVERIFIED` for every AI check**; [§9](#live-runs-that-settle-each-number) L1 settles it.

| # | Check designed to catch it | Caught here |
|---|---|---|
| I1 sign convention p54 vs p9 | AC32 (must-fail); AC31 if the conventions carry it | not run |
| I2 loose statements p8, p9, p42 | AC16, the judge that lists every error (must-fail: the focus) | not run |
| I3 syllabus gaps | AC39, free, on the contents (needs section lines with list ids: the demo has none, so it cannot run on this book); AC41 in chapters | not runnable |
| I4 off-syllabus chapter 7 | AC40 on the 2025-26 list; on the 2026-27 example list the three topics are optional and pass | not run |
| I5 230 V, 13 A fuse | AC43 in chapters; AC46 on the conventions | not run |
| I6 promised but absent | AC33 (must-fail: all three) | not run |
| I7 thin practice | **none**: `p2-q4` changes what is written; no check counts question types | none |
| I8 topics taught twice | AC31 (must-fail: both pairs) | not run |
| I9 filler | AC35, free: **run**. It lists the tip box ("pick one tip and try it this week", "come back to the others next week") in all 8 chapters, and 5 more scaffolding sentences (answer-key pointers, self-check prompts) in 4 to 8 chapters each (`ac35-repeats.csv`). It fails nothing by design (D16) | **listed, not fixed** |
| I10 keys never checked | AC34; every key was right, so its must-pass is to agree | nothing to catch |
| I11 no diagrams | **none**: `p4-adr-drawn-diagrams` | none |
| I12 garbled question | AC16a, inside AC16 | not run |

AC35 here splits sentences from the PDF's text, where side boxes interleave with the column, so 4 of its 8 rows are
fragments joined across boxes; and the PDF cannot say whether the template or the writer printed a sentence.

## Method and the arithmetic

**Price**, https://api-docs.deepseek.com/quick_start/pricing, read 2026-12-31 (unchanged from `p4-08`'s 2026-12-28),
$ per million tokens, peak: `deepseek-flash` cache hit 0.006, miss 0.30, output 1.20; `deepseek-v4-pro` 0.044, 1.32,
3.96. Off-peak is half. **Rate** ₹93.50 = $1 (`cost-model.md` I16, ECB 2026-12-28 via api.frankfurter.dev).

**Measured inputs** (`inputs/`, and `p4-08`'s `calls.csv` and `results/raw/` on app branch `card/p4-08-ai-cost`):
- Chapter tokens. Physics: the kept answer of each chapter call of the demo run, 1,449 to 2,282, mean 1,932
  (`deepseek-flash`, `ebook-app/demo/out/1baa663a…json`, the 62-page book the review graded). Finance: `p4-08`'s mean
  judge input less its 215-token prompt: 3,262 (Basic en), 5,884 (Basic hi), 3,219 (Premium en), 6,463 (Premium hi).
- Contents with a line per section: the demo's outline answer, 2,683 tokens for 8 chapters (335 a chapter); ×1.92
  for Hindi (`p4-08` old judge output, Hindi over English, 313 / 163).
- Characters per token: **4.538** for English book text and **3.816** for English JSON answers, from 387 write and
  163 judge answers of `p4-08` against their `usage` (`python3 model.py calibrate <results dir>`); Hindi 1.847 / 2.339.
- Seconds: `deepseek-flash` 1.11 + 0.00401 × output tokens (1,021 calls); `deepseek-v4-pro` 0.93 + 0.00969 × output
  (**3 calls only**). Twelve calls at a time, as `p4-08`. AC32 runs chapter after chapter (AC32's book order).
- Numericals per physics chapter, from its answer key (p60-61): 1, 1, 1, 1, 2, 0, 0, 0; 5 MCQs each.

**Counted inputs** (this folder, `UNVERIFIED` as a model's real size): the five prompts in `prompts/` (judge 596
tokens, contents 348, contradiction 311, promise 210, solver 192); `samples/`: the physics conventions 491, India region
sheet 173, a syllabus list of Units III and IV written as a stand-in of the official one's shape 703, one error entry
125 (mean over 4 written answers holding 8 entries, for I1, I2, I3, I6, I8), a judge answer with no entry 26, chapter 1's claims list **306** (AC32
caps it at 400), a solver answer 8 per MCQ and 19 per numerical. Assumed, not counted: AC33's list of numbered places,
14 a chapter × 6 tokens; AC34's chapter without its key, 90% of the chapter. **The finance books reuse the physics
conventions, the India region sheet and the physics syllabus stand-in** (about 1,400 tokens a call): their AC16, AC31
and AC34 inputs are not like for like with a live finance run.

**Per call**: $ = (miss × miss price + out × output price) / 10⁶, no cache hit (`p4-08`'s 43 judge calls of one book,
sharing a 215-token prompt, had 0 hits). AC16's input = prompt + region + conventions + half the syllabus list + 60 +
chapter; AC32's for chapter k (from 0) = prompt + conventions + contents + k × claims list + chapter.

**Worked, physics 60, AC16 on `v4-pro`**: input per chapter 596 + 173 + 491 + 351.5 + 60 + chapter, summed over the 8
measured chapters = 28,828; output 8 × (26 + 7/8 × 125) = 1,082. (28,828 × 1.32 + 1,082 × 3.96) / 10⁶ = $0.04234 ×
93.50 = **₹3.96**.

**Worked, Premium English, AC32 on `v4-pro`**: per call 311 + 491 + 15,092 (45 × 335.4) + 3,219 + 306k for k = 0..44:
45 × 19,113 + 306 × 990 = 1,163,019 in; out 45 × (306 + 20 + 125/8) = 15,373. (1,163,019 × 1.32 + 15,373 × 3.96) / 10⁶
= $1.5961 × 93.50 = **₹149.23**. The contents are 58% of that input, the claims lists 26%, the chapters 12%.

## Levers, not tested

Each is `UNVERIFIED`; none was run. Figures are Premium English, `v4-pro`, first pass (₹238.22).

| Lever | Effect | Note |
|---|---|---|
| AC32 given the contents' section titles only, not their lines (the contents page is 57 tokens a chapter, not 335) | AC32 ₹149 → ≈ ₹80 | spec change to AC32 |
| AC32 compares each chapter with the conventions and one book-wide claims register of fixed size, not every earlier list | removes the k × 306 term (−₹37), adds 45 × the register's size | spec change; the conventions already hold most sign rules, units and formulas |
| AC33 asked inside AC16's call (as §I did for AC40-43) | saves AC33's chapter input: ≈ −₹18 | spec change |
| Each check's shared prefix a cache hit after call 1 | ₹238 → ₹123.65 (`results.csv`, `rs_peak_prefix_cached`, summed) | DeepSeek caches a prefix "fully matched" to a stored unit (https://api-docs.deepseek.com/guides/kv_cache, read 2026-12-31); `p4-08` saw no hit on its judge's shared prompt |
| Off-peak only | × 0.5 | peak is 35 of 168 hours (cost-model I4) |
| Another company's cheaper judge | with (a), planning: Premium English ₹25.93 added (`levers.csv`) | `gemini-2.5-flash-lite` list price; no key yet (owner, 2026-12-28); whether it passes AC16c is unknown |

OQ4's option (a) is the first three rows together (claims register at most 2,000 tokens, `UNVERIFIED`); `levers.csv`
computes it and the further levers per book, planning scenario, with their rewrites.

## Spend (AC4)

Stated before starting and kept: **$0.00**. No provider call; the DeepSeek balance stays at $0.43 (2026-12-29).

## Live runs that settle each number

Costs below are this model's planning figures, off-peak (billed), `v4-pro` judge, writer `deepseek-flash`.

| Run | Settles | Off-peak cost |
|---|---|---|
| **L1**: every check on the demo physics book as it is (8 chapters), with the rewrites they cause | AC2 for every AI check (which of I1-I12 each catches); AC1 at 60 pages: real answer sizes, entries, rewrites, seconds | ≈ **$0.15** (₹27.54 peak; $0.09 if stopped before rewrites) |
| **L2**: write a 24-page physics book with every check and its rewrites | AC1 at 24 pages | ≈ $0.06 |
| **L3**: the same at 120 pages | AC1 at 120 pages; AC32's growth with chapters; prefill time on long inputs | ≈ $0.40 |
| L1-L3 together, card `p4-measure-quality-check-cost.m1-live-runs` | AC1-AC3 measured | ≈ **$0.61**: more than the $0.43 balance. **Owner: ≈ $0.20 more is needed, $0.30 with margin** (AC4). On `flash` alone the three cost ≈ $0.21, but measure the local judge, not D11's |
| L4: one Premium English book, 45 chapters | the Premium row | ≈ $2.10: not before AC32 is changed |
| L5: AC16c and AC36's planted-error samples | each check's recall and false alarms | the owner's spend before a tier opens (cost-model §10 row 12) |

**Revisit when** any of L1-L3 runs, the judge model changes (D11), or AC32's input changes in feature-04.

## Files

| File | Holds |
|---|---|
| `model.py` | The model and AC35; `python3 model.py` rewrites the four CSVs; no API call |
| `results.csv` | Per book, per judge model, per check: calls, tokens in and out, ₹ peak, ₹ with prefix cached, wall seconds |
| `levers.csv` | Per book: OQ4's option (a) and each further lever, ₹ added and make cost, peak and off-peak |
| `regens.csv` | Per book, judge model and scenario: rewrites, ₹ for them, ₹ and minutes added in total |
| `ac35-repeats.csv` | AC35 run on the physics book: each repeated sentence of 6+ words and its chapters |
| `prompts/` | The five checks' prompts, written from feature-04 AC16, AC31-AC34 and §I |
| `samples/` | Answers and inputs written in the spec's shape, for counting: conventions, region sheet, syllabus stand-in, entries, claims lists, a solver answer |
| `inputs/` | The physics book's text (from the demo PDF via PDFKit), its run record and the failed 120-page one; the finance books' measured judge and writer calls |
