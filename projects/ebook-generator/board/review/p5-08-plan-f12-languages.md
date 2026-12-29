---
id: p5-08-plan-f12-languages
title: "Plan feature 12 (languages), English and Hindi, for the core-first slice"
phase: 5
agent: planner
reviewer: reviewer-plan
status: review
modules: [projects/ebook-generator/specs/features/feature-12-languages.md, projects/ebook-generator/plans/feature-12-languages.md]
depends_on: [p5-03-plan-f04-validator, p5-04-plan-f05-book-types, p5-07-plan-f01-accounts]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T08:55:36+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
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

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29, 7 items fixed (the re-run `find` after
  pulling showed known-issues-f08 §4, added by `p5-06`'s review while this plan was written and tagged `languages`,
  `orders`, `app`, `tests`: now loaded by cards 01, 04-09 and accounted, finding 14 made card 09 AC5 leave out
  `p6-f03-16` AC2's paid DeepSeek run; reading every skipped section's `Modules:` line found known-issues-f03 §5 (`orders`,
  `catalog`) and adr §4 (`catalog`) missing for card 05: both loaded and accounted; the plan's card-criterion numbers for
  04 and 09 corrected to the cards as written; Risk 17's coordinator edits given deadlines (f08 §4 finding 5's lesson);
  Risk 12 closed, `p6-f08-10` unrenamed; the open-card count corrected to 126).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `plans/feature-12-languages.md:1-201` (INDEX :3; phase table :24-42, no prose plan; core only, English and Hindi: scripts per book 01, 02; showable characters and fonts 04 with `p6-f04-11`; digits 03, 08 with `p6-f02-08`; every message 08; Devanagari shaping on a real render 04; readability limits `p6-f04-09` (row AC19); the app language 05, 06, 07; the Hindi native speaker Risk 14 :195) | yes |
| AC2 | `plans/feature-12-languages.md:80-110` (AC1-AC29 each a named card, an earlier plan's card, or later with its carrier: AC8, AC17 the Urdu launch; AC23, AC24 feature 07's plan; AC25 feature 11's wording card; AC28 Phase 7's owner spend) | yes |
| AC3 | `plans/feature-12-languages.md:62-78`; `python3 excl.py board` (scratchpad `p508/`) over 126 open cards in `todo/`, `in-progress/`, `review/`, parent and child paths shared: 0 unordered pairs with a `p6-` card, no missing dependency, 6 among factory and planning cards (Risk 18); `python3 walk.py board p6-f12-` (ranges, continuation lists, `f10`+ ids; parser self-tested): every card a criterion names is in that card's `depends_on` closure, 0 violations. Modules created: `tests/f12-language` 01, `tests/f12-fonts` 04, `tests/f12-catalogue` 08, `tests/f12-e2e` 09; every other module and route exists upstream (Risk 17 names the map rows) | yes |
| AC4 | `plans/feature-12-languages.md:112-168` (18 lists named: whole, sections, or skipped with the reason; every skipped section's `Modules:` line read; every entry loaded: criterion, spec edit or dropped); `find` re-run and `known-issues-rule.sh` exit 0 at start and before release | yes |
| AC5 | `board/todo/p6-f12-01…09` (every task-card field; ≤5 Given/when/then criteria; modules from the map; Files to load by section, with each card's lists by the rule for its modules; depends_on; test-writer 01 before 02; reviewer Opus 5.5 `high`, authors Sonnet 5.5 `medium`, no payment, refund or deletion code; every card runs on the fakes and local stand-ins, 04 and 09 with the pinned real Typst) | yes |
| AC6 | `plans/feature-12-languages.md:195` (Risk 14: the Phase 7 core-launch checklist step, reading 08's `strings:export` sheet, 09's emails, the core screens and the Hindi sample books) | yes |
| AC7 | `git show --stat` of this card's commit: `feature-12-languages.md` (spec, 281 lines), the plan (201), `plans/INDEX.md` row 9, the 9 new cards, this card; nothing in `../ebook-app`; edits outside listed in plan Risk 17 (:198) and the handoff log | yes |
| AC8 | `specs/features/feature-12-languages.md:38` (AC1, the browser's ordered list), :64 (AC9, typed and AI digits), traces :253, :260 | yes |

`factory/scripts/tests/any-tool.sh` exit 0; `factory/scripts/tests/known-issues-rule.sh` exit 0.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28; `orchestrator.md` §Cost discipline). Author: `planner`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: seeded by the Phase 5 coordinator after the Phase 4 gate (HANDOFF §Next action). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: planned. Plan `plans/feature-12-languages.md`, 9 cards `p6-f12-01`…`-09`
  in `todo/`, spec edits to `feature-12-languages.md` (AC1, AC9, AC18, AC20-AC24, AC27, out of scope, traces). Owner-delegated
  2026-12-29 (recommended option, options weighed): plan Risks 1-10, 13. **Coordinator** (plan Risk 17, with deadlines):
  module-map rows `languages`, `accounts`, `validator`, `writer`, `layout`, `ui-kit`; the f04 plan :59, :166 and Risk 4;
  `p6-f04-11` AC1 and AC5; `p6-f04-13` AC4 (Risk 16, U+1F600); `specs/INDEX.md` row 12 (257 → 281 lines); SIGN-OFF's
  delegated list (Risks 1-10); HANDOFF items: production fonts (Risk 13), the Hindi native speaker's Phase 7 step
  (Risk 14), the AC28 cost measurement (Risk 15). Released to review.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). 
