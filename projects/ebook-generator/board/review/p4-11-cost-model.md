---
id: p4-11-cost-model
title: "The cost model: measured ₹ per book per tier, and the prices it allows"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/architecture/cost-model.md]
depends_on: [p4-08-ai-cost, p4-06-hosting-jobs, p4-05-payment-provider]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-dedd060d
claimed_at: 2026-12-29T03:22:44+0530
branch: 
created: 2026-12-23
review_round: 1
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
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision "local first, outside services later" (HANDOFF §Decisions). Cost model is provisional: text from `p4-08`'s DeepSeek numbers, images unknown until `p4-09`. Mark every figure that rests on a deferred card.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: dropped `p4-09-image-consistency` from depends_on per the owner decision of 2026-12-28 (Phase 4 gate passes with p4-07 and p4-09 deferred). Image cost stays UNVERIFIED with a pointer to p4-09; hosting cost UNVERIFIED pending p4-07 (ADR 0002 M1-M5). Text cost: use `prototypes/ai-cost` and ADR 0004, after reading `prototypes/ai-cost/known-issues-ai-cost.md`.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: claimed; wrote `architecture/cost-model.md` (241 lines) and its INDEX row; three owner questions answered as owner-delegated; pre-flight done.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: released to review/ (round 1). 
