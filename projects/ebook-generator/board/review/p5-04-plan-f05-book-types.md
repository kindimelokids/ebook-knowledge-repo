---
id: p5-04-plan-f05-book-types
title: "Plan feature 05 (lay out the book by its type) for the core-first slice"
phase: 5
agent: planner
reviewer: reviewer-plan
status: review
modules: [projects/ebook-generator/specs/features/feature-05-book-types.md, projects/ebook-generator/plans/feature-05-book-types.md]
depends_on: [p5-02-plan-f03-generation]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-29T07:30:46+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p5-04-plan-f05-book-types — Plan feature 05 (lay out the book by its type) for the core-first slice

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

Feature 05 lays out each of the four book types in its theme and makes the screen PDF (`layout`, carried by `book-model` and `render`; ADR 0003: Typst for every PDF). After this card the board holds the build cards that turn stored content into the screen PDF of each type, in English and Hindi.

The slice is the owner's core first (HANDOFF §Decisions 2026-12-23: order, pay, download the PDF, in English and
Hindi), built on this Mac with every outside service behind its port on a local stand-in (2026-12-28: text AI by
setting, placeholder pictures, Razorpay test mode or a fake, email and SMS to a local log). One feature, one planning
session: this card plans `feature-05-book-types` only and writes no code.

## Why these dependencies

`depends_on: [p5-02-plan-f03-generation]`: a generation attempt calls `render` (module map F3 carriers), so `p5-02`'s plan decides that call. This plan schedules the `layout` and `render` cards and must see `p5-02`'s cards so as not to cut a second `render` card beside them.

## Acceptance criteria

- [ ] AC1 — Given `projects/ebook-generator/specs/features/feature-05-book-types.md`, when the plan is written, then `projects/ebook-generator/plans/feature-05-book-types.md` exists from `factory/templates/plan-table.md`, opens with an INDEX, stays at or under 300 lines, and holds a phase table (no prose plan) for the core-first part only: the four types' layouts in their approved themes (2026-12-24), page fit, and the screen PDF in RGB through Typst (ADR 0003), for English and Hindi text.
- [ ] AC2 — Given the feature file's acceptance criteria, then each is either covered by a named card of this plan or listed in the plan as later (outside the core-first slice, owner 2026-12-23) with the feature or slice that will carry it; none is silently dropped (DoD §Plan, read under the core-first decision).
- [ ] AC3 — Given the module exclusivity map, then no two concurrently-claimable cards share a module, counting the cards already in `board/todo/` from earlier plans: a card that shares a module with one of them `depends_on` it, by id. A module that does not exist yet is created by the first behaviour card that needs it, never by a layer card.
- [ ] AC4 — Given §Finding every list, then the plan's known-issues accounting names every list the re-run `find` returns, each as `whole`, `§<n>, §<m>` or `skipped: ...` (step 4), and every entry loaded becomes exactly one of: a criterion of a named card, a spec edit made by this card to the feature file, or a drop with a one-line reason.
- [ ] AC5 — Given the cards written to `board/todo/`, then each has every task-card field, one behaviour as a vertical slice, at most 5 Given/when/then criteria, `modules` from `module-map.md`, an exact `Files to load` (sections, not whole files where a section will do, with that card's known-issues lists found by the rule), its `depends_on`, a test-writer card before it where the invariants are not obvious, and its reviewer with a model and effort by the review-depth rule (Opus 5.5 `xhigh` for payment, refund and deletion code; app code at Sonnet 5.5 `medium`, `high` for payments, refunds, deletion and page fit). Each plans against the local stand-ins, not a live service.
- [ ] AC6 — Given the owner's G8 (HANDOFF §Decisions 2026-12-29: every template's text of 24 pt or below is 100% black ink, option (a), on screen and in print), then this card amends `feature-05-book-types.md` so each theme criterion says so, and records in the plan that no document argued (a) over (b) (`architecture/known-issues-architecture.md` §5 finding 4); the theme and template cards it cuts carry it as a criterion.
- [ ] AC7 — Given `architecture/known-issues-architecture.md` §6 finding 1 (page fit beyond ±25% writer bias untested), then the plan carries it as a criterion of the page-fit card or as a named risk with the free `fit_bias.py` runs that settle it.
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
| `projects/ebook-generator/specs/features/feature-05-book-types.md` | the feature planned, whole |
| `projects/ebook-generator/specs/SPEC.md` | §Scope, §F5, §Non-functional requirements, §Constraints and decisions |
| `projects/ebook-generator/adr/0003-render-engine.md` | Typst, the overflow check, screen RGB, right to left by template rule |
| `projects/ebook-generator/adr/0005-image-ai.md` | frame sizes and placeholder pictures the layout places |
| `projects/ebook-generator/architecture/book-schema.md` | sections and their order per type (`book-model`) |
| `projects/ebook-generator/design/book-themes/` INDEX | the four approved themes and the Hindi samples |

