---
id: p5-02-plan-f03-generation
title: "Plan feature 03 (generate the book, with progress) for the core-first slice"
phase: 5
agent: planner
reviewer: reviewer-plan
status: review
modules: [projects/ebook-generator/specs/features/feature-03-generation.md, projects/ebook-generator/plans/feature-03-generation.md]
depends_on: [p5-01-plan-f02-order]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-f266b915
claimed_at: 2026-12-29T05:45:13+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p5-02-plan-f03-generation — Plan feature 03 (generate the book, with progress) for the core-first slice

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

Feature 03 makes the book an order paid for: order jobs, attempts that stop at the end, the writer, images, the validator call, render, the library entry, progress and notices, and the refund of a book that fails (`generation`, carried by `orders`, `writer`, `ai-text`, `images`, `validator`, `render`, `library`, `notifications`, `billing`, `jobs`, `metering`, `blob-store`, `book-model`; module map F3). After this card the board holds the build cards that turn a paid order into a finished book on this Mac.

The slice is the owner's core first (HANDOFF §Decisions 2026-12-23: order, pay, download the PDF, in English and
Hindi), built on this Mac with every outside service behind its port on a local stand-in (2026-12-28: text AI by
setting, placeholder pictures, Razorpay test mode or a fake, email and SMS to a local log). One feature, one planning
session: this card plans `feature-03-generation` only and writes no code.

## Why these dependencies

`depends_on: [p5-01-plan-f02-order]`: `orders` owns F3's deadlines, delay notice and refunds (module map §Flows to modules), and a paid order starts generation. This plan cuts its `generation` cards against the order hand-off and the `orders` and `jobs` cards that `p5-01` writes, and must `depends_on` them where they share a module.

## Acceptance criteria

- [ ] AC1 — Given `projects/ebook-generator/specs/features/feature-03-generation.md`, when the plan is written, then `projects/ebook-generator/plans/feature-03-generation.md` exists from `factory/templates/plan-table.md`, opens with an INDEX, stays at or under 300 lines, and holds a phase table (no prose plan) for the core-first part only: order jobs with attempts and the stop at the end, writing by `writer` through `ai-text` (DeepSeek by setting, ADR 0004), placeholder pictures through `images` (ADR 0005), the call to `validator`, render of the screen PDF, progress and the ready, delayed and refunded notices by email, and the failed book's refund.
- [ ] AC2 — Given the feature file's acceptance criteria, then each is either covered by a named card of this plan or listed in the plan as later (outside the core-first slice, owner 2026-12-23) with the feature or slice that will carry it; none is silently dropped (DoD §Plan, read under the core-first decision).
- [ ] AC3 — Given the module exclusivity map, then no two concurrently-claimable cards share a module, counting the cards already in `board/todo/` from earlier plans: a card that shares a module with one of them `depends_on` it, by id. A module that does not exist yet is created by the first behaviour card that needs it, never by a layer card.
- [ ] AC4 — Given §Finding every list, then the plan's known-issues accounting names every list the re-run `find` returns, each as `whole`, `§<n>, §<m>` or `skipped: ...` (step 4), and every entry loaded becomes exactly one of: a criterion of a named card, a spec edit made by this card to the feature file, or a drop with a one-line reason.
- [ ] AC5 — Given the cards written to `board/todo/`, then each has every task-card field, one behaviour as a vertical slice, at most 5 Given/when/then criteria, `modules` from `module-map.md`, an exact `Files to load` (sections, not whole files where a section will do, with that card's known-issues lists found by the rule), its `depends_on`, a test-writer card before it where the invariants are not obvious, and its reviewer with a model and effort by the review-depth rule (Opus 5.5 `xhigh` for payment, refund and deletion code; app code at Sonnet 5.5 `medium`, `high` for payments, refunds, deletion and page fit). Each plans against the local stand-ins, not a live service.
- [ ] AC6 — Given the plan's first card that touches `jobs` (unless `p5-01`'s plan already carries it), then it carries `adr/known-issues-adr.md` §ADR 0002 fix card .f1-retention-sweep finding 1 (a plain `deleteJob` of a `retry` row reads as a loss and runs `giveUp` for a book that was made) as a criterion.
- [ ] AC7 — Given ADR 0004's release bar, then no card opens a paying tier on a model: the plan's cards run every text purpose on the local setting and the bar stays a named gate before a paying tier (ADR 0004; G3's B1-B4 rerun is the owner's, not a card here).
- [ ] AC8 — Given the card's commits, then none touches `../ebook-app` and none edits a file outside this card's `modules`, the new cards in `board/todo/` and `plans/INDEX.md` (one row for this plan; the first plan creates it and sets row 9 of `projects/ebook-generator/INDEX.md`). A spec edit the plan needs outside `modules` is listed in the plan's Risks and the handoff log for the coordinator, not made.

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
| `projects/ebook-generator/specs/features/feature-03-generation.md` | the feature planned, whole |
| `projects/ebook-generator/specs/SPEC.md` | §Scope, §F3, §F4, §F6 (what generation calls), §Non-functional requirements, §Constraints and decisions |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` | order jobs, retries, `jobs.giveup`, where a long job runs |
| `projects/ebook-generator/adr/0003-render-engine.md` | the render call and the overflow check |
| `projects/ebook-generator/adr/0004-text-ai.md` | writer and judge on `ai-text`, the release bar |
| `projects/ebook-generator/adr/0005-image-ai.md` | placeholder pictures behind `images` |
| `projects/ebook-generator/adr/0006-data-and-storage.md` | where the book's content and files are stored |
| `projects/ebook-generator/architecture/book-schema.md` | the content generation writes (schema 1.1) |
| `projects/ebook-generator/architecture/cost-model.md` | §Text per book, per tier and type, §Refunds and failed books (`metering`) |
| `projects/ebook-generator/design/app/direction-2/INDEX.md` | a10 order progress, a18 notices, to cite in build cards |

**Known-issues lists.** Today's `find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'` returns the 18 lists
below; the selection is today's reading of §Finding every list step 3 for the modules named in the Goal. Re-run the
find and `factory/scripts/tests/known-issues-rule.sh` first; if a list was added or a section's tag changed, the rule
wins over this table. Every list: read its header and INDEX (step 2).

