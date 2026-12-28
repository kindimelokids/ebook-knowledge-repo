---
id: p4-11-cost-model
title: "The cost model: measured ₹ per book per tier, and the prices it allows"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/architecture/cost-model.md]
depends_on: [p4-08-ai-cost, p4-06-hosting-jobs, p4-05-payment-provider]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-dedd060d
claimed_at: 2026-12-29T03:22:44+0530
branch: 
created: 2026-12-23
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

- [ ] AC1 — `architecture/cost-model.md` gives ₹ per book per tier and type from the measured numbers of `p4-08`, `p4-09`, `p4-06` and `p4-05` only, each traced to its README row.
- [ ] AC2 — Payment fees for an individual seller, refunds and failed books are in it; what stays UNVERIFIED is listed with what would settle it.
- [ ] AC3 — Price per tier the owner could set at a stated margin, as options for the owner, not decisions.
- [ ] AC4 — The loop sign up → order with sign-up credits → delete → sign up again (f01 AC29) yields a free book per L4 code; the cost model prices it, and F9 or the owner is asked whether sign-up credits need a guard (from p4-17…f1.f1).
- [ ] AC5 — From `p4-03-page-fit.m1-round-1-findings` round-1 finding 2: the writer's words-written ratio is taken per book size (and type) from p4-03's README after `p4-03-page-fit.m2-gathered`, never the pooled 1.44; at +15% the 120-page figure is 1.60.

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

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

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
