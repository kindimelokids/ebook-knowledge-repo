---
id: p6-f02-15-failed-order-refund
title: "A failed order is refunded at once, and its page shows the full record beside what was refunded"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app, ebook-app/src/modules/languages, ebook-app/src/modules/orders, ebook-app/test/orders-failed-refund.test.ts, ebook-app/test/orders-draft.test.ts, ebook-app/test/orders-form.test.ts, ebook-app/test/order-form-app.test.ts, ebook-app/test/languages.test.ts, ebook-app/test/helpers/conditionals.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: [p6-f02-13-deadline-tests, p6-f02-14-deadlines-and-delay-notice, p6-f09-03-refund-decided-and-issued]
milestone: M3
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f02-15-failed-order-refund — A failed order is refunded at once; its page shows the record beside the refund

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

When every attempt has failed, or 24 hours have passed, the per-book payment is refunded at once with no action from
the user, who is told, with how long their bank may take. The failed order's page shows the full order record beside
what was refunded (owner 2026-12-24, f02 AC29 with f03 AC17). `orders` decides; `billing.refund` records the intent
and makes the provider call after the commit (provider-calls.md).

## Why these dependencies

`p6-f02-13-deadline-tests` (the failing tests), `p6-f02-14-deadlines-and-delay-notice` (the order's job and its
events; the same modules). **`p5-05-plan-f09-payments` is an interim gate** (plan Risk 4): this card needs
`billing.refund`, which feature 09's plan cuts. The coordinator replaces it with that card's id. If it is not in
`done/` when you claim this card, release it: never build `billing.refund` here.

## Acceptance criteria

- [ ] AC1 — Given `p6-f02-13`'s tests for this card, when it ends, then each passes, unchanged.
- [ ] AC2 — Given its own job's `JobEnded` (reason `attempts-failed`, `deadline` or `stopped`), when it arrives, then in one
  `db.tx` `orders` marks the order failed and calls `billing.refund(paymentId)` once; no provider call runs in that
  `db.tx` (provider-calls.md §The rule); a redelivered `JobEnded` does nothing; nothing a later step adds to that `db.tx`
  (`p6-f03-15`'s `dropUnmade`) may roll the refund back (feature-03 plan Risk 3; SPEC F3; N4).
- [ ] AC3 — Given the refund decided, when the transaction commits, then the user is told by email (the local log) and
  in the app that the book could not be made, that the refund is issued, and how long their bank may take as the
  provider publishes it, with a link to the order's page (SPEC F3 failure modes; feature-03 D5).
- [ ] AC4 — Given a failed order, when its owner opens it, then the page (A10 `#s-fatal`) shows the full record of
  `p6-f02-12` beside what was refunded: amount, currency, state (owed, pending, refunded) from `billing`, and when
  (owner 2026-12-24).
- [ ] AC5 — Given English or Hindi and a 360 px window, when the failed order's page and the notice show, then their
  words come from `languages` and the phone view has no sideways scroll, as `p6-f02-01` AC5.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table, §Risks row 4 | the interim gate |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface, §Risks row 3 | the exact `generation` calls and event payloads, `JobEnded.reason`; one decider |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Open questions (D5) | the notice links to the order's page |
| `projects/ebook-generator/specs/SPEC.md` §F3 (failure modes), §Non-functional requirements (N4) | the behaviour |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC29) | the record shown beside the refund |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `orders`, `billing`), §Allowed calls (`orders` row), §Rules every module keeps (9) | `refund` decides only, inside the caller's tx |
| `projects/ebook-generator/architecture/provider-calls.md` §The rule, §Refunds: the billing.refunds queue | how the refund leaves the tx |
| `projects/ebook-generator/architecture/cost-model.md` §Refunds and failed books | the case |
| `projects/ebook-generator/design/app/direction-2/a10-order-progress.html` (`#s-fatal`) | the failed order's page |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); no entry is this card's criterion, each is accounted in the plan |

Known-issues lists by the rule for `orders`, `languages`, `app` (re-run 2026-12-29): `known-issues-f12.md` above; no section of any other list is tagged with them. The
refund machinery's findings (`architecture/known-issues-architecture.md` §1, §2, §8) are `p5-05`'s cards'.

## Out of scope

- `billing.refund`, its queue, the sweep and the owner's close → feature 09's plan (`p5-05`).
- Credits returned for a credit-paid order → later (credits).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund code). Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed. `depends_on` holds the interim gate `p5-05-plan-f09-payments` until the coordinator substitutes the real card id (plan Risk 4).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: edited by `p5-02-plan-f03-generation` for the coordinator (its round 1, finding 3; plan Risks 2, 12): AC2 names `JobEnded.reason`; AC3 links to the order's page (D5); loads §Generation interface.
- 2026-12-29 coordinator: interim gate swapped per plan Risk 4: `p5-05-plan-f09-payments` -> `p6-f09-03-refund-decided-and-issued` (creates `billing.refund`; plan `plans/feature-09-payments.md`). The interim-gate note above is now historical.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f2-fence-decides-outcome`: AC2: nothing added to the refund `db.tx` may roll it back (plan Risk 3).
- 2026-12-29 coordinator edit 2026-12-29 (m1 round 2 finding 3): `ebook-app/test` appended to `modules:`. A card that adds a conditional that draws words must add it to `KNOWN` in `ebook-app/test/helpers/conditionals.ts` (and sometimes extend `test/helpers/explore.ts`), or the suite stays red. This serialises it with the other screen cards until `p6-f02-01-order-form.m2-gathered` moves `KNOWN` into the modules; that card removes this entry.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). The new test file is named `ebook-app/test/orders-failed-refund.test.ts`. The shared helpers `test/helpers/conditionals.ts`, `explore.ts`, `rendered.ts` and `test/rendered-words.test.ts` stay named (the coordinator's note above: `KNOWN` and the drive); the module's existing test files are named because this card already holds that module. A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
