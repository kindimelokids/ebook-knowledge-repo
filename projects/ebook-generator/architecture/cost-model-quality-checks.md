# Cost model, quality checks: what feature-04's checks add, against N1, C8 and the prices, and the ways back

> Part of [cost-model.md](cost-model.md), in a file of its own so that both stay within 300 lines. Card
> `p4-measure-quality-check-cost`, round 2, 2026-12-31. The checks are feature-04's AC16 judge (every error), AC31 to
> AC34 and §I, on Course books. **Modelled from measured inputs, no paid call: every figure is `UNVERIFIED`** until
> `p4-measure-quality-check-cost.m1-live-runs` (L1-L3, ≈ $0.61). How: [the prototype's README](../prototypes/quality-check-cost/README.md);
> figures: its `regens.csv` and `levers.csv`. ₹ at peak unless marked, ₹93.50 = $1 (I16). N1 and C8:
> [SPEC](../specs/SPEC.md) (a Basic book costs at most ₹10 to make, text, images and rendering, and sells at about ₹20);
> the owner kept N1 as the target on 2026-12-29 (HANDOFF G3).

## INDEX
1. [Answers](#answers) — read first
2. [The checks as specified](#the-checks-as-specified) — per Course book, per tier
3. [Option (a) and the further levers](#option-a-and-the-further-levers) — every variant against N1, C8 and the prices
4. [OQ4: the owner's question](#oq4-the-owners-question) — each option's effect, and the recommendation
5. [What settles it](#what-settles-it)

## Answers

| Question | Answer |
|---|---|
| Does a paying Basic Course book still meet N1 and C8 with the checks as specified? | **No, at peak and off-peak.** On text and checks alone, before any picture or render: English **₹34.18** at peak, **₹17.09** off-peak; Hindi **₹64.29** and **₹32.15**. N1's ceiling is ₹10 |
| ... and the prices G5 set (₹23, ₹122)? | **No.** After the 2.36% fee ₹23 leaves ₹22.46 and ₹122 leaves ₹119.12. Basic English loses ₹11.72 at peak; Premium English costs ₹412.20, Hindi ₹633.56 |
| Does OQ4's option (a) alone fix them? | **No.** Basic English ₹27.18 at peak, ₹13.59 off-peak: N1 and C8 still missed, ₹23 missed at peak. Premium English ₹243.55, ₹121.78 off-peak: ₹122 missed even off-peak |
| What comes closest to N1 without dropping a check? | **(a) with a cheap judge from another company** (priced here at `gemini-2.5-flash-lite`'s list): Basic English ₹7.77 at peak, ₹5.57 off-peak, **within N1 on text**; Premium English ₹74.75, Hindi ₹116.80, **within ₹122**. A recommendation for the owner's next gate, not a decision ([§4](#oq4-the-owners-question)) |
| What does no option fix? | **Basic Hindi Course** (₹16.14 to make before any check, cost-model §10 row 8) and **a hosted Basic Course book with its 8 pictures at peak** (₹10.17 before any check, §10 row 3) miss N1 under every option. Meeting N1 there needs G3's B1-B4 rerun first, or the owner changing N1 |

## The checks as specified

Planning scenario: the rewrites the physics review's known issues cause (7 chapters and the contents per 8 chapters).
C is cost-model §3's text figure at peak (it holds the old judge, which the new AC16 replaces). Writer `deepseek-flash`;
judge `deepseek-v4-pro`, the different model D11 needs for a paying tier; `flash` in brackets, allowed locally only.

| Course book | C | + checks, v4-pro (flash) | of which AC32, first pass | Make cost, peak / off-peak | N1 (≤ ₹10) | ₹23 / ₹122 | Minutes added |
|---|---|---|---|---|---|---|---|
| Basic en | 4.41 | 29.77 (8.28) | 7.22 | **34.18 / 17.09** | **No / No** | No / yes | 1.8 |
| Basic hi | 16.14 | 48.15 (13.80) | 11.87 | **64.29 / 32.15** | **No / No** | No / No | 2.8 |
| Premium en | 48.82 | 363.38 (92.78) | 149.23 | 412.20 / 206.10 | — | No / No | 7.5 |
| Premium hi | 75.70 | 557.86 (144.35) | 237.26 | 633.56 / 316.78 | — | No / No | 11.0 |

**AC32 alone breaks Premium**: its input grows with chapters squared (each call
carries the contents and every earlier claims list). **The `v4-pro` judge breaks Basic.** On `flash`, Basic English
makes for ₹12.69 (₹22.46 met, 42% margin, N1 missed at peak); every other book still misses its price.

## Option (a) and the further levers

Option (a) is OQ4's spec change: AC32 given the contents' section titles only (57 tokens a chapter, not 335) and one
claims register of at most 2,000 tokens (`UNVERIFIED` size) in place of every earlier list; AC33 asked inside AC16's
call. Every lever below is applied on top of (a). Planning scenario, ₹ added, then make cost (C + added) at peak /
off-peak. `gemini-2.5-flash-lite`: $0.10 input, $0.40 output, $0.01 cached input per million, standard paid tier,
no peak hours (https://aistudio.google.com/docs/pricing, read 2026-12-31); its speed is taken as `flash`'s, `UNVERIFIED`.

| Variant (on top of (a)) | Keeps every check? | Keeps D11? | Basic en | Basic hi | Premium en | Premium hi |
|---|---|---|---|---|---|---|
| Spec as written, `v4-pro` (no (a)) | yes | yes | 34.18 / 17.09 | 64.29 / 32.15 | 412.20 / 206.10 | 633.56 / 316.78 |
| **(a)**, `v4-pro` | yes | yes | **27.18 / 13.59** | 51.64 / 25.82 | **243.55 / 121.78** | 359.38 / 179.69 |
| AC32 and AC34 on half the chapters (sampling), `v4-pro` | **no**: half the chapters unchecked by them | yes | 21.84 / 10.92 | 43.26 / 21.63 | 198.94 / 99.47 | 289.82 / 144.91 |
| The judge only on tiers above Basic: Basic's checks on `flash` | yes | **no** for Basic | 11.08 / 5.54 | 27.05 / 13.52 | as (a) | as (a) |
| Every check on `flash`, a `v4-pro` re-run of 25% of its calls | yes | **no**: a spot check only | 14.81 / 7.40 | 32.80 / 16.40 | 135.25 / 67.62 | 204.87 / 102.43 |
| **A cheap judge from another company** (`gemini-2.5-flash-lite`'s price) | yes | **yes**, D11's preferred case | **7.77 / 5.57** | 22.00 / 13.93 | **74.75 / 50.34** | **116.80 / 78.95** |

Against the bars: N1 and C8 (≤ ₹10, Basic): only Basic's checks on `flash` off-peak (5.54), the `v4-pro` spot check
off-peak (7.40) and the other company's judge (7.77 / 5.57) meet it, Basic English only, on text. Add Basic's 8
pictures at the cheapest listed ₹0.658 and the hosted render (₹5.76, cost-model §10 row 3) and none does: the best is
₹11.30 off-peak. With OQ2's 5 pictures (₹3.79 with render), the other company's judge (₹9.36) and Basic's checks on
`flash` (₹9.33) meet N1 off-peak.
₹23 (≤ ₹22.46): for Basic English every lever on top of (a) meets it at peak, (a) alone does not; Basic Hindi only
with the other company's judge at peak (22.00), and off-peak with any lever. ₹122 (≤ ₹119.12): (a) on `v4-pro` misses by
₹2.66 even off-peak; the other company's judge meets it for both languages at peak (Hindi by ₹2.32).

## OQ4: the owner's question

Flagged 2026-12-31 by `p4-measure-quality-check-cost` AC3, for the owner's next gate; **not answered**: every option
changes a spec, a price or a target. "The quality checks break N1, C8 and both prices. Which way?"

| Option | N1 and C8 (Basic) | ₹23 / ₹122 | Owner must change N1 or C8? |
|---|---|---|---|
| (a) Make AC32 linear and ask AC33 inside AC16's call; judge `v4-pro` | broken, peak and off-peak | ₹23 broken at peak (Hindi off-peak too); ₹122 broken | yes, or reject (a) alone |
| (b) Raise the prices to the make cost | broken | met by definition | **yes: C8's ₹20 and ₹10, and N1** |
| (c) Checks on `flash` locally; no paid tier until a measured fix | not tested: no paid book is sold | not tested | no, but nothing launches |
| (d) (a), and Basic's checks on the writer's model (`flash`) | met off-peak on text (English) | ₹23 met for English (Hindi off-peak); ₹122 broken, as (a) | yes at peak; D11 changes for Basic |
| (e) (a), every check on `flash`, `v4-pro` re-runs 25% | met off-peak on text (English) | ₹23 met for English (Hindi off-peak only); ₹122 met off-peak only | yes at peak; D11 changes |
| (f) (a), AC32 and AC34 on half the chapters | broken | ₹23 met for English; ₹122 met off-peak for English only | yes; drops half of two checks |
| **(g) (a), and a cheap judge from another company (recommended)** | **met on text, peak and off-peak (English)**; not with 8 hosted pictures | **both met** | **only where every option fails** (Basic Hindi; Basic with 8 hosted pictures) |

**Recommended: (g), (c) until it can run** — keep every check, make AC32 linear and AC33 part of AC16's call (spec
card `p2-quality-checks-within-price`), and judge with another company's cheap model once the owner adds its key and
that model passes AC16c and AC36; until then no paying tier opens. Weighed: (a) alone and (f) leave both prices
broken; (b) gives up C8; (d) and (e) give up D11's independent judge, which `p2-q1` chose because the writer's own
model passed I2. Not known: whether a lite model lists errors well enough to pass AC16c's 90% bar.

## What settles it

| Item | Settled by |
|---|---|
| Every figure here | `p4-measure-quality-check-cost.m1-live-runs`: L1-L3 on DeepSeek, ≈ $0.61 off-peak, run only once the owner has topped up (≈ $0.30) |
| Option (a)'s and (g)'s figures | the same runs again after `p2-quality-checks-within-price`, with (g)'s judge once its key exists |
| N1 for Basic Hindi and with pictures | G3's B1-B4 rerun (ADR 0004), then `p4-09`'s image price |

**Revisit when** any of those runs, the judge model changes (D11), or feature-04's AC32 or AC33 changes.
