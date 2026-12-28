---
id: p4-11-cost-model
title: "The cost model: measured ₹ per book per tier, and the prices it allows"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/cost-model.md]
depends_on: [p4-08-ai-cost, p4-06-hosting-jobs, p4-05-payment-provider]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-dedd060d
claimed_at: 2026-12-29T03:22:44+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p4-11-cost-model — The cost model: measured ₹ per book per tier, and the prices it allows

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

KICKOFF §7: Phase 4 gives a measured ₹ per book per tier, from which prices are set.

## Acceptance criteria

- [x] AC1 — `architecture/cost-model.md` gives ₹ per book per tier and type from the measured numbers of `p4-08`, `p4-09`, `p4-06` and `p4-05` only, each traced to its README row.
- [x] AC2 — Payment fees for an individual seller, refunds and failed books are in it; what stays UNVERIFIED is listed with what would settle it.
- [x] AC3 — Price per tier the owner could set at a stated margin, as options for the owner, not decisions.
- [x] AC4 — The loop sign up → order with sign-up credits → delete → sign up again (f01 AC29) yields a free book per L4 code; the cost model prices it, and F9 or the owner is asked whether sign-up credits need a guard (from p4-17…f1.f1).
- [x] AC5 — From `p4-03-page-fit.m1-round-1-findings` round-1 finding 2: the writer's words-written ratio is taken per book size (and type) from p4-03's README after `p4-03-page-fit.m2-gathered`, never the pooled 1.44; at +15% the 120-page figure is 1.60.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |

## Out of scope

- Setting prices (the owner does, in admin).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (Cost model card; ADR, module-map, schema and prototype items n/a: none produced) on 2026-12-29, 9 items fixed (two counts in §9's table, three margin and N1 sentences, the loop's ₹10.18, the Premium Hindi rerun cost, the other-languages cost, the AQ reference). Every table recomputed by script from I1-I16.

| AC | Evidence |
|---|---|
| AC1 | `architecture/cost-model.md` §3 (per tier and type, columns A/B/C, each input I1-I6 traced to its README row in §2) and §5. Sources are p4-08 (ai-cost), p4-06 (ADR 0002 and its prototypes renderer-bench, page-fit, job-runner), p4-05 (ADR 0001), plus ADR 0006/0007/0008 and print-files as the coordinator named. **p4-09 is deferred** (owner 2026-12-28): the image line is `UNVERIFIED` and points to it (§4, §10) |
| AC2 | §2 I12-I13 fees for an individual seller (Razorpay ₹, PayPal $); §6 refunds, failed books and credits returned; §10 lists each `UNVERIFIED` item with what settles it |
| AC3 | §8: prices at 30/50/60% margin per tier and cost basis, ₹ and $, stated as options; OQ3 |
| AC4 | §7 prices the loop per route (L4 phone capped ≈ ₹24,147 a day; Google and email uncapped); OQ1 asks whether sign-up credits need a guard, recommended (a), owner-delegated |
| AC5 | §2 I5 and §3: the page-fit ratio per type and size from page-fit README "What p4-11 should use" item 2 (after m2-gathered), never the pooled 1.44; the pooled +15% 120-page 1.60 is not used |
| Gate: arithmetic per tier | §3 worked example; §8 worked example; formulas stated in §3, §6, §7, §8, §9 |
| Gate: inputs measured or UNVERIFIED | §2 Status column; §10 |
| Gate: currency | §2: ₹93.50 = $1, ECB via Frankfurter, 2026-12-28, URL; ADR 0006's ₹92.31 restated |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: 2026-12-29, a fresh `reviewer-architecture` (effort high), on `388a497` — FAIL (1 High); findings 2-7 in `architecture/known-issues-architecture.md` §3 (p0f-55)

```
VERDICT: FAIL

| # | Severity | File:line | Finding |
|---|----------|-----------|---------|
| 1 | High | architecture/cost-model.md:46, :61-65, :25 | AC5 not met as written, and the "upper bound" claim is unsupported. I5 uses page-fit item 2's multipliers, given only "until p4-08 measures a real bias"; item 4 says use the tested bias of the same sign and at least as large, and run fit_bias.py beyond ±25%. p4-08 measured case/how-to +34% to +76%, course +1% to +24%. At +25% how-to 60 pages is 2.46 (I5 1.70), Hindi workbook 60 is 2.39 (I5 1.26). B drops the ai-cost README caveat that the 73 kept-failing chapters are not costed. §3 says "upper bound", §2 says "measured", §1 gives ₹9.89 with no caveat, while §10 flags the bias. |
| 2 | Medium | :182-183 | "Hindi course at ₹21 loses money at peak" is false (+₹2.50). |
| 3 | Low | :93-94, :203 | "Off-peak, which N2 does not allow" overstates; peak is ~35 of 168 h. |
| 4 | Low | :49, :104 | Renders ×1.67 should be ×2 (2 fit + 1 contents); 300 pages understated. |
| 5 | Low | :50, :56, :178, :195-196 | ₹0.01-0.02 rounding and restatement slips. |
| 6 | Low | :184 | 32% fixed fee set beside ADR 0001's 36% whole take. |
| 7 | Low | :151 | Phone loop omits ready and final texts (L6, ≤ ₹325/day). |

Notes: recomputed §3 B/C, §5, §6, §7, all 13 §8 rows, §9; I5 matches the README; ₹93.50 confirmed. Fix for #1: run fit_bias at the measured biases, or drop "upper bound" and mark I5/C UNVERIFIED.
```

