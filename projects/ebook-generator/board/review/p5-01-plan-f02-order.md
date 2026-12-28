---
id: p5-01-plan-f02-order
title: "Plan feature 02 (order a book) for the core-first slice"
phase: 5
agent: planner
reviewer: reviewer-plan
status: review
modules: [projects/ebook-generator/specs/features/feature-02-order.md, projects/ebook-generator/plans/feature-02-order.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-f266b915
claimed_at: 2026-12-29T05:07:45+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p5-01-plan-f02-order — Plan feature 02 (order a book) for the core-first slice

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Feature 02 owns the core flow: the order form, the topic check, the quote, the per-book payment step, the deadlines and delay notice, and the refund of a failed order (`orders`, carried by `catalog`, `content-policy`, `billing`, `library` (`createBook`), `accounts`, and `jobs` for the deadlines; module map §Flows to modules F2 and §Core-first slice). After this card the board holds the build cards for ordering a book, and the order of the remaining seven planning cards is confirmed or corrected.

The slice is the owner's core first (HANDOFF §Decisions 2026-12-23: order, pay, download the PDF, in English and
Hindi), built on this Mac with every outside service behind its port on a local stand-in (2026-12-28: text AI by
setting, placeholder pictures, Razorpay test mode or a fake, email and SMS to a local log). One feature, one planning
session: this card plans `feature-02-order` only and writes no code.

## Why these dependencies

None: this is the first Phase 5 card (HANDOFF §Next action: seed first `feature-02-order`, the owner of the core flow). Every other planning card depends on it directly or through `p5-02`.

## Acceptance criteria

