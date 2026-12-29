---
id: p5-06-plan-f08-library
title: "Plan feature 08 (library and downloads), screen-PDF download, for the core-first slice"
phase: 5
agent: planner
reviewer: reviewer-plan
status: review
modules: [projects/ebook-generator/specs/features/feature-08-library.md, projects/ebook-generator/plans/feature-08-library.md]
depends_on: [p5-04-plan-f05-book-types]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-29T08:25:24+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p5-06-plan-f08-library — Plan feature 08 (library and downloads), screen-PDF download, for the core-first slice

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

Feature 08's core part is My Library: the list of books, versions with the cross-version rules, the download of the screen PDF, and the remake of a missing file from stored content (`library`, carried by `render`, `notifications`, `blob-store`, `jobs`; module map F8 and §Core-first slice). After this card the board holds the build cards for finding a finished book and downloading it.

The slice is the owner's core first (HANDOFF §Decisions 2026-12-23: order, pay, download the PDF, in English and
Hindi), built on this Mac with every outside service behind its port on a local stand-in (2026-12-28: text AI by
setting, placeholder pictures, Razorpay test mode or a fake, email and SMS to a local log). One feature, one planning
session: this card plans `feature-08-library` only and writes no code.

## Why these dependencies

`depends_on: [p5-04-plan-f05-book-types]`: the screen PDF it downloads and remakes is made by the `render` and `layout` cards `p5-04` plans, and AC18's G8 wording must match the one `p5-04` writes into feature 05. Through `p5-04` it also follows `p5-02`.

## Acceptance criteria

