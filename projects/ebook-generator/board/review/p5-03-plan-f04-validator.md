---
id: p5-03-plan-f04-validator
title: "Plan feature 04 (validate the content) for the core-first slice"
phase: 5
agent: planner
reviewer: reviewer-plan
status: review
modules: [projects/ebook-generator/specs/features/feature-04-validator.md, projects/ebook-generator/plans/feature-04-validator.md]
depends_on: [p5-02-plan-f03-generation]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T07:30:38+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p5-03-plan-f04-validator — Plan feature 04 (validate the content) for the core-first slice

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

Feature 04 judges each part before it reaches the book: the free checks, the AI judge, and the readability limits for English and Hindi, with up to 2 regenerations per part inside an attempt and the disclaimer page added by generation (`validator`, carried by `generation`, `content-policy`, `ai-text`; module map F4 and §Core-first slice). After this card the board holds the build cards that keep a bad part out of a finished book.

The slice is the owner's core first (HANDOFF §Decisions 2026-12-23: order, pay, download the PDF, in English and
Hindi), built on this Mac with every outside service behind its port on a local stand-in (2026-12-28: text AI by
setting, placeholder pictures, Razorpay test mode or a fake, email and SMS to a local log). One feature, one planning
session: this card plans `feature-04-validator` only and writes no code.

## Why these dependencies

`depends_on: [p5-02-plan-f03-generation]`: the validator runs inside generation's attempts, and the regenerations per part and the disclaimer page are `generation`'s (module map F4 carriers). This plan's cards touch `generation` and must sit after, and `depends_on`, the generation cards `p5-02` writes.

## Acceptance criteria

