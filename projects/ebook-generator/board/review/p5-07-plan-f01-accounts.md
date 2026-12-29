---
id: p5-07-plan-f01-accounts
title: "Plan feature 01 (accounts), email link and Google sign-in, for the core-first slice"
phase: 5
agent: planner
reviewer: reviewer-plan
status: review
modules: [projects/ebook-generator/specs/features/feature-01-accounts.md, projects/ebook-generator/plans/feature-01-accounts.md]
depends_on: [p5-01-plan-f02-order, p5-02-plan-f03-generation]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T06:42:52+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p5-07-plan-f01-accounts — Plan feature 01 (accounts), email link and Google sign-in, for the core-first slice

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

Feature 01's core part is signing up and in by email link and by Google, the app language, and the admin role (`accounts`, carried by `messaging` for the link; ADR 0007, ADR 0008; module map F1 and §Core-first slice). After this card the board holds the build cards for a buyer to have an account before ordering. The card also carries the deletion amendments of G9-G11 into the feature file, though deletion is built later.

The slice is the owner's core first (HANDOFF §Decisions 2026-12-23: order, pay, download the PDF, in English and
Hindi), built on this Mac with every outside service behind its port on a local stand-in (2026-12-28: text AI by
setting, placeholder pictures, Razorpay test mode or a fake, email and SMS to a local log). One feature, one planning
session: this card plans `feature-01-accounts` only and writes no code.

## Why these dependencies

`depends_on: [p5-01-plan-f02-order, p5-02-plan-f03-generation]`: f02's plan decides what an order needs of `accounts` (the signed-in buyer, F2 carrier) and f02's and f03's plans decide the notices sent through `notifications` and `messaging` (delay, ready, refunded). Either may cut an `accounts` or `messaging` card; this plan must see them to keep those modules' cards exclusive.

## Acceptance criteria

