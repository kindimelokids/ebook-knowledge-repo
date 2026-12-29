---
id: p5-05-plan-f09-payments
title: "Plan feature 09 (pay), per-book payment only, for the core-first slice"
phase: 5
agent: planner
reviewer: reviewer-plan
status: done
modules: [projects/ebook-generator/specs/features/feature-09-payments.md, projects/ebook-generator/plans/feature-09-payments.md]
depends_on: [p5-01-plan-f02-order, p5-02-plan-f03-generation]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-29T06:43:32+0530
branch: 
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p5-05-plan-f09-payments — Plan feature 09 (pay), per-book payment only, for the core-first slice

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

Feature 09's core part is the per-book payment: the price in ₹ or $ by billing country, paying through the provider (Razorpay test mode or a fake, ADR 0001), the receipt, and the refund (`billing`, carried by `catalog` and `notifications`; module map F9 and §Core-first slice). After this card the board holds the build cards for paying for one book and getting the money back when it fails.

The slice is the owner's core first (HANDOFF §Decisions 2026-12-23: order, pay, download the PDF, in English and
Hindi), built on this Mac with every outside service behind its port on a local stand-in (2026-12-28: text AI by
setting, placeholder pictures, Razorpay test mode or a fake, email and SMS to a local log). One feature, one planning
session: this card plans `feature-09-payments` only and writes no code.

## Why these dependencies

`depends_on: [p5-01-plan-f02-order, p5-02-plan-f03-generation]`: the per-book payment is f02's pay step (`billing` carries F2), and a failed book's refund is called by f03's cards (`billing` carries F3). This plan cuts the `billing` cards against both hand-offs and `depends_on` any of their cards that touch `billing`, `catalog` or `notifications`.

## Acceptance criteria

