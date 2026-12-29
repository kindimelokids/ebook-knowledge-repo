---
id: p5-02-plan-f03-generation
title: "Plan feature 03 (generate the book, with progress) for the core-first slice"
phase: 5
agent: planner
reviewer: reviewer-plan
status: done
modules: [projects/ebook-generator/specs/features/feature-03-generation.md, projects/ebook-generator/plans/feature-03-generation.md]
depends_on: [p5-01-plan-f02-order]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-f266b915
claimed_at: 2026-12-29T05:45:13+0530
branch: 
created: 2026-12-29
review_round: 2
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

- [x] AC1 — Given `projects/ebook-generator/specs/features/feature-03-generation.md`, when the plan is written, then `projects/ebook-generator/plans/feature-03-generation.md` exists from `factory/templates/plan-table.md`, opens with an INDEX, stays at or under 300 lines, and holds a phase table (no prose plan) for the core-first part only: order jobs with attempts and the stop at the end, writing by `writer` through `ai-text` (DeepSeek by setting, ADR 0004), placeholder pictures through `images` (ADR 0005), the call to `validator`, render of the screen PDF, progress and the ready, delayed and refunded notices by email, and the failed book's refund.
- [ ] AC2 — Given the feature file's acceptance criteria, then each is either covered by a named card of this plan or listed in the plan as later (outside the core-first slice, owner 2026-12-23) with the feature or slice that will carry it; none is silently dropped (DoD §Plan, read under the core-first decision). — broken by round 2 findings 1 and 2 (feature-03 AC1 and AC6 for a Course outline of more than 4 or 9 chapters; AC15 and AC17 at the mark): carried by `p5-02-plan-f03-generation.f1-image-count-per-chapter` and `p5-02-plan-f03-generation.f2-fence-decides-outcome`
- [x] AC3 — Given the module exclusivity map, then no two concurrently-claimable cards share a module, counting the cards already in `board/todo/` from earlier plans: a card that shares a module with one of them `depends_on` it, by id. A module that does not exist yet is created by the first behaviour card that needs it, never by a layer card.
- [x] AC4 — Given §Finding every list, then the plan's known-issues accounting names every list the re-run `find` returns, each as `whole`, `§<n>, §<m>` or `skipped: ...` (step 4), and every entry loaded becomes exactly one of: a criterion of a named card, a spec edit made by this card to the feature file, or a drop with a one-line reason.
- [ ] AC5 — Given the cards written to `board/todo/`, then each has every task-card field, one behaviour as a vertical slice, at most 5 Given/when/then criteria, `modules` from `module-map.md`, an exact `Files to load` (sections, not whole files where a section will do, with that card's known-issues lists found by the rule), its `depends_on`, a test-writer card before it where the invariants are not obvious, and its reviewer with a model and effort by the review-depth rule (Opus 5.5 `xhigh` for payment, refund and deletion code; app code at Sonnet 5.5 `medium`, `high` for payments, refunds, deletion and page fit). Each plans against the local stand-ins, not a live service. — broken by round 2 findings 1 and 2 (cards 10, 13, 16 and f02-06 fix a flat picture count; cards 02, 08, 11, 12, 15 and f02-15 have no single decider at the mark): carried by `p5-02-plan-f03-generation.f1-image-count-per-chapter` and `p5-02-plan-f03-generation.f2-fence-decides-outcome`
- [x] AC6 — Given the plan's first card that touches `jobs` (unless `p5-01`'s plan already carries it), then it carries `adr/known-issues-adr.md` §ADR 0002 fix card .f1-retention-sweep finding 1 (a plain `deleteJob` of a `retry` row reads as a loss and runs `giveUp` for a book that was made) as a criterion.
- [x] AC7 — Given ADR 0004's release bar, then no card opens a paying tier on a model: the plan's cards run every text purpose on the local setting and the bar stays a named gate before a paying tier (ADR 0004; G3's B1-B4 rerun is the owner's, not a card here).
- [x] AC8 — Given the card's commits, then none touches `../ebook-app` and none edits a file outside this card's `modules`, the new cards in `board/todo/` and `plans/INDEX.md` (one row for this plan; the first plan creates it and sets row 9 of `projects/ebook-generator/INDEX.md`). A spec edit the plan needs outside `modules` is listed in the plan's Risks and the handoff log for the coordinator, not made.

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
| AC1 | `plans/feature-03-generation.md:1-226` (INDEX :3, phase table :21-46, no prose plan; core slice only) | yes |
| AC2 | `plans/feature-03-generation.md:102-125` (AC1-AC19 and AC6a: a card, or later with its carrier) | yes |
| AC3 | `plans/feature-03-generation.md:71-100`; `python3 excl.py board` (61 open cards after the rebase onto `2ca3945`: 6 app collisions, all f02-14/-15 vs 04, 09, 12, gone with Risk 1's swap; 5 among p0f factory cards, Risk 15); modules created by their first behaviour card (Risk 6) | yes, given the swap |
| AC4 | `plans/feature-03-generation.md:127-191` (18 lists named; every entry loaded accounted, f02 m9 added by `2ca3945` included); `known-issues-rule.sh` exit 0 | yes |
| AC5 | the 16 cards `board/todo/p6-f03-01…16` (every field, <=5 criteria, map modules, exact Files to load with their lists, depends_on, test-writer 08 before 11, 12, reviewer and effort; local stand-ins) | yes |
| AC6 | `plans/feature-03-generation.md:125` (carried by `p6-f02-07` AC3, `p5-01`'s plan) | yes |
| AC7 | Risk 11 (`:218`); `p6-f03-01` AC5, `p6-f03-07` AC2 (local setting; no paying tier) | yes |
| AC8 | `git show --stat` of this card's commit: only `feature-03-generation.md` (spec), the plan, `plans/INDEX.md` row 2 and the 16 new cards; outside edits listed in Risk 12 | yes |

**Round 1 fix (2026-12-29), Highs 1-2 only.** Checked again against `reviewer-plan.md`'s checklist; the exclusivity
script re-run over all 61 open cards: 0 collisions among app cards, no cycles; 13 among factory and planning cards
(parent and child paths counted, finding 8, filed, not fixed). `any-tool.sh` exit 0; `known-issues-rule.sh` exit 0.

| High | Change | Evidence |
|---|---|---|
| 1 | `catalog` holds each tier's image count as admin-set data, never in code: Basic 5 (G6/D7), Premium 10 (owner-delegated 2026-12-28: recommended option, options 5, 10, one per chapter and 20 weighed on cost-model I14 and C); folded into f02-06 AC2 and AC4 (still 5 ACs), its Goal and Files to load, under the coordinator's authority; f02 plan row 06 matches; `jobSpec.imageCount` cites `catalog.tier` and f02-06 AC2; f02-14 AC2 builds `jobSpec` with it (f02-14 reaches f02-06 through 12, 11, 07); cards 10 AC1, 13 AC1 and 16 AC2 cite it | `board/todo/p6-f02-06-catalog-quote.md:45, :53`; `plans/feature-02-order.md:31`; `plans/feature-03-generation.md:55, :226` (Risk 18); `p6-f02-14` AC2; `p6-f03-10` AC1; `p6-f03-13` AC1; `p6-f03-16` AC2 |
| 2 | D6 is now (c): the save is fenced at commit, so one not committed by the 24-hour mark is rolled back and the order refunded. It is weighed against the old (a) and (b), and the conflict is recorded: the owner-kept Q9, plus N4, AC15 and AC6a, outrank the delegated (a), which is withdrawn. AC17's sentence, `generation.stop`, `JobEnded` and `addVersion`'s `notAfter` are changed in the interface, along with Risk 3. Cards 02 AC3 (the fence), 08 AC2/AC3 (with a "save under way at 24 hours: ends `deadline`, no version" fixture), 11 AC3, 12 AC3 and 16 AC1 now agree with AC15 and with f02-13's "not made at 24 hours: refunded" | `specs/features/feature-03-generation.md:115-116, :199`; `plans/feature-03-generation.md:56, :60, :62, :121, :211`; `p6-f03-02` AC3; `p6-f03-08` AC2, AC3; `p6-f03-11` AC3; `p6-f03-12` AC3; `p6-f03-16` AC1 |
| Medium 3 (handed over) | f02-13 now loads §Generation interface. f02-14: its §Why describes the 359e38e swap, AC3 folds in D3 ("a `JobLate` after the order ended sends nothing"), and it loads §Generation interface and D3. f02-15: AC2 names the `JobEnded.reason` values, AC3 links to the order's page (D5), and it loads §Generation interface and D5. Each still has 5 ACs. Plan Risks 2 and 12 are marked done | `board/todo/p6-f02-13…`, `-14…`, `-15…` (handoff log lines); `plans/feature-03-generation.md:210, :220` |
| Mediums 4-7, Lows 8-9 | Appended word for word to `known-issues-f03.md`, tagged `render`, `blob-store`, `app`, `images`, `validator`, `generation`, `book-model` and `library`, with an INDEX line repeating them. Not fixed. Accounted in the plan | `specs/features/known-issues-f03.md:12, :162`; `plans/feature-03-generation.md:192` |

Outside this card's modules, made on the coordinator's word: `p6-f02-06`, `-13`, `-14`, `-15`, `plans/feature-02-order.md`
row 06, `known-issues-f03.md`, and its line count in `specs/INDEX.md` (159 → 178).

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28; `orchestrator.md` §Cost discipline). Author: `planner`, Opus 5.5 at `high`.
- Round 1: FAIL, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 at `high`)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/plans/feature-03-generation.md:55; board/todo/p6-f03-10-attempt-makes-book.md:39; board/todo/p6-f02-06-catalog-quote.md (AC2-AC5) | The `jobSpec.imageCount` field ("the tier's, read by `orders` from `catalog`") has no source. No open card gives `catalog` an image count per tier: f02-06 holds only page limits and prices. Premium's count was never decided either: cost-model says "n per tier not set", and G6/D7 fix only Basic = 5. | f02-14 builds `jobSpec`, finds no image count in `catalog.tier`, and has two bad options. It can edit `catalog`, a module it does not declare and no plan schedules. Or it can hard-code a number in `orders`, which breaks map §Boundary test ("Basic's image count … `catalog`") and f02-06 AC2's test that no limit is in code. Either way, card 10 AC1 ("makes `imageCount` pictures") and card 13's "k of m" have no real m, and card 16's e2e runs with an invented count. |
| 2 | High | specs/features/feature-03-generation.md:111-116 (AC17, D6), :199 (D6), against :103 (AC15), :64 (AC6a), :187 (Q9), and specs/SPEC.md:234 (N4) | D6, added by this card, lets an order whose save began before the 24-hour mark end delivered after it. Four existing requirements say otherwise. AC15 issues the refund "at that moment" when 24 h pass with no book delivered. AC6a covers delivery only "before 24 hours". N4 says 100% of orders end within 24 hours. The owner kept Q9: the attempt is "stopped at that moment". D6's table weighs only (a) and (b). It records none of these conflicts, and it does not weigh a save fenced at commit, which would keep N4. | Take an order whose save begins at 23:59:59. f02-13's fixture "not made at 24 hours: refunded", written to AC15, expects a refund. p6-f03-08 AC2/AC3, written to D6, expects delivery. Card 16 AC1 (feature AC18: "none is still running" at 24 h) fails for that order. Whoever reviews 12 or f02-15 against the other rule fails code that follows this one. |
| 3 | Medium | board/todo/p6-f02-13-deadline-tests.md (Files to load), p6-f02-14 (ACs, §Why these dependencies), p6-f02-15 (AC3); plan :116, :209, :219 | The coordinator's commit 359e38e made only Risk 1's swap. Risk 2's and Risk 12's f02 edits are still undone. f02-13 does not load §Generation interface. f02-14 has no "a `JobLate` after the order ended does nothing" (D3). f02-15's notice does not link to the order page (D5). f02-14 already has 5 criteria, so the D3 rule has to fold into AC3. f02-14 §Why still describes the p5-02 interim gate. | Until these edits land, AC12's D3 notice order and AC16's D5 email link are not in any card's criteria. f02-13 can then be written against the map's event rows, which have no payloads, and "passes unchanged" in f02-14/-15 then conflicts with 12 AC4's "exactly the fields". Kept at Medium because the plan records these edits for the coordinator. |
| 4 | Medium | board/todo/p6-f03-05-render-screen-pdf.md:43 (AC5 "Given start-up"); p6-f03-12 AC5; p6-f03-02 AC5 | Only `images`' adapter gets wired: card 12 does it, and card 3 AC4 points there. No card wires `render`'s Typst adapter or `blob-store`'s local-folder adapter into the worker (map row `app`: "adapters chosen by configuration"). Card 05's start-up check has no declared entry point. Card 05 declares only `m/render` and has no ordering against 09 (`src/app`) or 03 (`package.json`). | Card 05's implementer hooks the start-up check or a PDF page-count library into `src/app` or `package.json`, outside its modules, while 09 or 03 holds them. Or card 16 finds a worker with neither `blob-store` nor `render` configured, and the fix lands in no card. |
| 5 | Medium | board/todo/p6-f03-03-placeholder-pictures.md:61 (Files to load) | `known-issues-f02.md` §Medium is tagged `images` (f02:9, :64), but card 03's Files to load leaves it out. The card's own note ("the three above") is wrong by the rule, which breaks planning-card AC5. | Card 03's implementer never loads the m9 text that AC1 cites, nor the rest of that section, which the rule assigns to `images`. |
| 6 | Medium | plans/feature-03-generation.md:68; board/todo/p6-f03-11-save-only-a-passing-book.md:40; p6-f03-07 AC3 | `validator.judge(content, parts?, costRef)` has no way to receive the pictures' stand-in marks. `validator` may not call `images` (map §Allowed calls), and book schema 1.1 has no `standIn` field. Card 11 still passes "each picture's `standIn` mark", and 07 AC3 depends on it. | 07 builds a judge that cannot tell a stand-in picture, or adds a parameter that 11 and the plan's "exact" interface do not name. The contract the cards build to drifts. |
| 7 | Medium | board/todo/p6-f03-02-first-version-in-library.md:35; plan :55, :61 | Card 02, `jobSpec.profile` and `createBook(userId, profile)` all depend on a `book-model` `Profile` type. Card 01's criteria do not create it, the map's `book-model` row does not list it, and Risk 12's map edits do not add it. | 02 has to add `Profile` to `book-model` (not its module; 01 is done by then) or define it inside `library`. f02-14 then builds `jobSpec.profile` against no shared type. |
| 8 | Low | plans/feature-03-generation.md:222 (Risk 15) | Risk 15 counts 5 factory collisions and says none is this plan's. Counting parent and child paths, `p0f-55-lean-review.m1-gathered` (module `projects/ebook-generator/specs`) also overlaps p5-02 itself, which still holds the feature file in review, and p5-03 to p5-09: 13 pairs in all. | p0f-55.m1 can be claimed while round-1 fixes to this card edit `feature-03-generation.md`. |
| 9 | Low | plans/feature-03-generation.md:51 | "Times are absolute" does not say which type (ISO string, Date or epoch ms). 08 AC2 and 12 AC4 assert "exactly the fields". | f02-13's fake events and 12's published events can differ in the type of `at`/`lateAt` and fail a strict equality. |

