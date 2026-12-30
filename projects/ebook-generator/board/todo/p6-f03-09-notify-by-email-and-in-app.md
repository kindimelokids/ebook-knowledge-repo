---
id: p6-f03-09-notify-by-email-and-in-app
title: "Tell a user something by email (to the local log) and in the app, once per key"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/composition.ts, ebook-app/src/worker, ebook-app/src/modules/notifications, ebook-app/src/modules/messaging, ebook-app/src/modules/accounts]
depends_on: [p6-f02-11-pay-accepts-order]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f03-09-notify-by-email-and-in-app — Tell a user something by email and in the app, once per key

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

`notifications.notify(userId, kind, params, {key})` keeps an in-app notice and hands an email to `messaging.send`, worded by `languages` in the user's app language, so the delay, ready and "could not be made" notices (`p6-f02-14`, `p6-f02-15`, `p6-f03-14`) can be sent. It creates `notifications` and `messaging` (email to a local log, HANDOFF §Decisions 2026-12-28; texts later) and adds `profile(userId)` to `p6-f02-01`'s `accounts` stand-in; the `messaging.send` queue is registered in the worker entry (`src/app`).

## Why these dependencies

`p6-f02-11-pay-accepts-order` is the card before this one on `src/app/composition.ts` and `src/worker` (it makes the worker entry); `p6-f02-14`, which needs this card (plan Risk 1), comes after it. `p6-f02-12` no longer comes first (README §Edge list, ADR 0013): the two shared only `src/app`, and `p6-f02-12` now holds `src/app/orders`, which this card does not. `p6-f02-01`, which made `accounts`, is done.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/composition.ts`. Where a sentence above says `src/app`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f02-11-pay-accepts-order` (`src/app/composition.ts`, `src/worker`).

## Acceptance criteria

- [ ] AC1 — Given a user and a kind, when `notify(userId, kind, params, {key})` runs, then one in-app notice is kept and one email is written to the local log in the user's app language, both within 1 minute (feature-03 Q8); the same key again writes and sends nothing (a redelivered event).
- [ ] AC2 — Given `p6-f02-01`'s local stand-in user, when `notify` runs, then the contact and language come from `accounts.profile(userId)` read at that moment, and nothing is written or sent for a user `accounts.isErasing` reports (map row `notifications`; the stand-in answers false).
- [ ] AC3 — Given `messaging.send`, then it is a `jobs` queue with ADR 0002's settings (1,000 tries, 60 s backoff to 540 s, an entry dropped 3 days from its first try), registered in the worker entry (`src/worker/index.ts`); the local-log adapter writes kind, language, recipient and words to a git-ignored file, and the entry's payload, which holds the address, is gone once it ends (ADR 0002 Decision 3).
- [ ] AC4 — Given a kind, then the email's words come from `languages.t(kind, lang, params)`, English or Hindi; this card adds no wording, and a kind with none fails loudly in a test, never sending an empty email (map §Boundary test).
- [ ] AC5 — Given a notice sent, then `notifications_sent` keeps its kind and time and no address, and `notices(userId)` and `markRead` return and mark the user's notices (the list screen is `p6-f03-14`'s).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-03-generation.md` §Phase table, §Risks row 1 | why it sits before `p6-f02-14` |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `notifications`, `messaging`, `accounts`), §Allowed calls | interfaces |
| `projects/ebook-generator/adr/0008-email-and-sms.md` §Decision | the messaging port |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Queues, capacity and the scheduler (row `messaging.send`), §The core-first slice, traced (step 6) | the queue and keyed sends |
| `projects/ebook-generator/board/done/p6-f02-01-order-form.md` §Acceptance criteria | the stand-in user and its language |
| `projects/ebook-generator/specs/features/known-issues-f03.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0002 fix card .f1-retention-sweep, round 1, findings 1-6 | by the rule (`messaging`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f01.md` whole | by the rule (its header names `accounts`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `notifications`, `accounts`, `app`); accounted in the plan |

Known-issues lists by the rule for `notifications`, `messaging`, `accounts`, `app` (re-run 2026-12-29): the three above.

## Out of scope

- Text messages, pools, `Sent`/`Dropped`, `messaging.signin` → `p5-07` and feature 09.
- Each notice's words → the card that sends it. The notices screen → `p6-f03-14`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f02-01`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `p5-generation-interface-decisions` round 1 finding 1; coordinator decision D1 of 2026-12-30, owner-delegated): the worker entry is `ebook-app/src/worker/index.ts` (map row `app`), not in `src/app`; this card registers the `messaging.send` queue there, so `ebook-app/src/worker` is added to `modules:`; AC3 names the path. No criterion's behaviour changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5; ADR 0011 and ADR 0013 accepted): modules: `src/app` → `src/app/composition.ts`. depends_on: − `p6-f02-12-order-record`, + `p6-f02-11-pay-accepts-order` (README §Edge list, ADR 0013). Why gains the entry behind each edge. No criterion changed.