**Known-issues lists.** Today's `find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'` returns the 18 lists
below; the selection is today's reading of §Finding every list step 3 for the modules named in the Goal. Re-run the
find and `factory/scripts/tests/known-issues-rule.sh` first; if a list was added or a section's tag changed, the rule
wins over this table. Every list: read its header and INDEX (step 2).

| List | Load (step 3) |
|---|---|
| `projects/ebook-generator/adr/known-issues-adr.md` | §3, §4, §6 (`render`, `book-model`, `layout`) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` | §5 (untagged, read at Phase 5 seeding; G8), §6 (`layout`) |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/prototypes/print-files/known-issues-print-files.md` | whole (its header: read when the renderer is planned; G8) |
| `projects/ebook-generator/prototypes/renderer-bench/known-issues-renderer-bench.md` | whole (`render`) |
| `projects/ebook-generator/specs/features/known-issues-f01.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f02.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f03.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f04.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f05.md` | whole (the feature planned) |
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
- The parts of `feature-05-book-types` outside the core-first slice: the print-ready interior, the wrap cover and EPUB (F8 later), Urdu right to left (F12 later), production fonts and their licences (ADR 0003, deferred). They are listed in the plan as later,
  not cut into cards now.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29, 5 items fixed (card 02 re-cut as `p6-f05-02-shared-front-pages` once `p5-03`'s cards landed:
  `p6-f04-02` draws the Course disclaimer page, 04, 06, 07 draw it in their themes, and 02, 04, 09 now follow
  `p6-f04-02`, `p6-f04-12`, `p6-f04-07`; AC31 named its
  covering cards, f03-06 AC1 and the write cards, instead of "later"; Risk 4's how-to dear-end line corrected, Premium
  English ₹115.35 is under ₹122; card 05's title quoting simplified for the scripts; 08 made to depend on 07, so its
  how-to fixtures run on real templates and no test needs a later card's code).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `plans/feature-05-book-types.md:1-210` (INDEX :3; phase table :25-46, no prose plan; the four types' layouts in their themes: 02, 04, 06, 07, Course by f03-04; page fit 08, 09; screen PDF through Typst, RGB: 02, 04, 06, 07 via f03-05; English and Hindi in every card) | yes |
| AC2 | `plans/feature-05-book-types.md:94-122` (AC1-AC31 each a card, or later with its carrier: AC25-AC26 feature 08, AC29-AC30 feature 07, EPUB and Urdu features 08 and 12) | yes |
| AC3 | `plans/feature-05-book-types.md:64-78`; `python3 -I scratchpad/p504/excl.py board` over 109 open cards, `p5-03`'s and `p5-09`'s included (parent and child paths shared, `blocked/` included): 0 pairs among app cards, no cycle, no missing dependency; the 10 factory and planning pairs involve no `p6-` card (Risk 8). No module is new: all are created by f02/f03 cards (:80-92) | yes |
| AC4 | `plans/feature-05-book-types.md:124-183` (18 lists named: whole, sections, or skipped with the reason; step 3 literal; every entry loaded accounted: criterion, spec edit or dropped); `find` and `known-issues-rule.sh` re-run 2026-12-29 | yes |
| AC5 | `board/todo/p6-f05-01…10` (every task-card field; ≤5 Given/when/then criteria; modules from the map; Files to load by section with each card's lists by the rule; depends_on; test-writer 08 before 09; reviewer Opus 5.5 `high`, authors Sonnet 5.5 `medium`, `high` for page fit 08, 09; fakes and placeholders only) | yes |
| AC6 | `specs/features/feature-05-book-types.md:34` (Theme), :77 (AC9), :248 (D12); `plans/feature-05-book-types.md:199` (Risk 1: no document argued (a) over (b), `known-issues-architecture.md` §5 finding 4); criteria 02, 04, 06, 07 AC4 | yes |
| AC7 | `p6-f05-08` AC3, `p6-f05-09` AC4 (how-to at +75% and −29% on the Typst templates); `plans/feature-05-book-types.md:200` (Risk 2: the free `fit_bias.py` runs at 0.35, 0.50, 0.75) | yes |
| AC8 | `git show --stat` of this card's commit: `feature-05-book-types.md` (297 lines), the plan, `plans/INDEX.md` row 7, the 10 new cards and this card; nothing in `../ebook-app`; edits outside listed in plan Risk 9 and the handoff log | yes |

`factory/scripts/tests/any-tool.sh` exit 0; `known-issues-rule.sh` exit 0.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28; `orchestrator.md` §Cost discipline). Author: `planner`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: seeded by the Phase 5 coordinator after the Phase 4 gate (HANDOFF §Next action). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed; planned. Plan `plans/feature-05-book-types.md`, cards
  `p6-f05-01` to `-10` in `todo/`, feature-05 amended (G8, A5/AC22 m = max(T, R), D10-D12, known-issues edits; 297 lines).
  Owner-delegated 2026-12-28 (recommended option): Risks 1, 3-7. **For the coordinator** (plan Risk 9, not made here):
  module-map rows `layout`, `render`, `writer`, `generation`, §Boundary test; feature-06 AC7 and feature-03 D7/AC1
  (m = max(T, R) per type); `p6-f03-04` AC4 note (G8 ink reading, D12); `p6-f02-14` AC2 (`profile.caseHeadingSet`,
  Risk 7); `p6-f03-01` the `Profile` type; cost-model per-type rows and break-even picture prices (Risk 4); SPEC N5/F5
  G8 sentence; SIGN-OFF D10-D12; `specs/INDEX.md` feature-05 285 → 297 lines. Overlaps: `p5-03` (validator) cards on
  `generation` or `languages` and `p5-09` cards on `languages` must be ordered against 09 and 04/06/07 (Risk 8).
  Rebased over `p5-03`'s and `p5-09`'s plans: 02 re-cut (front pages only), 02 → `p6-f04-02`, 04 → `p6-f04-12`,
  09 → `p6-f04-07`; `known-issues-f01.md`'s new sections (tagged `accounts`, `jobs`, `app`, `orders`, `account-closure`,
  `tests`) name no module this plan schedules on.
  Not reviewed by its author. Next: `reviewer-plan`, Opus 5.5 `high`.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 1). feature 05 core slice planned: 10 cards p6-f05-01..10, ordered after p5-03/p5-09; coordinator edits in plan Risk 9
