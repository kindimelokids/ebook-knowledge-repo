---
id: p5-04-plan-f05-book-types
title: "Plan feature 05 (lay out the book by its type) for the core-first slice"
phase: 5
agent: planner
reviewer: reviewer-plan
status: done
modules: [projects/ebook-generator/specs/features/feature-05-book-types.md, projects/ebook-generator/plans/feature-05-book-types.md]
depends_on: [p5-02-plan-f03-generation]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-29T07:30:46+0530
branch: 
created: 2026-12-29
review_round: 2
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
| AC1 | `plans/feature-05-book-types.md:1-226` (INDEX :3; phase table :25-46, no prose plan; the four types' layouts in their themes: 02, 04, 06, 07, Course by f03-04; page fit 08, 09; screen PDF through Typst, RGB: 02, 04, 06, 07 via f03-05; English and Hindi in every card) | yes |
| AC2 | `plans/feature-05-book-types.md:100-129` (AC1-AC31 each a card, or later with its carrier: AC25-AC26 feature 08, AC29-AC30 feature 07, EPUB and Urdu features 08 and 12) | yes |
| AC3 | `plans/feature-05-book-types.md:66-83`; `python3 -I scratchpad/p504/excl.py board` over 109 open cards, `p5-03`'s and `p5-09`'s included (parent and child paths shared, `blocked/` included): 0 pairs among app cards, no cycle, no missing dependency; the 10 factory and planning pairs involve no `p6-` card (Risk 8). No module is new: all are created by f02/f03 cards (:85-98) | yes |
| AC4 | `plans/feature-05-book-types.md:131-199` (18 lists named: whole, sections, or skipped with the reason; step 3 literal; every entry loaded accounted: criterion, spec edit or dropped); `find` and `known-issues-rule.sh` re-run 2026-12-29 | yes |
| AC5 | `board/todo/p6-f05-01…10` (every task-card field; ≤5 Given/when/then criteria; modules from the map; Files to load by section with each card's lists by the rule; depends_on; test-writer 08 before 09; reviewer Opus 5.5 `high`, authors Sonnet 5.5 `medium`, `high` for page fit 08, 09; fakes and placeholders only) | no: card 11's grade, split to `p5-04-plan-f05-book-types.f1-off-sale-card-payment-depth` |
| AC6 | `specs/features/feature-05-book-types.md:34` (Theme), :77 (AC9), :248 (D12); `plans/feature-05-book-types.md:215` (Risk 1: no document argued (a) over (b), `known-issues-architecture.md` §5 finding 4); criteria 02, 04, 06, 07 AC4 | yes |
| AC7 | `p6-f05-08` AC3, `p6-f05-09` AC4 (how-to at +75% and −29% on the Typst templates); `plans/feature-05-book-types.md:216` (Risk 2: the free `fit_bias.py` runs at 0.35, 0.50, 0.75) | yes |
| AC8 | `git show --stat` of this card's commit: `feature-05-book-types.md` (297 lines), the plan, `plans/INDEX.md` row 7, the 10 new cards and this card; nothing in `../ebook-app`; edits outside listed in plan Risk 9 and the handoff log | yes |

`factory/scripts/tests/any-tool.sh` exit 0; `known-issues-rule.sh` exit 0.

**Round 1 fix (2026-12-29), High 1 only.** Checked again against `reviewer-plan.md`'s checklist. Exclusivity script
re-run over all 109 open cards, parent and child paths shared: 0 pairs among app cards, no cycle, no missing dependency;
9 among factory and planning cards (plan Risk 8). `any-tool.sh` exit 0; `known-issues-rule.sh` exit 0.

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 (High): nothing enforces D10 | Yes: `p6-f02-01` AC1 offers all four types, `p6-f02-06` AC2 has one price per tier, no card holds a type off sale; Risk 9 did not route `p4-09` | New card `p6-f05-11-case-and-picture-off-sale` (`catalog`, `orders`, `src/app`, `languages`, `tests/f05-on-sale`; depends on `p6-f04-12`, the last open card on those): a dated per-type for-sale term seeded off for case and picture books, the form marking them, the order API refusing their price and payment start, test-first. 04 now depends on 11, so no case or picture template exists before the hold; 10 turns them on in its own fixture. D10 names the card. Risk 9 and this log route `p4-09`'s condition per type | `board/todo/p6-f05-11-case-and-picture-off-sale.md`; `plans/feature-05-book-types.md:36`, :73-75, :124, :218, :223; `specs/features/feature-05-book-types.md:246`; card 04 `depends_on`; card 10 AC1 |
| 2 (Medium): owner told plainly | Yes | D10's row states it (break-even ₹0.10-0.48 a picture; about ₹30 against ₹23, about ₹191 against ₹122 with text free); Risk 4 and Risk 9 list it as an owner bulk-review item | `specs/features/feature-05-book-types.md:246`; `plans/feature-05-book-types.md:218`, :223 |
| 3-10 (Medium 3-7, Low 8-10) | Not reworked (lean review) | Copied word for word to `known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10, tagged `catalog`, `metering`, `writer`, `generation`, `admin`, `orders`, `book-model`, `layout`, `render`, INDEX line 4; in the Files to load of 01-09 and 11 by tag, and, coordinator-delegated, of `p6-f02-06`, `p6-f02-14`, `p6-f11-03` (handoff-log lines there) | `specs/features/known-issues-f05.md:125-143`; `plans/feature-05-book-types.md:193` |

Suite walk for the new card, both directions. Forward: 11's group needs only `catalog` (`p6-f02-06`, `p6-f11-03`), the
form, summary and pay routes (`p6-f02-01`, `-09`, `-11`) and `languages`, all upstream of `p6-f04-12`; no later card's
code. Backward: `p6-f02-01` AC2's form tests still pass, since every type stays offered with its fields (11 AC2); the
f02, f03, f09, f11 and f04 groups order Course, the only type `p6-f03-10` makes (11 AC5). Later: 04-09 touch neither
`catalog` nor `orders`; 10 turns case and picture books on in its fixture (10 AC1). Turning a type on later changes
only 11's seed test (11 AC4). Adding `catalog`, `orders` and `app` to the modules scheduled brought new loads:
architecture §3-§4, f02 §2, f09 §4, f01 §4, §5, §7, and f11 §4 (added after the first commit). Each entry is accounted
in the plan (:131-199).

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28; `orchestrator.md` §Cost discipline). Author: `planner`, Opus 5.5 at `high`.
- Round 1: FAIL, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 at `high`)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | plans/feature-05-book-types.md:202 (Risk 4), :207 (Risk 9); specs/features/feature-05-book-types.md:246 (D10), :258-262 (A5) | Nothing enforces D10's "case and picture books sold at a paying tier only once the owner picks their price, page range or picture count". No card here or in another plan can hold a type back from sale or price it on its own: `p6-f02-01` AC1 offers all four types, `p6-f02-06` AC2 has one price per tier (G6), and `admin` has no per-type switch. The only carriers are text. Risk 4's last column says "`p4-09`'s condition per type", but Risk 9's coordinator list and the card's handoff log carry only "cost-model (Risk 4)", so the `p4-09` edit is routed nowhere a coordinator works from. The "launch gate" the plans cite (f02 plan Risk 3) exists in no file. | The core-first launch (order, pay, download) switches on live payment with all four types on the form. `p4-09` passes its Course-only condition (≈ ₹0.73 a picture) with a model at I14's cheapest, ₹0.658. A Basic picture book then sells at ₹23 and costs ≥ ₹30 even at text C = 0 (45 × ₹0.658 + ₹0.54 fee). A Premium case book sells at ₹122 and costs ≥ ₹191. Every such order loses money, and D10, which this card added to the spec, is broken without anyone choosing to break it. |
| 2 | Medium | specs/features/feature-05-book-types.md:246 (D10 row); card handoff log (coordinator list); board/HANDOFF.md:43 | The finding that case and picture books lose money at every listed image price (break-even ₹0.10-0.48 against I14's cheapest ₹0.658) reaches the owner only as a delegated choice. D10's row, the line that goes to SIGN-OFF's delegated list, does not say it. The coordinator list routes it as "cost-model per-type rows", not as an owner bulk-review item. HANDOFF's "Owner bulk review, top item" still names only Course at the dear price. | At bulk review the owner, who kept Q11 (a picture on every case and every picture-book page) personally, reads D10 as "built now, priced later". They do not learn that Q11 plus G5/G6 makes two of the four types unprofitable at any image price until `p4-09` or launch. |
| 3 | Medium | plans/feature-05-book-types.md:202 ("C is `UNVERIFIED` (a floor beyond +25%)") | Risk 4 quotes cost-model §3's C as a floor beyond +25% writer bias. `known-issues-architecture.md` §4 finding 1 (skipped under step 3, though its header says "Read before quoting §3's C column") shows that floor is unsupported, because I5 does not rise steadily with bias. | Someone picking an image price from the ₹0.46-0.48 Basic picture break-even can still lose money once C is higher at the measured +74% bias. "Loses at every listed price" still holds, even at C = 0. |
| 4 | Medium | plans/feature-05-book-types.md:200 (Risk 2) | The free `fit_bias.py` runs are to happen "before 09", but no card carries them and 09 depends on nothing that does. HANDOFF:70 lists them as "Owner, not blocking". The fix Risk 2 names if they miss (ADR 0004 B3 length control) lands in `writer`, built by `p6-f03-01` and card 03 phases earlier, so "before 09" is too late for the runs to change any card. 09 AC4 passes either way ("lands ... or fails the attempt"). | The runs happen after 03 closes and show the loop missing at +50% or +75%. Every real DeepSeek how-to order (measured +74%) then fails its fit and is refunded. 08, 09 and 10 all pass on fakes, so nothing on the board shows it. |
| 5 | Medium | board/todo/p6-f05-08-type-attempt-tests.md AC1 vs AC5 | AC1 asks for "a 7-chapter Basic Course 8 (unchanged, f03-10)", which passes on `p6-f03-10`'s code as soon as it is written. AC5 says every test in the suite fails. | The test-writer cannot meet both: either the Course check is dropped or AC5 is false. Review fails the card on a contradiction the plan wrote in. |
| 6 | Medium | plans/feature-05-book-types.md:207 (Risk 9) | The coordinator list leaves out two open cards that state the Course-only rule as every book's rule: `p6-f02-06` AC2 ("a book of at most K chapters gets max(T, 1 + chapters) pictures") and `p6-f11-03` AC5, where the admin's image-count field says exactly that. | The admin page tells the admin that a picture book gets max(T, 1 + chapters) pictures. The admin sets T and prices on that reading, while a 50-page picture book makes about 46 pictures. |
| 7 | Medium | plans/feature-05-book-types.md:205 (Risk 7); board/todo/p6-f02-14-deadlines-and-delay-notice.md AC2 | Every case book needs `profile.caseHeadingSet` (book-schema.json:198 requires it for a case book). It depends on a line that is not yet on `p6-f02-14`, and that card has no ordering against this plan. | `p6-f02-14` is claimed and closed before the coordinator adds the line. `jobSpec.profile` then has no heading set, `book-model.validate` refuses every case book, each order is refunded, and 10 AC2 fails. A new `orders` card is needed after the fact. |
| 8 | Low | plans/feature-05-book-types.md:72 | The exclusivity map lists `f03-08` on `m/generation`; its module is `ebook-app/tests/f03-generation`. | A coordinator re-pointing `generation` dependencies under Risk 8 treats a test suite as a `generation` card. |
| 9 | Low | plans/feature-05-book-types.md:144 vs board/todo/p6-f05-02-shared-front-pages.md (Files to load) | The accounting marks `known-issues-f08.md` as skipped, yet card 02 loads its m1 and Risk 9 cites "f08 m1 AC2". The entry used is not accounted for. | The f08 planner cannot tell from this plan whether m1 is settled (G8) or still open. |
| 10 | Low | plans/feature-05-book-types.md:202 | Risk 4's make cost leaves out the hosted render line (Typst ₹0.12-0.18, cost-model :115), which `p4-09`'s Course condition counts. | Break-even per picture is slightly too high, and the figures do not match `p4-09`'s formula when the coordinator copies them. |

Notes: Read card, plan, 10 cards, feature-05 and diff 21addbf..518bc7b, module map core-first slice, book-schema.json Profile, f02-06/-14, f03-01/-04/-05/-10, f04-02/-07/-12, f11-03 cards, HANDOFF §Decisions, gate packet G7/G8, every known-issues list. Exclusivity over 109 open cards (parent/child shared): 0 pairs with a p6-f05 card, no cycle, no missing dep; 10 factory/planning pairs pre-existing. 18 lists; known-issues-rule.sh exits 0; step 3 literal; ai-cost correctly loaded whole. D10 building all four types is not scope creep (core-first row accepted at Phase 4 gate; Risk 3 keeps Course core path first). D12 consistent with G8 (a); p6-f03-04 AC4 wording recorded in Risk 1. Writer/layout/render extensions don't contradict f03-01/-04/-05; Profile.caseHeadingSet exists in schema 1.1; ≤5 ACs each; no test group needs a later card's code apart from #5. Did not check whether cards 04, 06, 07 fit in one day.
````

- Round 2: FAIL, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 at `high`)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | board/todo/p6-f05-11-case-and-picture-off-sale.md §Review ("`reviewer-code`, Opus 5.5 at `high` … `implementer`, Sonnet 5.5 at `medium`"); plans/feature-05-book-types.md:36 (row 11: "implementer (medium) \| high"); card p5-04 AC5 | Card 11 is payment code, but it is graded as ordinary app code. It adds a refusal to the payment-start route behind `p6-f02-11` and refuses a held quote whose type has gone off sale. AC3 also tells it what `orders`' `PaymentConfirmed` path must do ("never refused"). The board grades every card that decides whether, or in what currency, a payment is made as payment code: `p6-f02-07`, `-11`, `p6-f09-08` ("it sets what currency is charged") and `-10` are all Opus `xhigh` with Sonnet `high`. This card's own AC5 and HANDOFF §Decisions 2026-12-28 require the same. The card gives no reason for the lower grade. | A Sonnet-`medium` author adds a second for-sale check inside `orders`' `PaymentConfirmed` handler, a natural "belt and braces" step. A type turned off while a checkout is open then gives a captured payment with no accepted order and no refund, which breaks f09-11 AC5's "delivered, refunded or refund-owed" rule. That is the money-loss bug the `xhigh` rule exists to catch, and an Opus-`high` review is not what this plan's AC5 promised. |
| 2 | Medium | plans/feature-05-book-types.md:153 ("known-issues-f04 … skipped … no section tagged"); board/todo/p6-f05-11-case-and-picture-off-sale.md Files to load (note "The f01, f04 and f11 sections tagged `app` or `orders` belong to cards this one follows") | `known-issues-f04.md` §4 (`p5-03` round 1, findings 4-13; it landed at `cbb612e`, 16 s before the fix commit) is tagged `app`, `generation` and `orders`. The plan schedules all three: `generation` since round 1, `app` and `orders` from card 11. Its row still says "no section tagged", and none of the ten entries is accounted for. Card 11 also leaves out, by its own reading rather than the rule, the f01 §4/§5/§7, f04 §4, f11 §4 and f03 sections tagged `catalog`/`orders`/`app`, and arch §3-§4. The rule selects by module, not by "cards this one follows". | No failure scenario identified for the f05 code. The nearest is f04 §4 f6 (`freeChecks`' 4th argument `ctx` against `costRef`), which card 09's attempt passes through. Even so, step 4 is unmet for 10 entries, and a checker re-running step 3 finds a section the plan says does not exist. |
| 3 | Medium | board/todo/p6-f05-11-case-and-picture-off-sale.md AC3 ("the routes behind `p6-f02-09` and `p6-f02-11`"); plans/feature-05-book-types.md:223 (Risk 9) | The refusal is required at two named routes only. `p6-f09-10` AC2 (upstream of 11) adds "pay again while pending, each a new provider order of the held quote". No criterion of 11 names that path. The later ways to a book without a quote, the admin's free books (f11 AC19, later) and the free sign-up credits, are not routed in Risk 9 to honour `typeForSale`. | The owner turns picture books off while a user's payment is pending. The user taps "pay again" on the pending page. If `p6-f09-10` built that as its own route, a new provider order starts and its capture is accepted. 11's tests, which call only the two named routes, pass. Later, a credits order of a case book is accepted with no check at all. |
| 4 | Medium | board/todo/p6-f05-11-case-and-picture-off-sale.md AC5 | (a) AC5 calls `p6-f09-11`, `p6-f11-10` and `p6-f04-13` "earlier groups", but none of them is upstream of 11. All three are parallel to it (dependency closure over the 109 open cards), so "passes unchanged when this card ends" cannot be checked. (b) The reason given, "`p6-f03-10` writes Course only", is about attempts. It does not cover `p6-f02-03` (quote) or `-04` (pay), whose fixtures may use any type, because the price does not depend on type. (c) "Left unedited, coordinator told" conflicts with DoD §Code's "Full test suite passes locally". | `p6-f02-03`'s test writer picks a reference / case book for AC2's fixture. After 11 that test fails with `type-not-for-sale`. AC5 says leave it and DoD says the suite must pass, so 11 cannot close under either rule. |
| 5 | Low | board/todo/p6-f05-11-case-and-picture-off-sale.md AC2 | The card does not say whether the topic check runs before an off-sale type is refused. `p6-f02-09` AC2 shows the summary only after the topic check, so going on to the summary of an off-sale draft still spends one `ai-text` call. | Each attempt to price a case book costs a topic-check AI call for a book that cannot be bought (₹0 locally, real at launch). |

Notes: Round 1 High 1 is fixed, checked against the files: card 11 exists with ≤5 Given/when/then criteria and seeds case and picture books off; quote and payment start refuse an off-sale type, including a quote held from before the switch; D10 at feature-05:246 names the card; 04 depends on 11; 10 AC1 turns the types on in its own fixture; p4-09 per type, the owner bulk-review line and the map edits are routed (Risk 9). The admin's free book is later (f11 AC19), so no path exists today, only the gap in #3. Accepting an already-confirmed payment is safe and, by AC3, intended (seed is off; only after on-then-off; costs at most in-flight payments; refusing would need a refund flow). Exclusivity over 109 open cards (parent/child shared): 0 app pairs, no cycle, 9 factory/planning pairs. 11 follows the last card on catalog (f11-03, f09-06), orders/src/app and languages. 04 → 11 holds, and 09 → f04-07 after p5-03's change. Upstream groups survive 11 (f02-01 AC2 unchanged); 11's group survives later cards. 18 lists; known-issues-rule.sh exits 0. Plan 226 lines, feature-05 297. Did not check p6-f02-03's actual fixture types or whether 11 fits in one day.
````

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
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: round 1 FAIL (High 1) fixed. New card `p6-f05-11-case-and-picture-off-sale`
  (depends on `p6-f04-12`; 04 now depends on it). **For the coordinator**: (1) `p4-09`'s pass condition per type, not
  Course only (`p4-09` gates Course only today). Break-even per picture: Basic case ₹0.12-0.14, Basic picture
  ₹0.46-0.48, Premium case ₹0.10, Premium picture ₹0.38-0.39; how-to as Course. Putting a type on sale stays the owner's
  call under D10. (2) **Owner bulk review**: case and picture books lose money at every listed image price (D10's row).
  (3) module-map `catalog` gains `typeForSale` and `setTypeForSale`; `orders` gains `type-not-for-sale`. (4) A feature-11
  card for the admin's per-type switch. (5) A feature-02 criterion for an off-sale type on the form. Mediums 3-7 and
  Lows 8-10 are in `known-issues-f05.md` §p5-04 round 1. Loading edits on `p6-f02-06`, `p6-f02-14` and `p6-f11-03`
  were made under the coordinator's word.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 1). feature 05 core slice planned: 10 cards p6-f05-01..10, ordered after p5-03/p5-09; coordinator edits in plan Risk 9
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to in-progress/. round 1 FAIL: fix High 1
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 2). round 1 fix: High 1 (D10 enforced by p6-f05-11); Mediums/Lows filed

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| off-sale-card-payment-depth | `p5-04-plan-f05-book-types.f1-off-sale-card-payment-depth` |

See standards/review-loop.md#the-split.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: round 2 FAIL (High 1: card 11 graded as ordinary app code). Split to `p5-04-plan-f05-book-types.f1-off-sale-card-payment-depth`; AC5 unticked in the evidence table. Mediums 2-4 and Low 5 in `known-issues-f05.md` §p5-04 round 2, loaded by `p6-f05-08`, `-09`, `-11`. Closure: split.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to done/. round 2 split into 1 fix card(s)