- [x] AC1 — Given `projects/ebook-generator/specs/features/feature-02-order.md`, when the plan is written, then `projects/ebook-generator/plans/feature-02-order.md` exists from `factory/templates/plan-table.md`, opens with an INDEX, stays at or under 300 lines, and holds a phase table (no prose plan) for the core-first part only: form, topic check (refused topics, sensitive kind, disclaimer tick), quote from `catalog` per-book prices, the hand-off to the per-book payment, deadlines and the delay notice, and the refund of a failed order with the failed order's page showing the full record beside what was refunded (owner 2026-12-24, f02 AC29 with f03 AC17).
- [x] AC2 — Given the feature file's acceptance criteria, then each is either covered by a named card of this plan or listed in the plan as later (outside the core-first slice, owner 2026-12-23) with the feature or slice that will carry it; none is silently dropped (DoD §Plan, read under the core-first decision).
- [x] AC3 — Given the module exclusivity map, then no two concurrently-claimable cards share a module, counting the cards already in `board/todo/` from earlier plans: a card that shares a module with one of them `depends_on` it, by id. A module that does not exist yet is created by the first behaviour card that needs it, never by a layer card.
- [x] AC4 — Given §Finding every list, then the plan's known-issues accounting names every list the re-run `find` returns, each as `whole`, `§<n>, §<m>` or `skipped: ...` (step 4), and every entry loaded becomes exactly one of: a criterion of a named card, a spec edit made by this card to the feature file, or a drop with a one-line reason.
- [x] AC5 — Given the cards written to `board/todo/`, then each has every task-card field, one behaviour as a vertical slice, at most 5 Given/when/then criteria, `modules` from `module-map.md`, an exact `Files to load` (sections, not whole files where a section will do, with that card's known-issues lists found by the rule), its `depends_on`, a test-writer card before it where the invariants are not obvious, and its reviewer with a model and effort by the review-depth rule (Opus 5.5 `xhigh` for payment, refund and deletion code; app code at Sonnet 5.5 `medium`, `high` for payments, refunds, deletion and page fit). Each plans against the local stand-ins, not a live service.
- [x] AC6 — Given the planning order in HANDOFF §Next action (f03, f04, f05, f09, f08, f01, f12 after this one), when a dependency this plan finds demands another order, then the plan's Risks section says which and why, and the handoff log names the `depends_on` change for the coordinator to make on cards `p5-02` to `p5-08`; if none is needed, the plan says so in one line.
- [x] AC7 — Given the first card of this plan that touches `jobs` (the deadlines), then it carries `adr/known-issues-adr.md` §ADR 0002 fix card .f1-retention-sweep finding 1 (success-path deletes fenced to the active attempt) as a criterion, or names the later card that does.
- [x] AC8 — Given the quote, then its prices are `catalog` data set in the admin view (SPEC §Scope), seeded for local use with the planning prices of G5 (Basic ₹23, Premium ₹122), never written into code; the refund path follows `architecture/provider-calls.md` (the refund outside the transaction).
- [x] AC9 — Given the card's commits, then none touches `../ebook-app` and none edits a file outside this card's `modules`, the new cards in `board/todo/` and `plans/INDEX.md` (one row for this plan; the first plan creates it and sets row 9 of `projects/ebook-generator/INDEX.md`). A spec edit the plan needs outside `modules` is listed in the plan's Risks and the handoff log for the coordinator, not made.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/planner.md` | role |
| `factory/skills/plan-feature/SKILL.md` | the sequence, cutting cards, module exclusivity, Done when |
| `factory/templates/plan-table.md` | the plan's shape; prose plans are rejected |
| `factory/templates/task-card.md` | every card this plan writes |
| `factory/standards/task-sizing.md` | what one card holds |
| `factory/standards/review-loop.md` §Finding every list | the rule; **re-run it**: the lists named below are today's `find`, a copy that may be stale |
| `factory/standards/definition-of-done.md` §Plan | the gate this card closes on |
| `factory/agents/reviewer-plan.md` | the pre-flight checklist |
| `projects/ebook-generator/board/HANDOFF.md` §Decisions made since KICKOFF | rows: 2026-12-23 core first, individual seller, current usage limit; 2026-12-24 phone matters; 2026-12-28 local first, review depth by risk, lean review; 2026-12-29 G1-G12, D1-D10. Never re-ask them |
| `projects/ebook-generator/architecture/module-map.md` | §Modules, §Allowed calls, §Flows to modules, §Core-first slice, §Rules every module keeps |
| `projects/ebook-generator/specs/features/feature-02-order.md` | the feature planned, whole |
| `projects/ebook-generator/specs/SPEC.md` | §Scope, §Users and roles, §F2, §F3 (the order's deadlines and refunds), §Non-functional requirements, §Constraints and decisions |
| `projects/ebook-generator/adr/0001-payment-provider.md` | the payment and refund calls `orders` hands to `billing` |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` | deadlines and the delay notice run on `jobs` |
| `projects/ebook-generator/adr/0004-text-ai.md` | the topic check calls `ai-text` |
| `projects/ebook-generator/adr/0006-data-and-storage.md` | what the order stores and keeps |
| `projects/ebook-generator/architecture/provider-calls.md` | the refund's provider call and its record (`risk-001`) |
| `projects/ebook-generator/architecture/cost-model.md` | §Refunds and failed books, §Prices the owner could set |
| `projects/ebook-generator/design/app/direction-2/INDEX.md` | the order screens to cite in build cards (a07 form, a08 summary and price, a10 progress, b05 pay), phone views included |

**Known-issues lists.** Today's `find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'` returns the 18 lists
below; the selection is today's reading of §Finding every list step 3 for the modules named in the Goal. Re-run the
find and `factory/scripts/tests/known-issues-rule.sh` first; if a list was added or a section's tag changed, the rule
wins over this table. Every list: read its header and INDEX (step 2).

| List | Load (step 3) |
|---|---|
| `projects/ebook-generator/adr/known-issues-adr.md` | §3, §4, §5 (`jobs`, `ai-text`, `catalog`) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` | §1, §2, §8 (`billing`), §3, §4 (`catalog`), §5 (untagged, read at Phase 5 seeding) |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/prototypes/print-files/known-issues-print-files.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/prototypes/renderer-bench/known-issues-renderer-bench.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f01.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f02.md` | whole (the feature planned) |
| `projects/ebook-generator/specs/features/known-issues-f03.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f04.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f05.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f06.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f07.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f08.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f09.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f10.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f11.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f12.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/known-issues-spec.md` | whole (its header: read at every Phase 5 planning card) |

## Out of scope

- Writing or scaffolding any code in `../ebook-app` (the manager pattern; drift protocol in the skill).
- Planning any other feature, or editing another feature's file. 
- The parts of `feature-02-order` outside the core-first slice: free previews, paying with credits or a pack, and anything that needs `ledger` (module map §Core-first slice, `orders` row). They are listed in the plan as later,
  not cut into cards now.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29, 3 items fixed (p6-f02-14 AC2 said
  "when the acceptance commits, then in that same `db.tx`"; `known-issues-architecture.md` §7 was missing from the
  loaded sections, which the rule selects though the seeded table did not; Risk 9's line count was stale).

| AC | Evidence |
|---|---|
| AC1 | `plans/feature-02-order.md`: from `plan-table.md`, INDEX first, 166 lines; §Phase table rows 01-15 cover form, topic check (02, 05, 10), quote (06, 09), the pay hand-off (07, 11), deadlines and delay notice (14), the failed order's refund with the record beside it (15) |
| AC2 | plan §Feature criteria covered: AC1-AC29 with AC5a, AC10a, each a card or later with its carrier (previews: a later f02 plan; credits: after f09's `ledger`; uploads: f06; receipt and $: p5-05) |
| AC3 | plan §Module exclusivity map; a script over the 15 cards' `modules:` (2026-12-29) found no key shared within a phase and none shared with any other card in `todo/`, `in-progress/`, `review/`; every shared key is ordered by `depends_on`. New modules are created by the first behaviour card needing them (01, 02, 06, 07) |
| AC4 | plan §Known-issues accounting: the re-run `find` (18 lists) each named whole, by sections or skipped; 85 loaded entries, each a criterion (02 AC5, 07 AC3-AC5, 11 AC5), a spec edit (AC5a, AC10a with D3), or dropped with a reason |
| AC5 | the 15 cards in `board/todo/p6-f02-*.md`: every template field, 5 Given/when/then criteria each, module keys from the map, section-level `Files to load` with their lists by the rule, `depends_on`, test-first pairs 03, 04, 13, reviewer with model and effort (Opus 5.5 `xhigh` on 04, 07, 11, 13, 15), local stand-ins only |
| AC6 | plan §Risks row 5: no reorder of p5-02..p5-08; row 4 and the handoff log name the coordinator's change (the interim gates on 14 and 15) |
| AC7 | `p6-f02-07` AC3 (this plan's first `jobs` card) carries adr known-issues §ADR 0002 fix card finding 1 |
| AC8 | `p6-f02-06` AC2 (G5 prices as seed data, a test finds none in code); `p6-f02-15` AC2 (`billing.refund` decides in the tx, provider call after, provider-calls.md §The rule) |
| AC9 | the commit touches only `feature-02-order.md`, `plans/feature-02-order.md`, `plans/INDEX.md`, row 9 of the project INDEX, the 15 new cards and this card; edits outside `modules` are listed in plan Risks rows 6, 7, 9 |

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28; `orchestrator.md` §Cost discipline). Author: `planner`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: seeded by the Phase 5 coordinator after the Phase 4 gate (HANDOFF §Next action). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: plan written, `plans/feature-02-order.md`; 15 cards `p6-f02-01` to
  `-15` in `todo/`; feature-02 gains AC5a (m6) and AC10a with D3 (m3, owner-delegated 2026-12-28: recommended option).
  **For the coordinator:** (1) no `depends_on` change on `p5-02` to `p5-08` and no reorder; (2) when `p5-02` and `p5-05`
  are done, replace the interim gates `p5-02-plan-f03-generation` in `p6-f02-14` and `p5-05-plan-f09-payments` in
  `p6-f02-15` with the ids of the cards that create `generation.start` and its events, `notifications.notify`,
  `library.createBook` and `billing.refund` (plan Risk 4); tell `p5-02` that delay and refund notices are cut here;
  (3) seed a planning card for feature 11's core (plan Risk 6); (4) the spec gap of the preset image style (Risk 7);
  (5) outside this card's modules: `specs/INDEX.md` row 02 line count 250 → 262, SPEC F2 step 2 numbers (spec
  p2-20.m9), ANSWERS f02 D1 (p2-15.m2), SIGN-OFF's delegated list gains f02 D3 (Risk 9). Next: `reviewer-plan`.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 1). plan feature-02 core slice written: plans/feature-02-order.md, 15 cards p6-f02-01..15 in todo, AC5a and AC10a added; pre-flight done
