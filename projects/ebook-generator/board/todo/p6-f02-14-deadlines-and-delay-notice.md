---
id: p6-f02-14-deadlines-and-delay-notice
title: "An accepted order starts its making with its deadlines, and a late one tells the user it is delayed"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/composition.ts, ebook-app/src/modules/languages/catalogue/f02, ebook-app/src/modules/orders, ebook-app/src/worker, ebook-app/test/orders-deadlines.test.ts, ebook-app/test/orders-draft.test.ts, ebook-app/test/orders-form.test.ts, ebook-app/test/order-form-app.test.ts, ebook-app/test/languages.test.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: [p6-f02-12-order-record, p6-f02-13-deadline-tests, p6-f03-12-attempts-to-the-callers-policy, p6-languages-catalogue-per-feature]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f02-14-deadlines-and-delay-notice — An accepted order starts with its deadlines; a late one sends the delay notice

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

When an order is accepted, its book's making starts with no step asked of the user, under `orders`' policy: 4
attempts, late at 30 minutes, ended at 24 hours (SPEC F3). If the book is not made by 30 minutes, the user is told,
by email (the local log) and in the app, that it is delayed and will arrive or be refunded within 24 hours. A made
book marks the order delivered. It wires `orders`' subscriptions to `generation`'s events in the worker entry
(`src/worker/index.ts`: the map's "the higher one subscribes (`app` wires it)"). Because AC2 runs inside the `PaymentConfirmed`
handler's transaction (`billing.claim` and the acceptance), this is payment-path code, reviewed as such.

## Why these dependencies

`p6-f02-12-order-record` (the same modules), `p6-f02-13-deadline-tests` (the failing tests).
`p6-f03-12-attempts-to-the-callers-policy` (the coordinator swapped it in for the interim gate `p5-02-plan-f03-generation`
in 359e38e; feature-03 plan Risk 1): `generation.start` and its events, and through its chain `p6-f03-09`
(`notifications.notify`) and `p6-f03-02` (`library.createBook`). `p6-f02-12` reaches `p6-f02-06`, whose `catalog.tier`
gives the job's image count. Never build those modules here.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/composition.ts`; `languages` is now `catalogue/f02`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f02-12-order-record` (`languages/catalogue/f02`, `orders` and 8 shared test files); `p6-f02-13-deadline-tests` (no shared entry: the need above); `p6-f03-12-attempts-to-the-callers-policy` (`src/app/composition.ts`, `src/worker`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given `p6-f02-13`'s tests for this card, when it ends, then each passes, unchanged.
- [ ] AC2 — Given `p6-f02-11`'s handler accepting an order, when it accepts, then in that same `db.tx` `orders` calls
  `library.createBook` and `generation.start(jobSpec, {maxAttempts: 4, lateAt: +30 min, endAt: +24 h})` (`lateAt`, `endAt` as `Date` objects), `jobSpec` as
  feature-03 plan §Generation interface with `imageCount` the tier's count T and `chapterCap` its cap K from `catalog.tier` (`p6-f02-06` AC2), passed as read
  (a book of at most K chapters gets max(T, 1 + chapters) pictures, raised by the attempt, feature-03 plan Risk 18), the three policy
  values held in `orders` only (f02 AC26, "the making starts"; map §Boundary test); a case book's `profile.caseHeadingSet` is `medical` exactly when the topic check found medical, else `general` (feature-05 AC13, D6; book-schema).
- [ ] AC3 — Given its own job's `JobLate`, when it arrives, then `orders` sends one delay notice through
  `notifications.notify(userId, kind, params, {key})`, by email to the local log and in the app, saying the book
  will arrive or be refunded within 24 hours (SPEC F3); a redelivered `JobLate`, or one arriving after the order
  ended, sends nothing (feature-03 D3).
- [ ] AC4 — Given its own job's `JobSucceeded`, when it arrives, then the order is marked delivered, once, and no delay
  notice follows it.
- [ ] AC5 — Given a `JobLate`, `JobSucceeded` or `JobEnded` of a job `orders` does not own (`edits`, `fixes`), when it
  arrives, then `orders` does nothing; the subscriptions are registered in the worker entry (`src/worker/index.ts`), and the
  notice's words, English and Hindi, come from `languages`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table, §Risks rows 4, 5 | who cuts the ready notice |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface | the exact `generation` calls and event payloads, `jobSpec` |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Open questions (D3) | no delay notice after the order ended |
| `projects/ebook-generator/specs/SPEC.md` §F3 (failure modes), §Non-functional requirements (N2, N4) | the behaviour |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC26) | the making starts with no step |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `orders`, `generation`, `notifications`, `library`, `catalog`), §Allowed calls (`orders` row), §Boundary test, §Rules every module keeps (9) | interfaces and the one `db.tx` |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §The core-first slice, traced (steps 4-6) | timers are rows; keyed sends |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); no entry is this card's criterion, each is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10 | finding 7: a case book's `profile.caseHeadingSet` (plan `feature-05-book-types.md` Risk 7) |