Fix before round 2:

| # | Fix |
|---|---|
| 1 | I5 now applies page-fit item 4 per book: measured b from ai-cost (words written / asked) → the tested bias of the same sign and at least as large, read from `ac2_bias_books.csv` (workbook, how-to) and `ac2_bias_parts.csv` (case); the 8 books beyond +25% or not run use +25% as a floor, tagged `UNVERIFIED`. "Upper bound" removed: §3 says C is a planning figure, not a ceiling, with three reasons (floor beyond +25%, the 73 kept-failing chapters not costed, overlap); §1, §2 I5 and §8 say so. Every downstream figure recomputed: Basic C mean ₹10.98 (was ₹9.89), Premium ₹58.11 (was ₹62.27); §5-§9 and OQ1/OQ3 follow. §10 lists the fit_bias runs at each measured b and the B1-B4 rerun as what settles it |
| 2-7 | Addressed in the same recomputation (rule: only Highs must be fixed; these changed with the numbers): loss sentence recomputed (dearest type clears ₹5.19 locally at ₹23, loses ₹0.63 hosted); off-peak share 35 of 168 h and 0.60 × peak if even, arrival unmeasured; renders ×2 and ×1.5 for 300 pages; restated ₹ at ×1.0129 and exact constants 0.9273 / 0.2910; PayPal's whole take 38% vs ADR 0001's 36%; loop adds L6 texts ≤ ₹325 |
- Round 2: 2026-12-29, a fresh `reviewer-architecture` (effort high, did not grade round 1), on `d6040fb` — PASS; findings 1-3 in `architecture/known-issues-architecture.md` §4 (p0f-55)

```
VERDICT: PASS

| # | Severity | File:line | Finding |
|---|----------|-----------|---------|
| 1 | Medium | architecture/cost-model.md:46, :66, :71, "+25% floor" cells :77-91, :96 | "I5 at +25% is a floor" for b of +34% to +76% is as unsupported as "upper bound": I5 is not monotonic in b (how-to 120: 2.145 at +15%, 2.021 at +25%; workbook-en 60: 1.267 at 0%, 1.076 at +25%). The direction for 8 of 16 books is unknown until the fit_bias runs. |
| 2 | Low | cost-model.md:49, :115, :206 | I8 uses ×2 (5 fit + 1 contents); at +25% page-fit allows 6 + 1 = 7, ×2.33: Basic render ₹0.58, n=5 budget ₹6.13; no §9 count changes. |
| 3 | Low | board/review/p4-11-cost-model.md:65-66 | Pre-flight AC4 and AC5 evidence rows still describe the round-1 document (₹24,147; item 2). |

Notes: round-1 High 1 fixed; every measured b, I5 value, §3-§9 figure and §1 answer recomputed and matching within ₹0.01-1. No prototype run, no paid calls.
```


## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision "local first, outside services later" (HANDOFF §Decisions). Cost model is provisional: text from `p4-08`'s DeepSeek numbers, images unknown until `p4-09`. Mark every figure that rests on a deferred card.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: dropped `p4-09-image-consistency` from depends_on per the owner decision of 2026-12-28 (Phase 4 gate passes with p4-07 and p4-09 deferred). Image cost stays UNVERIFIED with a pointer to p4-09; hosting cost UNVERIFIED pending p4-07 (ADR 0002 M1-M5). Text cost: use `prototypes/ai-cost` and ADR 0004, after reading `prototypes/ai-cost/known-issues-ai-cost.md`.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: claimed; wrote `architecture/cost-model.md` (241 lines) and its INDEX row; three owner questions answered as owner-delegated; pre-flight done.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: round 1 FAIL (1 High); fixed (I5 at measured bias, C not a ceiling, all figures recomputed); findings 2-7 to known-issues-architecture.md.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: round 2 PASS; findings 1-3 to known-issues-architecture.md.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: released to in-progress/. round 1 FAIL: 1 High (fixed in d6040fb)
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: released to review/ (round 2). 
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: released to done/. VERDICT: PASS