- [ ] AC1 — Given `projects/ebook-generator/specs/features/feature-01-accounts.md`, when the plan is written, then `projects/ebook-generator/plans/feature-01-accounts.md` exists from `factory/templates/plan-table.md`, opens with an INDEX, stays at or under 300 lines, and holds a phase table (no prose plan) for the core-first part only: sign-up and sign-in by email link and by Google (ADR 0007), the link sent through `messaging` to the local log (ADR 0008), sessions, the app language, the admin role.
- [ ] AC2 — Given the feature file's acceptance criteria, then each is either covered by a named card of this plan or listed in the plan as later (outside the core-first slice, owner 2026-12-23) with the feature or slice that will carry it; none is silently dropped (DoD §Plan, read under the core-first decision).
- [ ] AC3 — Given the module exclusivity map, then no two concurrently-claimable cards share a module, counting the cards already in `board/todo/` from earlier plans: a card that shares a module with one of them `depends_on` it, by id. A module that does not exist yet is created by the first behaviour card that needs it, never by a layer card.
- [ ] AC4 — Given §Finding every list, then the plan's known-issues accounting names every list the re-run `find` returns, each as `whole`, `§<n>, §<m>` or `skipped: ...` (step 4), and every entry loaded becomes exactly one of: a criterion of a named card, a spec edit made by this card to the feature file, or a drop with a one-line reason.
- [ ] AC5 — Given the cards written to `board/todo/`, then each has every task-card field, one behaviour as a vertical slice, at most 5 Given/when/then criteria, `modules` from `module-map.md`, an exact `Files to load` (sections, not whole files where a section will do, with that card's known-issues lists found by the rule), its `depends_on`, a test-writer card before it where the invariants are not obvious, and its reviewer with a model and effort by the review-depth rule (Opus 5.5 `xhigh` for payment, refund and deletion code; app code at Sonnet 5.5 `medium`, `high` for payments, refunds, deletion and page fit). Each plans against the local stand-ins, not a live service.
- [ ] AC6 — Given the owner's G9, G10 and G11 (HANDOFF §Decisions 2026-12-29; `architecture/account-deletion.md:261-280`), then this card checks feature 01's deletion criteria (AC19-AC28, AC22a) against each: G9 a pack payment pending at confirmation and confirmed later is refunded in full; G10 a late capture is accepted if its purchase is unpaid and the account open, else refunded, and a plan's first or paused payment captured late is refunded at once; G11 a paid image swap running at confirmation counts as running and the deletion waits. Where the feature file is silent or disagrees (the deletion screen and final message wording included) it is amended; where it agrees, the plan cites the line. Deletion stays out of this plan's cards.
- [ ] AC7 — Given the card's commits, then none touches `../ebook-app` and none edits a file outside this card's `modules`, the new cards in `board/todo/` and `plans/INDEX.md` (one row for this plan; the first plan creates it and sets row 9 of `projects/ebook-generator/INDEX.md`). A spec edit the plan needs outside `modules` is listed in the plan's Risks and the handoff log for the coordinator, not made.

### Carried from p5-01

- [ ] AC8 — Given plan `plans/feature-02-order.md` Risk 14 (owner-delegated 2026-12-28: recommended option; Risk 9), then this card words in `feature-01-accounts.md` AC3 that a new account's language is the language the sign-up page was shown in (known-issues-f01 m7 (a)): not always English, and no extra question at first sign-in; with its trace to the answer.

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
| `projects/ebook-generator/specs/features/feature-01-accounts.md` | the feature planned, whole |
| `projects/ebook-generator/specs/SPEC.md` | §Scope, §Users and roles, §F1, §Non-functional requirements, §Constraints and decisions |
| `projects/ebook-generator/adr/0007-sign-in.md` | email link, Google, sessions, limits |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | the link by email, a local log now |
| `projects/ebook-generator/adr/0006-data-and-storage.md` | what an account stores; deletion and retention (for G9-G11) |
| `projects/ebook-generator/architecture/account-deletion.md` | :255-280, the OQ-D1 to OQ-D3 answers (G9-G11) |
| `projects/ebook-generator/architecture/deletion-payments.md` | the rows G9 and G10 touch (`:34` and its neighbours) |
| `projects/ebook-generator/design/app/direction-2/INDEX.md` | a02 sign-up, a03 sign-in, a04 links, a05 settings, a06 delete account |

**Known-issues lists.** Today's `find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'` returns the 18 lists
below; the selection is today's reading of §Finding every list step 3 for the modules named in the Goal. Re-run the
find and `factory/scripts/tests/known-issues-rule.sh` first; if a list was added or a section's tag changed, the rule
wins over this table. Every list: read its header and INDEX (step 2).

| List | Load (step 3) |
|---|---|
| `projects/ebook-generator/adr/known-issues-adr.md` | §3 (`account-closure`, for the G9-G11 amendment only), §5 (`messaging`) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` | §5 (untagged, read at Phase 5 seeding) |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/prototypes/print-files/known-issues-print-files.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/prototypes/renderer-bench/known-issues-renderer-bench.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f01.md` | whole (the feature planned) |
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
| `projects/ebook-generator/specs/features/known-issues-f12.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/known-issues-spec.md` | whole (its header: read at every Phase 5 planning card) |

## Out of scope

- Writing or scaffolding any code in `../ebook-app` (the manager pattern; drift protocol in the skill).
- Planning any other feature, or editing another feature's file. 
- The parts of `feature-01-accounts` outside the core-first slice: password and phone with a one-time code, text messages, and account deletion (`account-closure`, `ledger`: module map §Core-first slice). They are listed in the plan as later,
  not cut into cards now.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29, 3 items fixed: `known-issues-f03.md`
  §5 was skipped though tagged `orders` (card 06), now loaded and accounted (finding 5 became 01 AC5); f02 was
  loaded only at §4 though its header names "order", now whole (9 more entries accounted); card 06 lacked f03 §5 in its
  Files to load.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `plans/feature-01-accounts.md:1-3` (INDEX), `:24-43` phase table, 192 lines (`wc -l`); slice in its header `:15-19` | Yes |
| AC2 | `plans/feature-01-accounts.md:85-100` §Feature criteria covered: AC1-AC31, AC22a, AC22b each a card or later with its carrier | Yes |
| AC3 | `plans/feature-01-accounts.md:63-83`; exclusivity script (below): 69 open cards, no unordered pair with a `p6-` card, no cycle, no missing dependency; 02 → f03-03, 04 → f03-15, the chain tails | Yes |
| AC4 | `plans/feature-01-accounts.md:110-163`: 18 lists named; 91 entries, each a criterion, a spec edit or dropped; `known-issues-rule.sh` passes | Yes |
| AC5 | `board/todo/p6-f01-01` … `-07`: every field; 5, 5, 3, 5, 5, 5, 5 criteria; Files to load by section with each card's lists; test-writer 01 before 02, 04, 05; reviewer Opus 5.5 `high`, authors Sonnet 5.5 `medium` (no payment, refund or deletion code) | Yes |
| AC6 | `plans/feature-01-accounts.md:102-108`; `specs/features/feature-01-accounts.md` AC19 `:105-112`, AC22a `:124-128`, AC22b `:129-133`, AC24 `:136-141`, AC25 `:142-145`, AC28 `:152-156`, rows G9-G11 `:230-232`; AC21 and AC26 cited as agreeing; no deletion card cut | Yes |
| AC7 | `git show --stat` of this card's commits: only the feature file, the plan, `plans/INDEX.md` (row 3), the seven new cards and this card; edits outside listed in plan Risk 12 and the handoff log | Yes |
| AC8 | `specs/features/feature-01-accounts.md:46-49` (AC3), row D4 `:229`, Traceability AC3 | Yes |

Exclusivity method (for the reviewer to re-run): read every card in `board/{todo,in-progress,review,blocked}/`, take
`modules` and `depends_on` from the frontmatter, close `depends_on` transitively, and report every pair of cards that
share a module (equal paths, or one a parent directory of the other) with neither reaching the other. Result on
2026-12-29: 14 pairs, all among factory cards or `p0f-55-lean-review.m1-gathered` against the planning cards (this one
included, plan Risk 10); none with a `p6-` card. `factory/scripts/tests/any-tool.sh` and `known-issues-rule.sh` pass.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28; `orchestrator.md` §Cost discipline). Author: `planner`, Opus 5.5 at `high`. The deletion amendments are paper: `high`; deletion **code** is reviewed at `xhigh` when it is planned.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: seeded by the Phase 5 coordinator after the Phase 4 gate (HANDOFF §Next action). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: plan written (`plans/feature-01-accounts.md`), seven cards `p6-f01-01` to
  `-07` in `todo/`, feature 01 amended (AC3/D4, AC8, AC19, AC22a, AC22b, AC24, AC25, AC28, rows G9-G11). Worked in the
  new checkout `knowledge-repo-p4-07` (cloned per README §Running two sessions at once; it did not exist). **For the
  coordinator** (plan Risks 9-13, 15): SPEC F1 failure modes for G9, G10, G11; SPEC glossary terms (f01 m9);
  `specs/INDEX.md` row 01 line count 253 → 270; SIGN-OFF's delegated list gets f01 D4; G10's open-account half into
  feature 09 (`p5-05`); prices on public pages and My Library's empty state have no card (`p5-05`, `p5-06`);
  `p0f-55-lean-review.m1-gathered` overlaps this card; re-run exclusivity after `p5-05` and the `p5-02` fix cards land.
  Next: `reviewer-plan`, Opus 5.5 `high`.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). plan feature-01-accounts (core: email link, Google, sessions, language, admin): 7 cards p6-f01-01..07; feature 01 amended for D4, G9-G11; pre-flight and exclusivity done
