---
id: p5-08-plan-f12-languages
title: "Plan feature 12 (languages), English and Hindi, for the core-first slice"
phase: 5
agent: planner
reviewer: reviewer-plan
status: in-progress
modules: [projects/ebook-generator/specs/features/feature-12-languages.md, projects/ebook-generator/plans/feature-12-languages.md]
depends_on: [p5-03-plan-f04-validator, p5-04-plan-f05-book-types, p5-07-plan-f01-accounts]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T08:55:36+0530
branch: 
created: 2026-12-29
---

# p5-08-plan-f12-languages — Plan feature 12 (languages), English and Hindi, for the core-first slice

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
   - [Carried from p5-01](#carried-from-p5-01)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Feature 12's core part is English and Hindi everywhere: scripts, characters, every message, fonts per script in the layout, readability limits in the validator, the app language (`languages`, carried by `layout`, `validator`, `accounts`, `notifications`, `messaging`; module map F12 and §Core-first slice). After this card the board holds the build cards that make the core slice work in Hindi as well as English.

The slice is the owner's core first (HANDOFF §Decisions 2026-12-23: order, pay, download the PDF, in English and
Hindi), built on this Mac with every outside service behind its port on a local stand-in (2026-12-28: text AI by
setting, placeholder pictures, Razorpay test mode or a fake, email and SMS to a local log). One feature, one planning
session: this card plans `feature-12-languages` only and writes no code.

## Why these dependencies

`depends_on: [p5-03-plan-f04-validator, p5-04-plan-f05-book-types, p5-07-plan-f01-accounts]`: Hindi's readability limits go into the `validator` cards `p5-03` plans, its fonts per script into the `layout` cards `p5-04` plans, and the app language into the `accounts` cards `p5-07` plans. This plan adds to each and must `depends_on` those cards. The rest follow through them.

## Acceptance criteria

- [ ] AC1 — Given `projects/ebook-generator/specs/features/feature-12-languages.md`, when the plan is written, then `projects/ebook-generator/plans/feature-12-languages.md` exists from `factory/templates/plan-table.md`, opens with an INDEX, stays at or under 300 lines, and holds a phase table (no prose plan) for the core-first part only: English and Hindi: scripts and showable characters, digits, every message, Devanagari shaping in the layout, readability limits, the app language; Hindi's native reader before the core launch (owner 2026-12-23).
- [ ] AC2 — Given the feature file's acceptance criteria, then each is either covered by a named card of this plan or listed in the plan as later (outside the core-first slice, owner 2026-12-23) with the feature or slice that will carry it; none is silently dropped (DoD §Plan, read under the core-first decision).
- [ ] AC3 — Given the module exclusivity map, then no two concurrently-claimable cards share a module, counting the cards already in `board/todo/` from earlier plans: a card that shares a module with one of them `depends_on` it, by id. A module that does not exist yet is created by the first behaviour card that needs it, never by a layer card.
- [ ] AC4 — Given §Finding every list, then the plan's known-issues accounting names every list the re-run `find` returns, each as `whole`, `§<n>, §<m>` or `skipped: ...` (step 4), and every entry loaded becomes exactly one of: a criterion of a named card, a spec edit made by this card to the feature file, or a drop with a one-line reason.
- [ ] AC5 — Given the cards written to `board/todo/`, then each has every task-card field, one behaviour as a vertical slice, at most 5 Given/when/then criteria, `modules` from `module-map.md`, an exact `Files to load` (sections, not whole files where a section will do, with that card's known-issues lists found by the rule), its `depends_on`, a test-writer card before it where the invariants are not obvious, and its reviewer with a model and effort by the review-depth rule (Opus 5.5 `xhigh` for payment, refund and deletion code; app code at Sonnet 5.5 `medium`, `high` for payments, refunds, deletion and page fit). Each plans against the local stand-ins, not a live service.
- [ ] AC6 — Given the owner's 2026-12-23 decision (native readers: Hindi before the core launch), then the plan names the card or the gate step at which a native Hindi reader checks the core slice's books and screens.
- [ ] AC7 — Given the card's commits, then none touches `../ebook-app` and none edits a file outside this card's `modules`, the new cards in `board/todo/` and `plans/INDEX.md` (one row for this plan; the first plan creates it and sets row 9 of `projects/ebook-generator/INDEX.md`). A spec edit the plan needs outside `modules` is listed in the plan's Risks and the handoff log for the coordinator, not made.

### Carried from p5-01

- [ ] AC8 — Given plan `plans/feature-02-order.md` Risk 14 (owner-delegated 2026-12-28: recommended option; Risk 9), then this card words in `feature-12-languages.md` AC1 that the page language follows the first language of the browser's ordered list that the app offers, else English (known-issues-f12 m7 (a)), and in AC9 that a page count typed in a script's own digits is read as that number and shown back in 0-9 (m4 (a)), each with its trace to the answer.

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
| `projects/ebook-generator/specs/features/feature-12-languages.md` | the feature planned, whole |
| `projects/ebook-generator/specs/SPEC.md` | §Scope, §F12, §Non-functional requirements, §Constraints and decisions |
| `projects/ebook-generator/adr/0003-render-engine.md` | `set text(lang:)`, fonts per script, direction by template rule |
| `projects/ebook-generator/adr/0004-text-ai.md` | marks and languages in the writer and judge |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | messages in the user's language |
| `projects/ebook-generator/plans/feature-04-validator.md`, `feature-05-book-types.md`, `feature-01-accounts.md` | the cards this plan adds to and `depends_on` |
| `projects/ebook-generator/design/book-themes/` INDEX | the Hindi samples |

**Known-issues lists.** Today's `find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'` returns the 18 lists
below; the selection is today's reading of §Finding every list step 3 for the modules named in the Goal. Re-run the
find and `factory/scripts/tests/known-issues-rule.sh` first; if a list was added or a section's tag changed, the rule
wins over this table. Every list: read its header and INDEX (step 2).

| List | Load (step 3) |
|---|---|
| `projects/ebook-generator/adr/known-issues-adr.md` | §1, §2, §4, §5, §6 (`validator`, `messaging`, `layout`) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` | §5 (untagged, read at Phase 5 seeding), §6 (`layout`) |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/prototypes/print-files/known-issues-print-files.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/prototypes/renderer-bench/known-issues-renderer-bench.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f01.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f02.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f03.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f04.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f05.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f06.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f07.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f08.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f09.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f10.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f11.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f12.md` | whole (the feature planned) |
| `projects/ebook-generator/specs/known-issues-spec.md` | whole (its header: read at every Phase 5 planning card) |

## Out of scope

- Writing or scaffolding any code in `../ebook-app` (the manager pattern; drift protocol in the skill).
- Planning any other feature, or editing another feature's file. 
- The parts of `feature-12-languages` outside the core-first slice: the other seven languages and Urdu right to left (Urdu's native reader before it ships, owner 2026-12-23). They are listed in the plan as later,
  not cut into cards now.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-plan.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28; `orchestrator.md` §Cost discipline). Author: `planner`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: seeded by the Phase 5 coordinator after the Phase 4 gate (HANDOFF §Next action). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