- [ ] AC1 — Given `projects/ebook-generator/specs/features/feature-08-library.md`, when the plan is written, then `projects/ebook-generator/plans/feature-08-library.md` exists from `factory/templates/plan-table.md`, opens with an INDEX, stays at or under 300 lines, and holds a phase table (no prose plan) for the core-first part only: the library list, versions, the screen-PDF download through `blob-store` (ADR 0006 Decision 3), the file remake on `library.remake`, the file-ready notice.
- [ ] AC2 — Given the feature file's acceptance criteria, then each is either covered by a named card of this plan or listed in the plan as later (outside the core-first slice, owner 2026-12-23) with the feature or slice that will carry it; none is silently dropped (DoD §Plan, read under the core-first decision).
- [ ] AC3 — Given the module exclusivity map, then no two concurrently-claimable cards share a module, counting the cards already in `board/todo/` from earlier plans: a card that shares a module with one of them `depends_on` it, by id. A module that does not exist yet is created by the first behaviour card that needs it, never by a layer card.
- [ ] AC4 — Given §Finding every list, then the plan's known-issues accounting names every list the re-run `find` returns, each as `whole`, `§<n>, §<m>` or `skipped: ...` (step 4), and every entry loaded becomes exactly one of: a criterion of a named card, a spec edit made by this card to the feature file, or a drop with a one-line reason.
- [ ] AC5 — Given the cards written to `board/todo/`, then each has every task-card field, one behaviour as a vertical slice, at most 5 Given/when/then criteria, `modules` from `module-map.md`, an exact `Files to load` (sections, not whole files where a section will do, with that card's known-issues lists found by the rule), its `depends_on`, a test-writer card before it where the invariants are not obvious, and its reviewer with a model and effort by the review-depth rule (Opus 5.5 `xhigh` for payment, refund and deletion code; app code at Sonnet 5.5 `medium`, `high` for payments, refunds, deletion and page fit). Each plans against the local stand-ins, not a live service.
- [ ] AC6 — Given the owner's G12 (HANDOFF §Decisions 2026-12-29: the up-to-60-second download window after a deletion is accepted; ADR 0006 Decision 3 stands, `adr/0006-data-and-storage.md:73`, :142), then this card amends f08 AC24 and AC28 to allow that window, which as written they do not (`architecture/known-issues-architecture.md` §5 finding 2).
- [ ] AC7 — Given the owner's G8, then this card amends f08 AC18 so a print interior's text of 24 pt or below is 100% black ink, in the same words `p5-04` gave feature 05.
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
| `projects/ebook-generator/specs/features/feature-08-library.md` | the feature planned, whole |
| `projects/ebook-generator/specs/SPEC.md` | §Scope, §F8, §Non-functional requirements, §Constraints and decisions |
| `projects/ebook-generator/adr/0006-data-and-storage.md` | downloads, signed addresses, Decision 3 and the 60 s window |
| `projects/ebook-generator/adr/0003-render-engine.md` | the screen PDF and its remake |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` | the remake job |
| `projects/ebook-generator/plans/feature-05-book-types.md` | `p5-04`'s cards for `render`, to `depends_on` |
| `projects/ebook-generator/design/app/direction-2/INDEX.md` | a11 My Library, a12 book page, a13 link or access refused, to cite in build cards |

**Known-issues lists.** Today's `find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'` returns the 18 lists
below; the selection is today's reading of §Finding every list step 3 for the modules named in the Goal. Re-run the
find and `factory/scripts/tests/known-issues-rule.sh` first; if a list was added or a section's tag changed, the rule
wins over this table. Every list: read its header and INDEX (step 2).

| List | Load (step 3) |
|---|---|
| `projects/ebook-generator/adr/known-issues-adr.md` | §3, §5, §6 (`render`, `jobs`) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` | §5 (untagged, read at Phase 5 seeding; G8, G12) |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/prototypes/print-files/known-issues-print-files.md` | whole (its header: read when the renderer is planned; G8) |
| `projects/ebook-generator/prototypes/renderer-bench/known-issues-renderer-bench.md` | whole (`render`) |
| `projects/ebook-generator/specs/features/known-issues-f01.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f02.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f03.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f04.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f05.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f06.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f07.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f08.md` | whole (the feature planned) |
| `projects/ebook-generator/specs/features/known-issues-f09.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f10.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f11.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f12.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/known-issues-spec.md` | whole (its header: read at every Phase 5 planning card) |

## Out of scope

- Writing or scaffolding any code in `../ebook-app` (the manager pattern; drift protocol in the skill).
- Planning any other feature, or editing another feature's file. 
- The parts of `feature-08-library` outside the core-first slice: deleting a book, the print-ready interior, the wrap cover and EPUB, the credit balance on the library screen (module map §Core-first slice, `library` row). They are listed in the plan as later,
  not cut into cards now.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29, 6 items fixed (card 08 found to use
  `book-model.sameShape`, which no card made: 08 now adds it, holds `m/book-model` after `p6-f05-05`, and the plan loads
  and accounts known-issues-adr §4; card 01's "no `ledger` row" removed, `ledger` is not in the core; card 03 moved after
  `p6-f04-12` so every free check its raced page runs exists before its suite is written; f01 §5 finding 4 accounted
  apart from the dropped rows; the skipped untagged sections now say which header tags them; the open-card count
  corrected to 121).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `plans/feature-08-library.md:1-226` (INDEX :3; phase table :21-41, no prose plan; core only: list 06, versions and rules 05, 06, 08, the screen PDF through `blob-store` 04, the remake on `library.remake` 07, the file-ready notice 07) | yes |
| AC2 | `plans/feature-08-library.md:85-107` (AC1-AC28 each a named card, or later with its carrier: AC5 previews, AC16-AC20 the later slice, AC24-AC27 the later slice, AC28 feature 01's deletion slice) | yes |
| AC3 | `plans/feature-08-library.md:64-83`; `python3 -I check.py board` (scratchpad `p5-06-f08/`) over 121 open cards in `todo/`, `in-progress/`, `review/`, `blocked/`, parent and child paths shared: 0 pairs involving a `p6-f08-` card, no cycle, no missing dependency; every suite or card a card's AC1 walks is in its transitive `depends_on` (same script); the 8 factory and planning pairs are Risk 17 | yes |
| AC4 | `plans/feature-08-library.md:109-191` (18 lists named: whole, sections, or skipped with the reason; step 3 literal, headers tagging untagged sections; every entry loaded: criterion, spec edit or dropped); `find` re-run and `known-issues-rule.sh` exit 0 at start and before release | yes |
| AC5 | `board/todo/p6-f08-01…11` (every task-card field; ≤5 Given/when/then criteria; modules from the map; Files to load by section, with each card's lists by the rule for its modules; depends_on; test-writers 01, 02, 03 before 04, 07, 08; reviewer Opus 5.5 `high`, `xhigh` for 08 (seal path), authors Sonnet 5.5 `medium`, `high` for 03, 04, 07, 08; local stand-ins only) | yes |
| AC6 | `specs/features/feature-08-library.md:65-69` (AC11's window), :127-132 (AC24), :140-142 (AC28), Traceability rows; `known-issues-architecture.md` §5 finding 2 accounted at plan :141 | yes |
| AC7 | `specs/features/feature-08-library.md:94-97` (AC18: "every text style of 24 pt or below in 100% black ink, on screen and in print (owner G8, 2026-12-29: option (a); feature-05 D12)", `p5-04`'s words at `feature-05-book-types.md:76-77`) | yes |
| AC8 | `git show --stat` of this card's commit: `feature-08-library.md` (268 lines), the plan (226), `plans/INDEX.md` row 8, the 11 new cards, this card; nothing in `../ebook-app`; edits outside listed in plan Risk 16 and the handoff log | yes |

`factory/scripts/tests/any-tool.sh` exit 0; `factory/scripts/tests/known-issues-rule.sh` exit 0.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28; `orchestrator.md` §Cost discipline). Author: `planner`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: seeded by the Phase 5 coordinator after the Phase 4 gate (HANDOFF §Next action). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed; planned `plans/feature-08-library.md` (11 cards `p6-f08-01` to `-11`, 8 phases); spec edits to feature 08 (AC4, AC6, AC9, AC11, AC18, AC24, AC28, A7, D6, D7, the p2-15 note); `plans/INDEX.md` row 8. Owner-delegated 2026-12-28 (recommended option): plan Risks 1-5, 7, 8, 10 and feature 08 D6, D7. **For the coordinator** (plan Risk 16): module-map rows `library` (`download(requester, versionId, format)`, `open(token)`, `unavailableFiles()`, `disclaimerOf`'s shape, `addVersion`'s refusals, Owns `library_links`), `images` (`read`), `notifications` (`inAppOnly`), `orders` (`listFor`); account-deletion.md rows for `library_links` and the remake columns; SPEC N2 and N4 for remade files; `p6-f03-16` AC4 wording (Risk 6), before it is claimed; f11 plan Risk 11 and `p6-f11-07`'s pointer now to `p6-f08-09` and `-10`; SIGN-OFF's delegated list; `specs/INDEX.md` row 08 (268 lines). Next: `reviewer-plan`.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 1). 
