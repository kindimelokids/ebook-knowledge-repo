---
id: p5-09-plan-f11-admin
title: "Plan feature 11 (admin), core part only, for the core-first slice"
phase: 5
agent: planner
reviewer: reviewer-plan
status: done
modules: [projects/ebook-generator/specs/features/feature-11-admin.md, projects/ebook-generator/plans/feature-11-admin.md]
depends_on: [p5-01-plan-f02-order, p5-05-plan-f09-payments]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-29T07:31:03+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p5-09-plan-f11-admin — Plan feature 11 (admin), core part only, for the core-first slice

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

Feature 11's core part is what the core-first slice needs from the admin: the owner sets the catalog's per-book prices and the maximum pages per tier (Standard has neither until the owner sets them), refunds a book, and sees the order the core produced (`admin`, carried by `catalog`, `orders`, `billing` and `accounts`; module map F11 row and §Core-first slice `admin` row: prices, not-ended orders, cost per book, refunds, disclaimer wording). After this card the board holds the build cards for those parts.

Why a card now: `plans/feature-02-order.md` Risk 6 found that feature 11 has no Phase 5 planning card, though f02 AC15-AC17 and SPEC §Scope need the admin's prices, and card p6-f02-06 gives `catalog`'s setters with no screen; the admin's view of an order (f02 AC29) waits for this plan. Plan Risk 2 makes Standard "not for sale until the admin sets both" its maximum pages and price. Plan Risk 3: the prices are planning prices, set as seed data and then by the admin.

The slice is the owner's core first (HANDOFF §Decisions 2026-12-23: order, pay, download the PDF, in English and
Hindi), built on this Mac with every outside service behind its port on a local stand-in (2026-12-28). One feature, one planning
session: this card plans `feature-11-admin` only and writes no code.

## Why these dependencies

`depends_on: [p5-01-plan-f02-order, p5-05-plan-f09-payments]`: the admin's price screen calls `catalog`'s setters and quote that p5-01's cards (p6-f02-06) create, and the order view reads `orders`' record (p6-f02-12); the admin's refund calls `billing.refund` and the payment record that p5-05 plans. This plan cuts the `admin` cards against both hand-offs and `depends_on` any of their cards that touch `catalog`, `orders` or `billing`. It does not depend on p5-02 directly: the not-ended list and cost per book are read from `orders` and `metering`, which p5-01 and p5-05 already reach.

## Acceptance criteria