Known-issues lists by the rule for `orders`, `languages`, `app` (re-run 2026-12-29): `known-issues-f12.md` above; no section of any other list is tagged with them.

## Out of scope

- The ready notice, the progress page, the attempts themselves → feature 03's plan (`p5-02`).
- The refund of a failed order → `p6-f02-15`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (payment-path code: AC2 runs inside the `PaymentConfirmed`
  handler's transaction). Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed. `depends_on` holds the interim gate `p5-02-plan-f03-generation` until the coordinator substitutes the real card ids (plan Risk 4).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: round 1 of `p5-01` fixed: `ebook-app/src/app` added to `modules` (finding 1); review at Opus 5.5 `xhigh`, author Sonnet 5.5 `high` as payment-path code (finding 6, under `p5-01` AC5).
- 2026-12-29 coordinator: interim gate swapped per plan Risk 4: `p5-02-plan-f03-generation` -> `p6-f03-12-attempts-to-the-callers-policy` (creates `generation.start` and its events; its chain reaches `notifications.notify` p6-f03-09, `library.createBook` p6-f03-02 and p6-f03-04 on `languages`). The interim-gate note above is now historical.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: edited by `p5-02-plan-f03-generation` for the coordinator (its round 1, finding 3; plan Risks 2, 12): §Why for the 359e38e swap; AC2 `jobSpec` and its image count; AC3 folds D3; loads §Generation interface.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f1-image-count-per-chapter`: AC2 passes the tier's T as read (plan Risk 18 (c)); loads the map's `catalog` row (known-issues-f03 §p5-02 round 2, finding 7).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f1-image-count-per-chapter` round 1 fix: AC2 passes `chapterCap` K with T (plan Risk 18 (e)).
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: coordinator-delegated loading edit after `p5-04-plan-f05-book-types` round 1: Files to load gains `known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10 (finding 7). No criterion changed.
- 2026-12-29 p5-10-pre-build-coordinator-edits: AC2 gains `profile.caseHeadingSet` in the exact words `plans/feature-05-book-types.md` Risk 7 gives (known-issues-f05 §p5-04 round 1 finding 7). No other criterion changed.
- 2026-12-29 coordinator: coordinator edit 2026-12-29 (p6-f02-map-sync round 1): the module map changed what this card builds or calls; see `architecture/known-issues-architecture.md` §p6-f02-map-sync row 14: `app` keeps the wiring, as `generation.on(eventName, orders.on<Event>)` in the worker entry; `orders` exports one handler per event. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). The new test file is named `ebook-app/test/orders-deadlines.test.ts`. The shared helpers `test/helpers/conditionals.ts`, `explore.ts`, `rendered.ts` and `test/rendered-words.test.ts` stay named (the coordinator's note above: `KNOWN` and the drive); the module's existing test files are named because this card already holds that module. A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `p5-generation-interface-decisions`, coordinator decision D1 of 2026-12-30, owner-delegated; `p6-f03-08` round 1 finding 4): AC5 and the Goal name the worker entry as `src/worker/index.ts`, not `src/app`; `ebook-app/src/worker` added to `modules:`. AC2's `lateAt` and `endAt` are `Date` objects (D2, plan §Generation interface). No other criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `p5-generation-interface-decisions` round 1 Low 7): the line above said AC2 states `Date`, but AC2's text was unchanged; AC2 now says it.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/composition.ts`; `catalogue/f02`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb (implementer, `p6-f02-01-order-form.m2-gathered` AC5): the list of conditionals that draw words moved out of `test/helpers/conditionals.ts` into a list each module owns: `src/modules/<m>/conditionals.known.ts`, and for `src/app` one `src/app/<route>/conditionals.known.ts` in each route folder that has one (never at `src/app`'s root). A conditional this card adds goes in the list of the module or route folder it is in, which this card already holds. `ebook-app/test/helpers/conditionals.ts` is off `modules:`, and the coordinator's 2026-12-29 line (m1 round 2 finding 3) is removed, as that AC asks. `explore.ts`, `rendered.ts` and `rendered-words.test.ts` stay: the drive, the seeded orders and the sample addresses of a new route are still edited there. No criterion changed.