Notes: Exclusivity script over all 61 open cards (parent/child count as shared): with the 359e38e swap, 0 collisions among app cards, no cycles. Every Files to load path exists. Known-issues steps 1-2: 18 lists, known-issues-rule.sh exits 0; skipped lists' tags read; every loaded entry accounted for. ADR 0002 finding 1 carried by f02-07 AC3, 12 AC4, 08 AC4. xhigh on 08, 12, 15. D1-D5 weigh options. Payload fields enough for f02-13 apart from findings 3 and 9. Not verified: whether claim.sh treats parent and child paths as the same module.
````

- Round 2: FAIL, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 at `high`)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | board/todo/p6-f02-06-catalog-quote.md:45 (AC2); plans/feature-03-generation.md:55, :226 (Risk 18); board/todo/p6-f03-10-attempt-makes-book.md:39 (AC1); board/todo/p6-f03-16-every-order-ends-e2e.md:40 (AC2); against specs/features/feature-05-book-types.md:130-134 (AC21, AC22, owner Q11), :248 (A5), architecture/book-schema.md:62, :100 (`openerImage` required) | The fix sets each tier's total image count to Basic 5 and Premium 10. A Course book needs at least 1 + its chapter count: feature-05 AC21 and owner-kept Q11 make the cover and every chapter-opener image required, and schema 1.1 requires `openerImage`. A5 says no tier's count may be lower than that. No card limits the outline's chapter count: 01 AC1 allows "as many chapters as the outline". Risk 18 rejects "one per chapter" because of G6's one price per tier, but never weighs Q11 or A5. Owner-kept Q11 outranks the delegated Premium 10. Cost-model OQ2 also calls Basic's 5 only "a planning figure; feature 06 and `p4-09` decide the product's count". | Take a Basic Course order whose outline has 7 chapters, the mean in `p4-08`'s Basic books (58 chapters over 8 books). It needs 8 required images but gets 5. Either card 10 makes 5 pictures, `book-model.validate` refuses content with chapters missing `openerImage` (01 AC1, 06 AC1), and 06 AC4 fails each image place that has no picture. Every attempt then fails the same way and the order is refunded. Or the implementer makes 8 pictures, which breaks 10 AC1, 13's "k of m" and 16 AC2's "5 pictures". A Premium Course book with 10 or more chapters fails every time. 16 AC2's real 24-page DeepSeek run fails whenever the outline has 5 or more chapters. |
| 2 | High | board/todo/p6-f03-12-attempts-to-the-callers-policy.md:41 (AC3); board/todo/p6-f03-11-save-only-a-passing-book.md:41 (AC3); board/todo/p6-f03-02-first-version-in-library.md:41 (AC3); board/todo/p6-f03-08-attempt-policy-tests.md:40-41; plans/feature-03-generation.md:56, :62, :211 (Risk 3) | The fence moves the delivered-or-refunded decision into `library`'s commit, against a `notAfter` fixed when the call starts (11 AC3: `endAt`). The job's end is still decided by `generation` (the `endAt` timer, or `stop`). No card connects the two. Risk 3 says "the end handler records the outcome the fence decided (02 AC3, 12 AC3)", but neither criterion says this. 12 AC3 says `JobEnded` follows at `endAt` whenever the job has not succeeded. 08 tests only the too-late side. `stop` cannot fence at all. 02 AC3 does not say whether a repeated call with the same `originRef` after `notAfter` returns the kept version or answers `too-late`. | (a) A version commits at 23:59:59.5 and the attempt has not yet recorded success (a ms gap, or a crash, resumed about 55 s later per ADR 0002 P3). The `endAt` timer fires (2 s poll), and 12 AC3 publishes `JobEnded(deadline)`. Or the resumed save step gets `too-late` from 02, and 11 AC3 ends the job `deadline`. f02-15's `db.tx` then calls `dropUnmade` (p6-f03-15 AC3), which refuses a book that has a version. The refund transaction aborts on every redelivery and the order never ends (N4, AC15), while the book sits in My Library. (b) `stop` called during a save: `notAfter` = `endAt` is still in the future, so the version commits after `stop`. 08 AC2's invariant ("no save commits at or after … `stop`") and the interface row for `stop` cannot be met through 02's interface. |
| 3 | Medium | specs/features/feature-03-generation.md:116 (AC17 "nothing of it stays"); board/todo/p6-f03-02-first-version-in-library.md:40-41 (AC2 puts the file, AC3 "no file reference") | A save refused by the fence keeps its file. `blob-store.put` runs before the version commits, under a key never reused, and 02 AC3 only drops the reference. | Every save refused at the 24-hour mark leaves the user's full screen PDF in the blob folder after the refund. Nothing points to it, so account deletion (map rule 8) never finds it. A reviewer reading 02 against AC17's "nothing of it stays" fails 02. |
| 4 | Medium | board/todo/p6-f03-02-first-version-in-library.md:74 | The fence in `addVersion` now decides whether an order is delivered or refunded, yet 02 is still reviewed at Opus `high` with a Sonnet `medium` author. Card 12 is `xhigh` because its event decides a refund. The review-depth rule (HANDOFF 2026-12-28) asks `xhigh` for refund code. | Suppose 02's fence checks Postgres `now()` (the time the transaction started) instead of the time at commit. A save whose transaction starts before the mark then commits after it, which is the case finding 2 depends on, and a `high` review is less likely to catch it. |
| 5 | Medium | board/todo/p6-f03-08-attempt-policy-tests.md:41 (fixture "save still under way at 24 hours", injected clock); board/todo/p6-f03-16-every-order-ends-e2e.md:39 (injected or accelerated clock); plan :62 ("by the database clock") | The fence reads the database clock, but the fixtures that test it advance an injected app clock. No card says how a fixture reaches Postgres's clock or makes `endAt` past by it. | The test writer advances the app clock to 24 h while Postgres shows real time, so `addVersion` commits and the fixture fails against a correct fence. Or the implementer compares `notAfter` with the app clock, which contradicts the interface. |
| 6 | Low | board/todo/p6-f02-13-deadline-tests.md:34 | The Goal still says the suite is "written against module-map's interfaces", but the card now loads the plan's §Generation interface for exact payloads. | The test writer follows the Goal and uses the map rows, which have no payloads. That is the drift round-1 finding 3 meant to close. |
| 7 | Low | board/todo/p6-f02-14-deadlines-and-delay-notice.md (AC2; Files to load) | AC2 reads `imageCount` from `catalog.tier` (`p6-f02-06` AC2), but Files to load lists neither f02-06 nor the map's `catalog` row. | The implementer looks for `tier(id)`'s return shape in the code, or guesses the field name. |

