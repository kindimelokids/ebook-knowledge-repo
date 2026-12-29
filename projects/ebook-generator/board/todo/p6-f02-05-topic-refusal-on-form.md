---
id: p6-f02-05-topic-refusal-on-form
title: "See a refused topic refused on the form, with the reason and the public list"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app, ebook-app/src/modules/languages, ebook-app/src/modules/orders, ebook-app/test]
depends_on: [p6-f02-01-order-form.f1-no-word-outside-t, p6-f02-02-topic-check]
repo: ebook-app
claimed_by: 
claimed_at: 
branch: card/p6-f02-05-topic-refusal-on-form
created: 2026-12-29
---

# p6-f02-05-topic-refusal-on-form — See a refused topic refused on the form, with the reason and the public list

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

When the user asks to go on from the form, the topic check runs first: a refused topic is stopped with its reason and
a link to the public refused-topics list, a check that cannot run is reported with "try again", and a clear or
sensitive topic goes on with its result kept on the order's draft (`orders.draft`, the first `orders_` table).
Anyone, signed in or not, can read the refused-topics list.

## Why these dependencies

`p6-f02-01-order-form` (the form, and the same modules), `p6-f02-02-topic-check` (`checkTopic` and `db`).

## Acceptance criteria

- [ ] AC1 — Given a topic `checkTopic` refuses, when the user asks to go on to the price, then the form shows the reason
  and a link to the refused-topics list (A07 `#s-recov`), the order does not go on, and nothing is generated or
  charged (f02 AC10).
- [ ] AC2 — Given `checkTopic` answers `unavailable`, when the user asks to go on, then they are told the check could
  not run and may try again, every field stays as entered, and the order does not go on (f02 AC10a).
- [ ] AC3 — Given a visitor or a user, when they open the refused-topics page, then it lists every category
  `content-policy` holds, in the app language, without signing in (SPEC §Users and roles).
- [ ] AC4 — Given a clear or a sensitive topic, when the user goes on, then the order's draft is stored by
  `orders.draft` with the form and the check's result (clear, or the kind), for `p6-f02-09` and `p6-f02-10`.
- [ ] AC5 — Given English or Hindi and a 360 px window, when these messages show, then their words come from
  `languages` and the phone view has no sideways scroll, as `p6-f02-01` AC5.
- [ ] AC6 — *(coordinator edit 2026-12-29, m1 round 2 finding 4)* Under `npm test` (the rendered drive) and `APP_MODE=local`, `ai-text` uses its fake adapter unless a real-call test opts in explicitly; `npm test` makes no paid call even when a key is present. A test proves it.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table | where this card sits |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC10, AC10a), §States and edge cases | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `orders`, `content-policy`, `app`), §Allowed calls (`orders` row), §Rules every module keeps (2, 8) | boundaries; a new table's deletion row |
| `projects/ebook-generator/architecture/account-deletion.md` §What every owned item becomes (the `orders` rows) | rule 8 for `orders_orders` |
| `projects/ebook-generator/design/app/direction-2/a07-order-form.html` (`#s-recov`) | the refusal on the form |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); no entry is this card's criterion, each is accounted in the plan |

Known-issues lists by the rule for `orders`, `languages`, `app` (re-run 2026-12-29): `known-issues-f12.md` above; no section of any other list is tagged with them.

## Out of scope

- Missing fields and page ranges → `p6-f02-08`; the sensitive tick → `p6-f02-10`; the topic check before a preview →
  the later previews plan.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: `depends_on` now names `p6-f02-01-order-form.f1-no-word-outside-t`, the open card of the split chain, in place of the closed `p6-f02-01-order-form` (split-code-cards.md §The held scope step 2). No criterion changed.
- 2026-12-29 coordinator edit 2026-12-29 (m1 round 2 finding 3): `ebook-app/test` appended to `modules:`. A card that adds a conditional that draws words must add it to `KNOWN` in `ebook-app/test/helpers/conditionals.ts` (and sometimes extend `test/helpers/explore.ts`), or the suite stays red. This serialises it with the other screen cards until `p6-f02-01-order-form.m2-gathered` moves `KNOWN` into the modules; that card removes this entry.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (note from `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key`, AC6): the pay suite builds `orders` with `createOrders({now, catalog, accounts, billing, contentPolicy})`, `contentPolicy` being a `createContentPolicy({ai, now})` over `ai-text`'s fake adapter, and relies on `orders.draft` running `checkTopic` and keeping its outcome. The map names no such argument (its `...`). Take the name `contentPolicy`, or amend `tests/f02-pay/support.ts` `makeOrders` and say so. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2`): settled in the map's `orders` row (choices A26): the name is `contentPolicy` (optional, as `billing` is), and `draft` itself runs `checkTopic` and keeps the outcome. Do not amend `tests/f02-pay/support.ts`; the note above's second option is withdrawn. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (implementer): STOPPED, no code written. AC3 needs the list of every category `content-policy` holds, but `content-policy` exports no such function (`createContentPolicy` returns only `checkTopic`, `disclaimer`, `draftsInForce`, `setDisclaimer`; the module-map row names none), and `ebook-app/src/modules/content-policy` is not in this card's `modules:`. Reading `policy_refused_topics` from `app` or `orders` would break table ownership. Re-cut: add a content-policy card (or add `ebook-app/src/modules/content-policy` to `modules:` here) with a read function, e.g. `refusedTopics(lang) → [{category, description, reason}]`, and its map row. Also unwired and in scope of `app`: no `db.connect`/`setup` at start-up and no `createOrders`/`createContentPolicy` composition exist yet (`orders` has only the screen; no `draft`, no `orders_orders` table, no migration), so this card also creates `createOrders`, `draft`, the first `orders_` table with its deletion row (rule 8), and the app's db start-up: size it accordingly. Worktree has no node_modules.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to todo/. needs content-policy read function outside declared modules; see handoff log