- [x] AC1 — Given `projects/ebook-generator/specs/features/feature-11-admin.md`, when the plan is written, then `projects/ebook-generator/plans/feature-11-admin.md` exists from `factory/templates/plan-table.md`, opens with an INDEX, stays at or under 300 lines, and holds a phase table (no prose plan) for the core-first part only: the admin's guard (`accounts.isAdmin`, f11 AC1-AC3), the per-book prices and each tier's maximum pages through `catalog`'s setters (AC5-AC7), the refund of a book (AC23-AC25, calling `billing.refund` outside the transaction, `architecture/provider-calls.md`, `risk-001`), and the admin's view of an order that the core needs (AC14, f02 AC29).
- [x] AC2 — Given the feature file's acceptance criteria, then each is either covered by a named card of this plan or listed in the plan as later (outside the core-first slice, owner 2026-12-23) with the feature or slice that will carry it (packs, the plan, sign-up credits and grants, users, fixes and credit returns, disclaimer wording, sensitive findings); none is silently dropped (DoD §Plan, read under the core-first decision).
- [x] AC3 — Given the module exclusivity map, then no two concurrently-claimable cards share a module, counting the cards already in `board/todo/` from earlier plans: a card that shares a module with one of them `depends_on` it, by id. A module that does not exist yet is created by the first behaviour card that needs it, never by a layer card.
- [x] AC4 — Given §Finding every list, then the plan's known-issues accounting names every list the re-run `find` returns, each as `whole`, `§<n>, §<m>` or `skipped: ...` (step 4), and every entry loaded becomes exactly one of: a criterion of a named card, a spec edit made by this card to the feature file, or a drop with a one-line reason.
- [x] AC5 — Given the cards written to `board/todo/`, then each has every task-card field, one behaviour as a vertical slice, at most 5 Given/when/then criteria, `modules` from `module-map.md`, an exact `Files to load` (sections, not whole files where a section will do, with that card's known-issues lists found by the rule), its `depends_on`, a test-writer card before it where the invariants are not obvious, and its reviewer with a model and effort by the review-depth rule (Opus 5.5 `xhigh` for refund and payment code; app code at Sonnet 5.5 `medium`, `high` for payments, refunds, deletion and page fit; the refund and payment code cards at `xhigh`). Each plans against the local stand-ins, not a live service.
- [x] AC6 — Given the owner's G6 and Risk 2 of the f02 plan (Standard has no maximum pages or price), then the plan's price card lets the admin set a tier's maximum pages and price together, and `catalog` sells no tier that has neither, so the form offers only what the admin has set.
- [x] AC7 — Given the card's commits, then none touches `../ebook-app` and none edits a file outside this card's `modules`, the new cards in `board/todo/` and `plans/INDEX.md` (one row for this plan). A spec edit the plan needs outside `modules` is listed in the plan's Risks and the handoff log for the coordinator, not made.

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
| `projects/ebook-generator/plans/feature-02-order.md` | Risks 2, 3, 6 and 9, the cards p6-f02-06 (catalog quote) and p6-f02-12 (order record) the admin reads; AC29's "admin's view" |
| `projects/ebook-generator/plans/feature-09-payments.md` | the refund and payment record cards (exists once p5-05 is done) |
| `projects/ebook-generator/architecture/module-map.md` | §Modules (`admin`, `catalog`, `orders`, `billing`, `accounts`), §Allowed calls, §Flows to modules, §Core-first slice, §Rules every module keeps |
| `projects/ebook-generator/specs/features/feature-11-admin.md` | the feature planned, whole |
| `projects/ebook-generator/specs/SPEC.md` | §Scope, §F11, §F2 step 3 (the price), §F3 failure modes (refund), §Non-functional requirements, §Constraints and decisions |
| `projects/ebook-generator/specs/features/feature-02-order.md` | AC15-AC17 (price and maximum pages), AC29 (the admin's view of an order) |
| `projects/ebook-generator/adr/0001-payment-provider.md` | refunds, test mode, the individual seller |
| `projects/ebook-generator/architecture/provider-calls.md` | the refund outside the transaction; the admin's `resolveRefund` and `recheck` |
| `projects/ebook-generator/architecture/cost-model.md` | §Prices the owner could set, §Owner questions |
| `projects/ebook-generator/design/app/direction-2/INDEX.md` | the admin screens, to cite in build cards |

**Known-issues lists.** Today's `find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'` returns the 18 lists
below; the selection is today's reading of §Finding every list step 3 for the modules named in the Goal (`admin`, `catalog`, `orders`, `billing`, `accounts`). Re-run the
find and `factory/scripts/tests/known-issues-rule.sh` first; if a list was added or a section's tag changed, the rule
wins over this table. Every list: read its header and INDEX (step 2).

| List | Load (step 3) |
|---|---|
| `projects/ebook-generator/adr/known-issues-adr.md` | §4 (`catalog`); the rest by tag (`admin`, `orders`, `accounts` if tagged) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` | §1, §2, §8 (`billing`: the refund), §3, §4 (`catalog`), §5 (untagged, read at Phase 5 seeding) |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/prototypes/print-files/known-issues-print-files.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/prototypes/renderer-bench/known-issues-renderer-bench.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f01.md` | the sections tagged `accounts` (the admin role, `isAdmin`); the rest INDEX only |
| `projects/ebook-generator/specs/features/known-issues-f02.md` | §Medium (`orders`, `images`: m9 is the preset style, not this plan's), §p5-01-plan-f02-order round 1 findings 4-7 (`orders`, `billing`, `accounts`: the order view and refund) |
| `projects/ebook-generator/specs/features/known-issues-f03.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f04.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f05.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f06.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f07.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f08.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f09.md` | the sections tagged `billing`, `catalog` or `accounts` (refunds, price held); the rest INDEX only |
| `projects/ebook-generator/specs/features/known-issues-f10.md` | the sections tagged `admin`, `billing` or `fixes` (a fix's refund; the admin's refund), else INDEX only |
| `projects/ebook-generator/specs/features/known-issues-f11.md` | whole (the feature planned) |
| `projects/ebook-generator/specs/features/known-issues-f12.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/known-issues-spec.md` | whole (its header: read at every Phase 5 planning card) |

## Out of scope

- Writing or scaffolding any code in `../ebook-app` (the manager pattern; drift protocol in the skill).
- Planning any other feature, or editing another feature's file.
- The parts of `feature-11-admin` outside the core-first slice: packs, the monthly plan, sign-up credits and grants, the users list, credit returns, fixes, the sensitive findings and the 27 disclaimer wordings (module map §Core-first slice, `admin` row beyond prices, refunds and the order view). They are listed in the plan as later, not cut into cards now.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29, 4 items fixed (the home's links
  moved to each later card, so 01 never links a page not built; a visitor's request answer named, `401`; card 02's row
  names the architecture sections it loads; the exclusivity script moved to a private scratch folder after another
  session overwrote the shared copy, and re-run).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `plans/feature-11-admin.md:1-208` (INDEX :3; phase table :29-40, no prose plan; the guard :31 (01); prices with maximum pages, T and K :33 (03); the refund of a book :32, :35 (02, 05: `billing.refund` decided in `orders.adminRefund`'s `db.tx`, the provider call after the commit, provider-calls.md §The rule, `risk-001`); the admin's view of an order :34 (04, f02 AC29)) | yes |
| AC2 | `plans/feature-11-admin.md:88-116` (AC1-AC34 each a card, or later with its carrier; Risk 11 names the carriers: credits and plan slices, features 07 and 10, a wording card after `p5-03` and feature 12, downloads after `p5-06`) | yes |
| AC3 | `plans/feature-11-admin.md:67-86`; script over all 89 open cards (todo, in-progress, review, blocked), parent and child paths shared, `depends_on` transitive: 0 pairs among `p6-` cards, no cycle, no missing dependency; 11 pairs among planning and factory cards (Risk 13). `admin` is created by 01, the first card that needs it | yes |
| AC4 | `plans/feature-11-admin.md:118-178` (the re-run find's 18 lists named: whole, sections or skipped with the reason; 151 entries loaded, each a card criterion, a spec edit or a drop with its reason); `known-issues-rule.sh` exit 0 | yes |
| AC5 | `board/todo/p6-f11-01…10` (every field; at most 5 criteria; modules from the map; Files to load by section, each card's lists by the rule; depends_on; test-writer 02 before 05; reviewer Opus 5.5 `xhigh`, author Sonnet `high` for 02, 05, 06, 09 (refund, the currency charged), `high`/`medium` for the rest; local stand-ins only) | yes |
| AC6 | `board/todo/p6-f11-03-tier-prices-and-limits.md` AC1, AC3 (price and maximum pages set together; Standard not for sale until both, then offered by the form); plan §Admin interface `catalog.setTier`, `tierTerms` | yes |
| AC7 | `git show --stat` of this card's commit: `feature-11-admin.md` (269 lines: Open questions in number order, AC24's trace), the plan, `plans/INDEX.md` row 5, the 10 new cards and this card; nothing in `../ebook-app`; outside edits listed in plan Risks 7, 10 and the handoff log | yes |

`factory/scripts/tests/any-tool.sh` exit 0; `known-issues-rule.sh` exit 0.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28; `orchestrator.md` §Cost discipline). Author: `planner`, Opus 5.5 at `high`. The refund and payment **code** cards it cuts are reviewed at Opus 5.5 `xhigh`.
- Round 1: PASS, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 at `high`)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `plans/feature-11-admin.md:65` (Notice `admin-refund`), `:54` (`admin.act`), `:200` (Risk 7 "no new edge"); `board/todo/p6-f11-05-admin-refunds-a-book.md` AC4 | Nothing says which module sends the `admin-refund` notice "after the commit". The map's `admin` row may not call `notifications` (`module-map.md:89`). `orders.adminRefund` runs as `fn` inside `admin.act`'s `db.tx`, so `orders` cannot know when that transaction commits. As written, every way of building it either adds an edge the map does not allow, or sends the notice inside a transaction it does not own. | The implementer calls `notifications.notify` inside `adminRefund`. `notify` runs in its own `db.tx` and commits. Then `admin.act`'s outer transaction rolls back (the `admin_actions` write fails, or a serialization error). The user gets "refund issued, your bank may take N days" for a refund that was never decided. Or the implementer imports `notifications` into `admin`, and the code reviewer fails the card on the map. |
| 2 | Medium | `board/todo/p6-f11-01-admin-gate.md` AC1, AC3; Files to load (no `known-issues-f01.md` §6); `plans/feature-01-accounts.md:65`, Risk 3 | In the test runner, `accounts.session(request)` with no database session returns `p6-f02-01`'s stand-in user, not `null`. `p6-f01-06` leaves it on for test processes. So the guard's `sign-in` branch cannot be reached in tests. Card 01 does not say how its tests make a visitor. Its Files to load leave out `known-issues-f01.md` §6 finding 1, which records this same trap for `p6-f01-01`. | 01's tests for a visitor expect `302 /sign-in?returnTo=…` and `401 {error:'sign-in'}`. They get `403` "not-admin", because the guard sees the stand-in user. The route-walking test of AC3 fails on every route in the same way. `accounts` is not in 01's modules, so the implementer cannot change what `session` returns. One round of rework at least. |
| 3 | Medium | `plans/feature-11-admin.md:61` (`orders.adminRefund`) | The refusal states are not complete. Only `accepted`, `failed` and `refunded-by-admin` are named, and every other state falls through to `billing.refund(paymentId)`. `orders` also holds orders that were never accepted (`orders.draft`, `p6-f02-08`; `orders.list` is "accepted orders only"). Allowing only `delivered` to proceed is what AC23 says ("a delivered book"). | An admin request (01 AC3: "by any means") names a draft order's id. `adminRefund` passes the state checks and calls `billing.refund(null)`. It throws (a 500) or behaves in an undefined way. No money moves, but the refund path's outcome is untested, on an `xhigh` card. |
| 4 | Medium | `board/todo/p6-f11-05-admin-refunds-a-book.md` AC2, AC5; `plans/feature-11-admin.md:59` | 05 adds a new order state, `refunded-by-admin`. Only the admin's order page (05 AC5) and the overdue list (07 AC3) say how they show it. No criterion covers the user's own order page (`p6-f02-12`), the library's being-made view (`p6-f03-15`) or `orders.running`, all built earlier on a closed set of states. | After an admin refund, the user's order page shows the book as delivered with no refund. Or a state-label lookup in `languages` has no key for `refunded-by-admin`, and the page breaks. The user has just had an email saying the money is coming back. |
| 5 | Low | `plans/feature-11-admin.md:132`, `:133` | The known-issues record leaves out two sections that existed when the plan was committed. `known-issues-f01.md` §6 (`accounts`, `tests`; added at `a9f4e9d`) and `known-issues-f03.md` §9 (`generation`, `library`, `jobs`) are neither loaded nor listed as skipped. Skipping them is correct by their tags; step 4 asks for every section. f01 §6 finding 1 is the source of finding 2. | A later checker cannot tell whether these sections were skipped on purpose or missed. |
| 6 | Low | `plans/feature-11-admin.md:62`, Risk 2 (`:195`); `architecture/provider-calls.md:67`; `known-issues-architecture.md` §8 finding 2 | `refundableNow` uses Issuing step 3's age mark: payment creation plus 6 months plus 14 days. Razorpay may count its 6-month limit from creation. If so, a refund decided in those last 14 days gets the 6-month 400 and stops. Risk 2 chose option (a) for "no false refund issued", and this window is the exception, unstated. | A payment 6 months and 5 days old is refunded by the admin. The user is told "issued". The provider refuses the refund, and it ends as an owner's call. No local payment is ever that old. |
| 7 | Low | `board/todo/p6-f11-05-admin-refunds-a-book.md` AC3 ("nothing changes") against `plans/feature-11-admin.md:54` (`admin.act` writes `outcome` = the refusal reason) | On a refused refund, `admin.act` still writes an `admin_actions` row with the refusal reason as its outcome. 05 AC3 says "nothing changes". | 05's implementer asserts no `admin_actions` row after a refusal. That contradicts 01's `act`, so one of the two tests is rewritten. |

Notes: Reviewed plan, card, all 10 p6-f11 cards, feature diff, module map, f01/f02/f03/f09 plans and upstream cards, all 18 lists. known-issues-rule.sh and any-tool.sh exit 0. Checkout moved e97d19c → 21addbf (p5-03 landed p6-f04-01..13 after p6-f11-09). Exclusivity over 99 open cards (parent/child shared): no p6- pair, no cycle, no missing dep; 10 factory/planning pairs. AC1-AC34 accounted. Four extra cards justified and inside the core (07, 08 in the map's core admin row; p6-f09-05 and p6-f09-08 AC3 leave 06 and 09 to this plan). Money cards 02, 05, 06, 09 at Opus xhigh / Sonnet high; 03 at high matches p6-f02-06. F3 refunds only undelivered and admin only delivered, ordered by the order row lock, plus billing.refund's compare-and-set: no double refund found. Could not check: the "151 entries" count, db.tx nesting (bears on finding 1 and 09 AC4), ordering against p5-04/06/08 (no cards yet; Risk 6).
````

Closure: Passed. Findings 1-7 to `specs/features/known-issues-f11.md`.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-p4-03: seeded by the spec-writer coordinator edit for `plans/feature-02-order.md` Risk 6 (owner-delegated 2026-12-28: recommended option: core part only, depends on p5-01 and p5-05). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: claimed; planned. `plans/feature-11-admin.md` and 10 cards
  `p6-f11-01` to `-10` in `todo/`, a chain after `p6-f09-10` (01, 03-09 on `src/app`, `admin`, `languages`; 02 beside
  01). Owner-delegated 2026-12-28 (recommended option, options weighed in plan Risks 1-4): scope = the four parts plus
  the not-ended list, cost per book, the owner's refund calls and the billing country; an old payment's refund refused
  in the core; the admin's own book refused; the refund decided in `orders`. Spec edits: Open questions rows in number
  order (f11 f1.m2), AC24's trace (f11 m5). **For the coordinator**: the module-map edits of plan Risk 7, before
  `p6-f11-01` is claimed; the order against `p5-03`, `p5-04`, `p5-06`, `p5-08`'s cards on `src/app` and `languages`, and
  `p5-04`'s K per type against 03 (Risk 6); SPEC §Left to Phase 4 C6.4, N4/f10 AC32, SIGN-OFF, f02 plan Risk 6, `p6-f02-12`
  and `p6-f09-10` pointers (Risk 10); seed the later feature-11 cards (Risk 11). Next: `reviewer-plan`, Opus 5.5 `high`.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). planned: plans/feature-11-admin.md, 10 cards p6-f11-01..10 (chain after p6-f09-10; 02 test-first before 05); spec edits f11 f1.m2, m5; coordinator: map edits Risk 7 before p6-f11-01, order vs p5-03/04/06/08 Risk 6, Risks 10-11. Next: reviewer-plan, Opus 5.5 high
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to done/. Passed: round 1 VERDICT: PASS