Notes: Scope 67c4688 at HEAD 99c6e56. Round-1 Highs fixed as raised: AC6a, AC15, AC17, D6, f02-13 AC3, cards 02, 08, 11, 12, 16 agree for the round-1 scenario. Medium 3's f02 edits correct; every edited card still 5 ACs; no module added. Exclusivity over 61 open cards (parent/child shared): 0 app collisions, no cycles, no missing deps; 13 factory/planning pairs = round-1 Low 8, not worse. known-issues-rule.sh exits 0, 18 lists; new f03 section filed verbatim with tags. Risk 18 arithmetic checks (₹6.58 = 11% of C; ₹94.20 = 1.6× C); G6 fixes only Basic's 5 as a planning figure. Not verified: how often a 24-page DeepSeek outline has ≥5 chapters; whether any core card calls `stop`.
````

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: seeded by the Phase 5 coordinator after the Phase 4 gate (HANDOFF §Next action). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: plan `plans/feature-03-generation.md` and 16 cards `p6-f03-01`…`-16` written; feature-03 spec edits AC6a, A6, D1-D6 (owner-delegated 2026-12-28: recommended option). **For the coordinator:** in `p6-f02-14` replace `p5-02-plan-f03-generation` with `p6-f03-12-attempts-to-the-callers-policy` (it reaches `p6-f03-02` createBook, `p6-f03-09` notify, `p6-f03-04` through its chain); edits outside this card's modules in plan Risk 12. Next: `reviewer-plan`.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 1). plan plans/feature-03-generation.md + 16 cards p6-f03-01..16 + feature-03 spec edits (AC6a, A6, D1-D6); coordinator swap: p6-f02-14 depends_on p5-02 -> p6-f03-12
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to in-progress/. round 1 FAIL: fix Highs 1-2
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: round 1 fixed: High 1 (catalog image count per tier, Premium 10 delegated, Risk 18), High 2 (D6 fenced at commit, refunded), Medium 3 f02 edits on the coordinator's word; findings 4-9 filed in known-issues-f03. See §Pre-flight, round 1 fix.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 2). round 1 fixed: H1 catalog image count per tier; H2 D6 fenced at commit, refunded