| List | Load (step 3) |
|---|---|
| `projects/ebook-generator/adr/known-issues-adr.md` | whole (§1-§6: `images`, `generation`, `validator`, `jobs`, `render`, `ai-text`, `writer`, `metering`, `book-model`, `messaging`) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` | §1, §2, §8 (`billing`), §3, §4 (`metering`), §5 (untagged, read at Phase 5 seeding) |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` | whole (its header: read when the generation module is planned) |
| `projects/ebook-generator/prototypes/print-files/known-issues-print-files.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/prototypes/renderer-bench/known-issues-renderer-bench.md` | whole (`render`) |
| `projects/ebook-generator/specs/features/known-issues-f01.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f02.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f03.md` | whole (the feature planned) |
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
- The parts of `feature-03-generation` outside the core-first slice: previews, rewrite, check and fix jobs (F7, F10), real image models (`p4-09`, deferred), text messages for phone-only accounts. They are listed in the plan as later,
  not cut into cards now.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29, 3 items fixed (Files to load
  paths written with sections outside the backticks; `f05` §Medium loaded because its INDEX line names images; the
  exclusivity script re-run with the coordinator's swap applied, and the remaining collisions named in Risks 1, 15).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `plans/feature-03-generation.md:1-224` (INDEX :3, phase table :21-46, no prose plan; core slice only) | yes |
| AC2 | `plans/feature-03-generation.md:102-125` (AC1-AC19 and AC6a: a card, or later with its carrier) | yes |
| AC3 | `plans/feature-03-generation.md:71-100`; `python3 excl.py board` (61 open cards after the rebase onto `2ca3945`: 6 app collisions, all f02-14/-15 vs 04, 09, 12, gone with Risk 1's swap; 5 among p0f factory cards, Risk 15); modules created by their first behaviour card (Risk 6) | yes, given the swap |
| AC4 | `plans/feature-03-generation.md:127-191` (18 lists named; every entry loaded accounted, f02 m9 added by `2ca3945` included); `known-issues-rule.sh` exit 0 | yes |
| AC5 | the 16 cards `board/todo/p6-f03-01…16` (every field, <=5 criteria, map modules, exact Files to load with their lists, depends_on, test-writer 08 before 11, 12, reviewer and effort; local stand-ins) | yes |
| AC6 | `plans/feature-03-generation.md:125` (carried by `p6-f02-07` AC3, `p5-01`'s plan) | yes |
| AC7 | Risk 11 (`:218`); `p6-f03-01` AC5, `p6-f03-07` AC2 (local setting; no paying tier) | yes |
| AC8 | `git show --stat` of this card's commit: only `feature-03-generation.md` (spec), the plan, `plans/INDEX.md` row 2 and the 16 new cards; outside edits listed in Risk 12 | yes |

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28; `orchestrator.md` §Cost discipline). Author: `planner`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: seeded by the Phase 5 coordinator after the Phase 4 gate (HANDOFF §Next action). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: plan `plans/feature-03-generation.md` and 16 cards `p6-f03-01`…`-16` written; feature-03 spec edits AC6a, A6, D1-D6 (owner-delegated 2026-12-28: recommended option). **For the coordinator:** in `p6-f02-14` replace `p5-02-plan-f03-generation` with `p6-f03-12-attempts-to-the-callers-policy` (it reaches `p6-f03-02` createBook, `p6-f03-09` notify, `p6-f03-04` through its chain); edits outside this card's modules in plan Risk 12. Next: `reviewer-plan`.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 1). plan plans/feature-03-generation.md + 16 cards p6-f03-01..16 + feature-03 spec edits (AC6a, A6, D1-D6); coordinator swap: p6-f02-14 depends_on p5-02 -> p6-f03-12