- [ ] AC1 — Given `projects/ebook-generator/specs/features/feature-09-payments.md`, when the plan is written, then `projects/ebook-generator/plans/feature-09-payments.md` exists from `factory/templates/plan-table.md`, opens with an INDEX, stays at or under 300 lines, and holds a phase table (no prose plan) for the core-first part only: per-book prices from `catalog` by billing country, the payment on the local stand-in, the receipt, and the refund with its provider call outside the transaction (`architecture/provider-calls.md`, `risk-001`).
- [ ] AC2 — Given the feature file's acceptance criteria, then each is either covered by a named card of this plan or listed in the plan as later (outside the core-first slice, owner 2026-12-23) with the feature or slice that will carry it; none is silently dropped (DoD §Plan, read under the core-first decision).
- [ ] AC3 — Given the module exclusivity map, then no two concurrently-claimable cards share a module, counting the cards already in `board/todo/` from earlier plans: a card that shares a module with one of them `depends_on` it, by id. A module that does not exist yet is created by the first behaviour card that needs it, never by a layer card.
- [ ] AC4 — Given §Finding every list, then the plan's known-issues accounting names every list the re-run `find` returns, each as `whole`, `§<n>, §<m>` or `skipped: ...` (step 4), and every entry loaded becomes exactly one of: a criterion of a named card, a spec edit made by this card to the feature file, or a drop with a one-line reason.
- [ ] AC5 — Given the cards written to `board/todo/`, then each has every task-card field, one behaviour as a vertical slice, at most 5 Given/when/then criteria, `modules` from `module-map.md`, an exact `Files to load` (sections, not whole files where a section will do, with that card's known-issues lists found by the rule), its `depends_on`, a test-writer card before it where the invariants are not obvious, and its reviewer with a model and effort by the review-depth rule (Opus 5.5 `xhigh` for payment, refund and deletion code; app code at Sonnet 5.5 `medium`, `high` for payments, refunds, deletion and page fit). Each plans against the local stand-ins, not a live service.
- [ ] AC6 — Given the owner's G6 (HANDOFF §Decisions 2026-12-29: free sign-up credits 0 until feature 09 has a guard; a Basic book plans for 5 images; one price per tier), then this card amends `feature-09-payments.md` to say the sign-up credits are 0 until a guard against the delete-and-sign-up loop exists (`architecture/cost-model.md` §The sign-up credit loop), and the plan names where else the default is stated (SPEC F1 step 3, F11) for the coordinator.
- [ ] AC7 — Given the card's commits, then none touches `../ebook-app` and none edits a file outside this card's `modules`, the new cards in `board/todo/` and `plans/INDEX.md` (one row for this plan; the first plan creates it and sets row 9 of `projects/ebook-generator/INDEX.md`). A spec edit the plan needs outside `modules` is listed in the plan's Risks and the handoff log for the coordinator, not made.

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
| `projects/ebook-generator/specs/features/feature-09-payments.md` | the feature planned, whole |
| `projects/ebook-generator/specs/SPEC.md` | §Scope, §F9, §F2 (the pay step), §Non-functional requirements, §Constraints and decisions |
| `projects/ebook-generator/adr/0001-payment-provider.md` | the provider, test mode, refunds, currencies, the individual seller |
| `projects/ebook-generator/adr/0006-data-and-storage.md` | payment records kept by law |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | the receipt by email (local log) |
| `projects/ebook-generator/architecture/provider-calls.md` | every provider call and its record; the refund outside the transaction |
| `projects/ebook-generator/architecture/cost-model.md` | §Prices the owner could set, §The sign-up credit loop, §Owner questions |
| `projects/ebook-generator/design/app/direction-2/INDEX.md` | b01 prices, b02 billing country, b05 pay, b06 receipt, to cite in build cards |

**Known-issues lists.** Today's `find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'` returns the 18 lists
below; the selection is today's reading of §Finding every list step 3 for the modules named in the Goal. Re-run the
find and `factory/scripts/tests/known-issues-rule.sh` first; if a list was added or a section's tag changed, the rule
wins over this table. Every list: read its header and INDEX (step 2).

| List | Load (step 3) |
|---|---|
| `projects/ebook-generator/adr/known-issues-adr.md` | §4 (`catalog`) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` | §1, §2, §8 (`billing`), §3, §4 (`catalog`), §5 (untagged, read at Phase 5 seeding) |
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
| `projects/ebook-generator/specs/features/known-issues-f09.md` | whole (the feature planned) |
| `projects/ebook-generator/specs/features/known-issues-f10.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f11.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f12.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/known-issues-spec.md` | whole (its header: read at every Phase 5 planning card) |

## Out of scope

- Writing or scaffolding any code in `../ebook-app` (the manager pattern; drift protocol in the skill).
- Planning any other feature, or editing another feature's file. 
- The parts of `feature-09-payments` outside the core-first slice: packs, the monthly plan, mandates and renewals, sign-up credits and anything on `ledger` (module map §Core-first slice, `billing` and `catalog` rows). They are listed in the plan as later,
  not cut into cards now.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29, 5 items fixed (feature 02's payment
  cards named in the phase table for AC1; f12 m7 accounted as carried, not dropped; the exclusivity count corrected to
  the cards that reach 03 only through `f02-15`; 04 re-ordered after `p5-07`'s `p6-f01-07`, which landed meanwhile; the f02-14 swap found already made, so Risk 1 asks for one swap).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `plans/feature-09-payments.md:1-191` (INDEX :3; phase table :20-44, no prose plan; per-book prices :35 (06), :37 (08), the payment on the fake provider :28 (f02-07, f02-11), the receipt :36 (07), the refund outside the transaction :29-34 (01, 03-05; provider-calls.md, `risk-001`)) | yes |
| AC2 | `plans/feature-09-payments.md:84-101` (AC1-AC29 each a card, or later with the slice that carries it) | yes |
| AC3 | `plans/feature-09-payments.md:64-82`; `python3 excl.py` over 80 open cards (with `p5-07`'s, landed during this card: 04 now follows `p6-f01-07`, Risk 9), parent and child paths shared: with Risk 1's swap 0 pairs among app cards, no cycle; without it 03 against `f02-15`, `f03-13`-`15`, `f01-06`, `-07`; 14 planning and factory pairs, none of this plan's cards (Risk 13). No module is created (all exist by `f02`/`f03` cards) | yes, given the swap |
| AC4 | `plans/feature-09-payments.md:103-162` (18 lists named: whole, sections, or skipped with the reason; step 3 literal: f02, f12 whole by header; adr §3-§5, arch §1-§5, §7, §8, f03 §4-§5 by tag; every entry loaded accounted); `known-issues-rule.sh` exit 0 | yes |
| AC5 | `board/todo/p6-f09-01…11` (every field; 5 criteria each; modules from the map; Files to load by section with each card's lists by the rule; depends_on; test-writers 01 → 03-05 and 02 → 09, 10; reviewer `xhigh` / author Sonnet `high` for payment and refund code and their tests, `high` / `medium` for 06 and 11, each with its reason; fake provider only) | yes |
| AC6 | `specs/features/feature-09-payments.md:230-231` (sign-up credits 0 until a guard, G6, cost-model §The sign-up credit loop); other places named in plan Risk 10 (SPEC F1 step 3, F11; feature-01 AC3, AC4, §States; feature-11 AC11) | yes |
| AC7 | `git show --stat` of this card's commit: `feature-09-payments.md` (300 lines), the plan, `plans/INDEX.md` row 3, the 11 new cards and this card; nothing in `../ebook-app`; outside edits listed in Risk 10 and the handoff log | yes |

`factory/scripts/tests/any-tool.sh` exit 0; `known-issues-rule.sh` exit 0.

**Round 1 fix (2026-12-29), High 1 only.** Checked again against `reviewer-plan.md`'s checklist. Exclusivity script
re-run over all 79 open cards, parent and child paths shared: 0 pairs among app cards, no cycle, no missing dependency;
13 among planning and factory cards (plan Risk 13). `any-tool.sh` exit 0; `known-issues-rule.sh` exit 0.

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 (High): the owner alert has no route the map allows | Yes: `module-map.md:80` (`billing`'s row) lists no `messaging`; 03-05 declared no `languages`; no module owned the owner's address; no `p6-f01` card is upstream of 03 | Route chosen, options (a)-(d) weighed, owner-delegated 2026-12-28: recommended option (a): `billing` calls `messaging.send` (a new downward edge, rank 4 → 1) with the address from `billing`'s config setting `OWNER_ALERT_EMAIL` (local stand-in), kind `owner-alert`, English, key `alert:<provider key>:<reason>`. 03 declares `languages` and adds the words of every reason 03-05 raise; 04 and 05 add none and say so. Map edits (the edge, the setting, the kind) added to Risk 10 | `plans/feature-09-payments.md:31` (03's modules), `:61` (§Billing interface, Owner alert), `:74` (`languages` row), `:78-83` (script), `:187` (Risk 8), `:189` (Risk 10); `p6-f09-03…md:8` (modules), AC5 `:62-67`, Why, Files to load (map rows, ADR 0008, KI f12); `p6-f09-04…md:79`, `p6-f09-05…md:72` (no wording); script output: 0 app pairs, 05 and 06 share no module |
| 2-8 (Medium) | Not reworked (lean review) | Appended word for word to `known-issues-f09.md` §p5-05-plan-f09-payments round 1, tagged `billing`, `catalog`, `orders`, `notifications`, `account-closure`, with an INDEX line repeating them; accounted in the plan | `specs/features/known-issues-f09.md:12, :171`; `plans/feature-09-payments.md:164`; `known-issues-rule.sh` exit 0 |
| 9 (Low): Risk 12's stale id | Yes | Risk 12 reads `p6-f01-07` | `plans/feature-09-payments.md:191` |
| 10 (Low): D1 under "all asked" | Yes | The line now says Q1-Q11 were asked, Q12-Q16 and D1 delegated; the file stays at 300 lines | `specs/features/feature-09-payments.md:243` |

Outside this card's modules, on the coordinator's word: `specs/features/known-issues-f09.md` (the round-1 findings).

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28; `orchestrator.md` §Cost discipline). Author: `planner`, Opus 5.5 at `high`. A payment plan is still paper: `high`. Its payment and refund **code** cards are reviewed at Opus 5.5 `xhigh`.
- Round 1: FAIL, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 at `high`)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | plans/feature-09-payments.md:61, :185 (Risk 8), :187 (Risk 10); board/todo/p6-f09-03-refund-decided-and-issued.md:9, :56; p6-f09-04…:9, :49, :54; p6-f09-05…:9, :50 | The owner alert (an email "written to the local log") is required on three xhigh money cards, but the plan gives it no route that fits the map. Sending email means calling `messaging.send` with a `kind` whose words live in `languages` (map rows `messaging` and `languages`; A2). `billing`'s Allowed-calls row does not list `messaging` (module-map.md:80). None of 03, 04 or 05 declares `languages`. Risk 10's list of map edits leaves out both the call and the "owner's address setting", which no module owns. Also, no `p6-f01` card is upstream of 03, so `accounts.isAdmin` or an owner user cannot be the address either. | The implementer of 03 AC4 can only (a) import `messaging` from `billing`, which breaks the map, or (b) add an alert kind to `languages`, a module 03 does not declare. The xhigh `reviewer-code` fails either one under DoD "diff touches only the modules the card declared" or "interfaces match the module map", so a round is spent on the first refund card. If 05 adds its own wording for its 24-hour `closing` alert, it edits `languages` in the same phase as 06, which holds `languages`. That is a collision the script cannot see. |
| 2 | Medium | plans/feature-09-payments.md:117; board/todo/p6-f09-06-public-prices.md:44, Files to load | `specs/features/known-issues-f03.md` §6 (`p5-02…f1-image-count-per-chapter` round 1, tagged `catalog`, a module this plan schedules) is not in the accounting: it is neither loaded nor skipped. It landed at 06:59, 3 minutes before ecd082d. Its finding 3 applies to card 06: a book holds max(T, 1 + chapters) images, not T. | Card 06 AC1 shows "image count" from `catalog.tier`, which is T = 5 for Basic. A visitor reads "5 images", and a 7-chapter Basic book gets 8 (`p6-f02-06` AC2). This is the stale "holds T" claim the finding warns about, now on a public page. |
| 3 | Medium | board/todo/p6-f09-11-pay-and-refund-e2e.md:53 | AC5's N4 count accepts `delivered`. In `billing`, `delivered` means claimed (deletion-payments.md:89), not that the book arrived. | A failed order whose refund was never decided keeps its payment `delivered` and passes AC5. For example, f02-15 mishandles `JobEnded.reason: 'deadline'` while AC3 only forces `attempts-failed`. The run then "shows" N4 while money is kept for an undelivered book. |
| 4 | Medium | plans/feature-09-payments.md:96 (AC20 row); p6-f02-11 AC4; p6-f09-10 AC3 | AC20's clause "with the reason where the payment's answer gives one" is carried only for a pending payment that fails (10 AC3). A payment declined or failed straight on the pay screen goes to f02-11 AC4 and f02 AC28, which do not mention a reason. | A card declined by the bank on B05 shows a generic failure. Every card's reviewer passes it, and f09 AC20 is unmet at launch. |
| 5 | Medium | board/todo/p6-f09-02-duplicate-and-pending-tests.md:9, :51 (AC4), :46 (AC1) | 02 can be claimed once f02-11 is done, but `notifications` (`notices`, `p6-f03-09`) is not upstream of it. AC4 reads notices "from … the in-app list by key". | The test-writer's import of `notifications` fails, which contradicts AC1 ("not an import error"). Otherwise they guess its shape, and 09 and 10 then cannot pass the tests unchanged. This is the same class as f02 KI §4 finding 5. |
| 6 | Medium | board/todo/p6-f09-07-receipt.md:43 (AC1), Files to load | 07 stores the book's `topic` in `billing_payments` (`pay`'s `item`). account-deletion.md:40 keeps that table after erasure, with only "the link to orders and books and the user's contact removed". 07 does not load that row or map rule 8. | When account deletion is built from that row, the topic is neither a link nor a contact, so it is kept. A deleted user's book topic, perhaps a sensitive one, stays in the payments table indefinitely. |
| 7 | Medium | board/todo/p6-f09-03-refund-decided-and-issued.md:50 (AC3); p6-f09-04 AC3/AC4 | Issuing step 2's "so does a full refund by any other refund" (for example the owner's full refund in the dashboard) is in no card's criterion. 03 sends only on a `captured` payment, and 04 stops only on a part refund. | The owner fully refunds P in the dashboard. Each entry reads P as `refunded`, sends nothing and records nothing. The row stays `owed`, the sweep re-enqueues it every 10 minutes, and it alerts at 24 hours. P never ends `refunded`, and 11 AC5 would count it `refund-owed` with no `stopped` row. |
| 8 | Medium | module-map.md:46 (`billing` row: a second payment on the same provider order is recorded, never refunded by `billing`, user told with the bank's time, f09 AC22); plans/feature-09-payments.md:98 | The case of a duplicate on the same provider order (Razorpay `auto-refunded`) is carried by no card. It is also not listed as later with the switch-in card (Risk 2). 09 covers only other provider orders. | Once Razorpay is switched in, such a capture goes through the normal `PaymentConfirmed`, then `refundUnclaimed`, then `refund` path. The read-first design stops a double payout, but the user gets no AC22 notice from the provider's own refund, and the row sits `owed` (finding 7). |
| 9 | Low | plans/feature-09-payments.md:189 (Risk 12) | The text still says "04 on `f03-15` by id only". Since 690bfe1, 04 depends on `p6-f01-07`. | A reader re-checking the order follows the wrong id. |
| 10 | Low | specs/features/feature-09-payments.md:243 | "All asked of the owner on 2026-12-22 by this card's session; all answered" now sits above D1, which was delegated, not asked. The next line does say so. | A reader at sign-off takes D1 for an answer the owner gave. |

Notes: Checked card, plan, 11 cards, feature diff (inside modules, D1 weighed in Risk 3, 300 lines), module-map, provider-calls, deletion-payments §handoff, account-deletion, f02/f03/f01 cards. find 18 lists, known-issues-rule.sh exit 0; f09, spec, f02, f12, adr §3-§5, arch §1-§8 accounted; skipping f01, f04-f08, f10, f11 accepted. Exclusivity over 80 open cards (parent/child shared): 0 app pairs after 3e53797, no cycles/missing deps; 14 factory/planning pairs per Risk 13. Every route/subscription/worker card declares src/app; 05 and 09 rightly do not. Money design: idempotency (provider key, receipts read first, compare-and-set) and arch KI §1 f2, §2 f1, §8 f3 carried by 03-05; every money card xhigh with Sonnet high author; 06/11 exemptions justified; G6 carried; Risk 9 (a) sound. Not verifiable: whether the coordinator applies Risk 10's map rows before 03, 04, 06, 07 are claimed; whether p5-07's round-1 fix keeps p6-f01-07's id.
````

- Round 2: PASS, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 at `high`)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 11 | Medium | plans/feature-09-payments.md:189 (Risk 10), :187 (Risk 8); board/todo/p6-f09-03-refund-decided-and-issued.md:62 (AC5), Files to load (module-map row "with Risk 10's `messaging`") | The new `billing` → `messaging` edge exists only as a coordinator request in Risk 10. No card or `depends_on` stops 03 from being claimed before `module-map.md` §Allowed calls lists it. 03 becomes claimable as soon as `p6-f09-01` and `p6-f02-14` are done. `reviewer-code` loads `module-map.md` and the card, not the plan (reviewer-code.md "What you load"). | If the map is not yet edited when 03 is reviewed, an xhigh `reviewer-code` sees `billing` importing `messaging`, which module-map.md:80 does not allow, and fails DoD "interfaces match the module map". That spends a round on the first refund card, the same failure round-1 High 1 named. Recoverable: the coordinator applies the row. f03's Risk 12 edge (`generation` → `layout`) relies on the same ungated mechanism. |
| 12 | Medium | p6-f09-03…md:62-65 (AC5 key `alert:<provider key>:<reason>`); plans/feature-09-payments.md:61; provider-calls.md:93, :152-153; p6-f09-04…md:53-54 (AC4) | The alert key is built from the provider key `rf-<paymentId>-<attempt>`, which changes with every attempt. So "one email per key" does not give the once-per-row the cards require ("a row `owed` for 24 hours alerts once", "alerted at once" for `owner-fix`). | An `owner-fix` row is resent every 10 minutes for 7 days, each time with the next attempt (provider-calls.md:152). If the alert relies on the key, as AC5's wording "so the local log holds one email per key" invites, the owner gets an email at each resend, up to about 1,000. A row `owed` past 24 hours whose refund then fails moves to the next attempt and sends the 24-hour alert again. The key's prefix is unchanged from round 1 (only kind became reason), but AC5 now writes it into a card criterion. |
| 13 | Medium | p6-f09-03…md:63 (AC5 "refused at start-up when unset"); contrast p6-f01-03-owner-is-admin.md:48 (AC3 "in any mode but local") | `OWNER_ALERT_EMAIL` is refused at start-up in every mode, local and the test runner included. No local or test value is named, and 03 declares neither `package.json` nor any `tests/` path. Earlier suites start the worker entry: `p6-f02-07` AC5, `p6-f03-09` AC3, `p6-f03-12` AC5. Before 03 they are unaffected, because nothing reads the setting yet. | In 03's own full-suite run, those worker-entry suites fail on the new refusal. The only ways to fix them are to edit other cards' test files (outside 03's modules, a DoD failure), to quietly skip the refusal under test (against AC5), or to set a default in a file 03 does not own. Later, `p6-f03-16`'s e2e start-up from `.env.local` refuses until someone adds the setting. The IMAGE_PROVIDER refusal (`p6-f03-03` AC4) set the precedent, so this costs a round at most. |
| 14 | Medium | board/todo/p6-f09-03…md, -04…, -05… Files to load; specs/features/known-issues-f09.md:171-189 (new section, tagged `billing`) | The fix filed findings 2-10 as a section tagged `billing`. The `billing` cards 03, 04 and 05 do not load `known-issues-f09.md` at all. Finding 7 is about 03's AC3. | 03's implementer and reviewer never see finding 7. A full refund the owner makes in the dashboard leaves the row `owed`, re-swept every 10 minutes and alerted at 24 hours, and nobody on the card knows this is a recorded issue. |
| 15 | Low | plans/feature-09-payments.md:61 (params `{reason, paymentId, providerPaymentId, rowState}`); provider-calls.md:61; p6-f09-04…md:55-56 | The "close note found" alert must carry "the note's close time" (provider-calls.md:61). The fixed params have no time. 03 writes the words, and 04 may not edit `languages`. | If 03 copies the plan's params, 04's alert cannot show the close time without editing `languages`, which its Out of scope forbids. |

Notes: Round-1 High 1 fixed. billing (rank 4) → messaging (rank 1) points down; messaging calls only languages, jobs, db (rank 0): no cycle. Address owned by billing's config. 03 declares languages and adds every reason's words; 04/05 add none; 05 no longer collides with 06. Exclusivity at HEAD c257ff2 over 81 open cards (parent/child shared, incl. .f2 and p5-07's fix cards): 0 app pairs, no cycle, no missing dep; 18 planning/factory pairs. On languages, 03 is ordered against every other open card; 03 reaches p6-f03-09 (creates messaging). known-issues-rule.sh exit 0; find 18 lists; any-tool.sh exit 0. Plan 193 lines, feature 300, 03 has 5 criteria. Risk 8 weighs (a)-(d), owner-delegated. Not verified: when the coordinator applies Risk 10's map rows (no gate; finding 11); whether p5-07's fix cards change p6-f01-* dependencies.
````

Closure: Passed. Findings 11-15 to `specs/features/known-issues-f09.md`.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: seeded by the Phase 5 coordinator after the Phase 4 gate (HANDOFF §Next action). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: planned in checkout `knowledge-repo-p4-06` (cloned fresh: it did not exist). `plans/feature-09-payments.md` and 11 cards `p6-f09-01` to `-11`;
  `feature-09-payments.md` gains D1 (pending ends by the provider's answer, owner-delegated 2026-12-28: recommended
  option), G6's line, and in-place fixes for known-issues m7, f1.m1, f1.m2. **`billing.refund` is
  `p6-f09-03-refund-decided-and-issued`**. For the coordinator (plan Risk 10): in `p6-f02-15` replace
  `p5-05-plan-f09-payments` with `p6-f09-03-refund-decided-and-issued`; add this plan's §Billing interface to
  `p6-f02-13`'s Files to load (after `p5-02…f2`, which edits it); module-map rows (`billing`: `payment`, `pay`'s `item`,
  `resolveRefund`'s arguments, `payments({refundRows})`, screens; `jobs.schedule`; `catalog.prices()`; Gaps: the
  notes PATCH and read); G6's default in SPEC F1 step 3, F11, feature-01 AC3, AC4, §States, feature-11 AC11;
  `specs/INDEX.md` row 09 (297 → 300 lines); SIGN-OFF's delegated list (f09 D1, plan Risks 2-5, 8); project INDEX row
  9's status; seed the Razorpay switch-in card (Risk 2) and later credits and plan planning cards (Risk 11); order
  `p5-07`'s, `p5-08`'s and `p5-09`'s cards on `src/app`, `languages`, `orders`, `billing` against 04-10 (Risk 9).
  Next: `reviewer-plan`, Opus 5.5 at `high`.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: after the rebase onto `p5-07`'s plan (`7ccda082`): `p6-f09-04` now depends on `p6-f01-07-refusals-and-sign-out` instead of `p6-f03-15`, so 04-10 follow the f01 chain on `src/app`, `languages`, `orders` (plan Risk 9, option (a); the coordinator may choose (b)); script over 80 open cards: 0 app pairs with Risk 1's swap. Still for the coordinator: order `p5-08`'s and `p5-09`'s cards against 04-10. `plans/INDEX.md` row is 4 (p5-07 took 3).
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). plan and 11 cards p6-f09-01..11; billing.refund is p6-f09-03; coordinator edits in plan Risk 10
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to in-progress/. round 1 FAIL: fix High 1
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: round 1 FAIL (High 1). Fixed High 1: the owner alert goes `billing` → `messaging.send`, address from `billing`'s config `OWNER_ALERT_EMAIL`, words in `languages` added by `p6-f09-03` (which now declares `languages`); map edits in plan Risk 10. Mediums 2-8 and Lows 9-10 filed in `known-issues-f09.md`; Lows 9-10 fixed. Next: `reviewer-plan` round 2.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 2). round 1 fix: High 1 owner alert route (billing -> messaging, OWNER_ALERT_EMAIL, words by p6-f09-03)
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: round 2 PASS (fresh `reviewer-plan`, Opus 5.5 high). Verdict pasted; findings 11-15 filed in `specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 2 (Modules: `billing`, `languages`, `app`; INDEX line 5), not fixed. On the coordinator's word, `p6-f09-03` to `-10` now load that list's two p5-05 sections (finding 14's loading); 01, 02, 11 schedule only `tests/` paths, no tagged module, and keep their rows. `known-issues-rule.sh` exit 0.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to done/. Passed: round 2 VERDICT: PASS