## Review — round 2 outcome: SPLIT

Split: Highs 1-2 to `p5-02-plan-f03-generation.f1-image-count-per-chapter` and `p5-02-plan-f03-generation.f2-fence-decides-outcome`. AC2 and AC5 stay unticked, carried by them; AC8's outside edits were
made on the coordinator's word (round 1: `p6-f02-06`, `-13`, `-14`, `-15`, `plans/feature-02-order.md` row 06; both rounds:
`known-issues-f03.md` and its `specs/INDEX.md` count). Round 2 findings 3-7 are in `known-issues-f03.md` §p5-02-plan-f03-generation
round 2, findings 3-7. Finding 4 is folded into `p5-02-plan-f03-generation.f2-fence-decides-outcome` AC4.

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| image-count-per-chapter | `p5-02-plan-f03-generation.f1-image-count-per-chapter` |
| fence-decides-outcome | `p5-02-plan-f03-generation.f2-fence-decides-outcome` |

See standards/review-loop.md#the-split.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: round 2 FAIL; split into 2 fix card(s). Remaining scope closed, not parked.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: round 2 bookkeeping: verdict recorded, split (Highs 1-2 to .f1-image-count-per-chapter, .f2-fence-decides-outcome; f2 depends on f1), fix cards filled, findings 3-7 filed in known-issues-f03, AC2 and AC5 unticked with their carriers.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to done/. Split: round 2 Highs to p5-02-plan-f03-generation.f1-image-count-per-chapter, p5-02-plan-f03-generation.f2-fence-decides-outcome