- [x] AC1 — Given `projects/ebook-generator/specs/features/feature-04-validator.md`, when the plan is written, then `projects/ebook-generator/plans/feature-04-validator.md` exists from `factory/templates/plan-table.md`, opens with an INDEX, stays at or under 300 lines, and holds a phase table (no prose plan) for the core-first part only: free checks, the AI judge through `ai-text` (a judge model different from the writer, ADR 0004), readability limits for English and Hindi, regenerations inside an attempt, the disclaimer page decision with `content-policy`'s dated wording.
- [x] AC2 — Given the feature file's acceptance criteria, then each is either covered by a named card of this plan or listed in the plan as later (outside the core-first slice, owner 2026-12-23) with the feature or slice that will carry it; none is silently dropped (DoD §Plan, read under the core-first decision).
- [x] AC3 — Given the module exclusivity map, then no two concurrently-claimable cards share a module, counting the cards already in `board/todo/` from earlier plans: a card that shares a module with one of them `depends_on` it, by id. A module that does not exist yet is created by the first behaviour card that needs it, never by a layer card.
- [x] AC4 — Given §Finding every list, then the plan's known-issues accounting names every list the re-run `find` returns, each as `whole`, `§<n>, §<m>` or `skipped: ...` (step 4), and every entry loaded becomes exactly one of: a criterion of a named card, a spec edit made by this card to the feature file, or a drop with a one-line reason.
- [x] AC5 — Given the cards written to `board/todo/`, then each has every task-card field, one behaviour as a vertical slice, at most 5 Given/when/then criteria, `modules` from `module-map.md`, an exact `Files to load` (sections, not whole files where a section will do, with that card's known-issues lists found by the rule), its `depends_on`, a test-writer card before it where the invariants are not obvious, and its reviewer with a model and effort by the review-depth rule (Opus 5.5 `xhigh` for payment, refund and deletion code; app code at Sonnet 5.5 `medium`, `high` for payments, refunds, deletion and page fit). Each plans against the local stand-ins, not a live service.
- [x] AC6 — Given the card's commits, then none touches `../ebook-app` and none edits a file outside this card's `modules`, the new cards in `board/todo/` and `plans/INDEX.md` (one row for this plan; the first plan creates it and sets row 9 of `projects/ebook-generator/INDEX.md`). A spec edit the plan needs outside `modules` is listed in the plan's Risks and the handoff log for the coordinator, not made.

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
| `projects/ebook-generator/specs/features/feature-04-validator.md` | the feature planned, whole |
| `projects/ebook-generator/specs/SPEC.md` | §Scope, §F4, §F3 (attempts), §Non-functional requirements, §Constraints and decisions (C6 disclaimer) |
| `projects/ebook-generator/adr/0004-text-ai.md` | the judge, its independence, the release bar's checks |
| `projects/ebook-generator/adr/0005-image-ai.md` | the image checks on placeholder pictures |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` | regenerations inside a job's attempt |
| `projects/ebook-generator/architecture/book-schema.md` | what a part is, what is judged |

**Known-issues lists.** Today's `find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'` returns the 18 lists
below; the selection is today's reading of §Finding every list step 3 for the modules named in the Goal. Re-run the
find and `factory/scripts/tests/known-issues-rule.sh` first; if a list was added or a section's tag changed, the rule
wins over this table. Every list: read its header and INDEX (step 2).

| List | Load (step 3) |
|---|---|
| `projects/ebook-generator/adr/known-issues-adr.md` | whole (§1-§6: `validator` in §1, §2, §4, §6; `generation` in §3, §5) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` | §5 (untagged, read at Phase 5 seeding) |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` | whole (its header: read when the generation module is planned) |
| `projects/ebook-generator/prototypes/print-files/known-issues-print-files.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/prototypes/renderer-bench/known-issues-renderer-bench.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f01.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f02.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f03.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f04.md` | whole (the feature planned) |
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
- The parts of `feature-04-validator` outside the core-first slice: limits for the other seven languages (F12), judging only a rewritten part (F7), the image judge on a real image model (`p4-09`). They are listed in the plan as later,
  not cut into cards now.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29, 4 items fixed: G2's tests asked card 05
  for the record field that card 07 builds (moved out of G2 and 05 AC4); card 05 would have read `library.disclaimerOf`,
  which no card builds (dropped: version 1 only); `p5-09`'s ten `p6-f11-…` cards, pushed while this plan was written,
  left 11 and 12 unordered against them on `languages` and `src/app` (11 now depends on `p6-f11-09`); two cross-references
  in the plan named the wrong criterion.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `plans/feature-04-validator.md:3-11` (INDEX), `:22-44` phase table (`:29-41` rows), 188 lines (`wc -l`); slice `:14-16`; judge through `ai-text` (f03-07, `:98`, `:108`), readability `:36`, `:38`, regenerations (05, f03-10/-11) `:99`, disclaimer with `content-policy`'s dated wording `:29`, `:55-57` | Yes |
| AC2 | `plans/feature-04-validator.md:84-108` (rows `:88-108`): AC1-AC30 and AC9a each a card of this plan, an earlier plan's card, or later with its carrier (AC2-AC7, AC27, AC29) | Yes |
| AC3 | `:64-82` and the script below: 100 open cards (this plan's 13, `p5-09`'s 10 included), 10 pairs, none with a `p6-` card, no cycle, no missing dependency; `validator`, `layout` and `generation` cards depend on f03-07, f03-05, f03-12 by id | Yes |
| AC4 | `:110-163` (lists `:118-129`, entries `:131-163`): 18 lists named (`find` re-run), each `whole`, sections or `skipped` with the reason; every entry loaded is a criterion, a spec edit or dropped with a reason; `known-issues-rule.sh` passes | Yes |
| AC5 | `board/todo/p6-f04-01` … `-13`: every field; 5 criteria each; Files to load by section with each card's lists by the rule; test-writer 03 before 04 and 05 (groups G1, G2, each needing only code at or before its card); `reviewer-code` Opus 5.5 `high`, authors Sonnet 5.5 `medium`, `high` for 05 (page fit); every card on local fakes (10's paid run is the owner's, Risk 5) | Yes |
| AC6 | the card's commits touch only `specs/features/feature-04-validator.md` (AC4, AC9a, AC10, AC11, AC13-AC15, AC19, AC26, AC30, A8, Q2, D1, D3-D10, traces), `plans/feature-04-validator.md`, `plans/INDEX.md` row 6, the 13 cards and this card; edits outside them are Risk 8 and the handoff log | Yes |

Exclusivity method (for the reviewer to re-run): read every card in `board/{todo,in-progress,review,blocked}/`, take
`modules` and `depends_on` from the frontmatter, close `depends_on` transitively, and report every pair that shares a
module (equal paths, or one a parent directory of the other) with neither reaching the other. At `e97d19c8` plus this
card's cards: 100 cards, 10 pairs (`p0f-53`/`-56`/`-57`, `p0f-54`/`-55`/`-56`, and `p0f-55…m1` against the planning
cards `p5-03`, `-04`, `-06`, `-08`, `-09`), none with a `p6-` card. `factory/scripts/tests/any-tool.sh` (exit 0) and
`known-issues-rule.sh` pass. Spec edits made: known-issues-f04 f1.f1.m1, f1.m1, f1.m3, f1.f1.m2, m1 (D6), m2 (D7), m3
(AC9a); known-issues-spec p2-20.m2, p2-20.m3; this card's own D8-D10.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28; `orchestrator.md` §Cost discipline). Author: `planner`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: seeded by the Phase 5 coordinator after the Phase 4 gate (HANDOFF §Next action). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: plan `plans/feature-04-validator.md` and 13 cards `p6-f04-01` … `-13` written; feature-04 spec edits (AC9a, D6-D10, known-issues fixes). **For the coordinator (plan Risk 8, not made here):** module-map rows `validator` (`freeChecks` 4th argument `ctx` and `results`, `calibrate`, owns `validator_calibrations`), `content-policy` (`disclaimer`, `setDisclaimer` shapes), `languages` (`badChars` answer), `notifications` (kind `disclaimer-added`); `account-deletion.md` rows for `validator_calibrations`, `policy_disclaimers`; f03 plan §Generation interface: `freeChecks` row → this plan's §Validator interface, `judge` gains `marks` (f03 KI §4 f6), f03-07 and f03-11 load §Validator interface; SIGN-OFF delegated list + f04 D6-D10; `specs/INDEX.md` row 04 258 → 273 lines; ANSWERS/SPEC for spec p2-15.m2 (f04 D4's F5, N5's X11) and SIGN-OFF X11 (p2-15.m5); feature-12 AC21/AC23 to mirror f04 AC15/AC4 (`p5-08`). Overlaps: `p5-04` orders its `layout` cards against `p6-f04-02` and adds the page to its three templates (Risk 1), its `validator` cards after `p6-f04-11` (Risk 2); `p5-08` extends `badChars` and owns the font coverage test (Risk 4); `p5-06`'s A12 book page depends on `p6-f04-07` (Risk 6); f03-16 keeps its orders unticked or depends on `p6-f04-05` (Risk 7); if `p5-09`'s review renames `p6-f11-09`, carry it into `p6-f04-11` (Risk 10). Owner items for HANDOFF: the calibration run's spend (Risk 5), approving the six drafted wordings, the Hindi native reader on them.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). plan plans/feature-04-validator.md and 13 cards p6-f04-01..13 written, pre-flight done; next: reviewer-plan (Opus 5.5 high), round 1
