---
id: p6-f02-02-topic-check
title: "Judge an order's topic: refused with a reason, sensitive with its kind, or clear, failing closed"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/package.json, ebook-app/src/modules/db, ebook-app/src/modules/metering, ebook-app/src/modules/ai-text, ebook-app/src/modules/content-policy]
depends_on: [p6-f02-01-order-form.f1-no-word-outside-t]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-29T13:27:39+0530
branch: card/p6-f02-02-topic-check
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f02-02-topic-check — Judge an order's topic: refused, sensitive with its kind, or clear, failing closed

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

`content-policy.checkTopic(topic, lang)` answers whether a topic is refused (with the reason), medical, legal or
financial (its kind), or clear, and answers `unavailable`, never clear, when the check cannot run. A surface split
(`task-sizing.md` §Splitting, 3): verified by tests at the module's interface; the form shows it in `p6-f02-05`. It
creates the modules this needs: `db` (local Postgres 17, `tx`, `query`, `migrate` per module), `metering` (`record`),
`ai-text` (the OpenAI-format adapter, DeepSeek by default and any provider by setting, plus a fake) and
`content-policy` (the refused-topics table and `checkTopic`).

## Why these dependencies

`p6-f02-01-order-form`: it creates the app, its test runner and `package.json`, which this card also edits.

## Acceptance criteria

- [ ] AC1 — Given a topic in each refused category (illegal activity, sexual content, hate, harassment) and ai-text's
  fake, when `checkTopic` runs, then it returns `refused` with that category's reason in the asked language; the
  categories are rows of `policy_refused_topics`, created and seeded by `content-policy`'s own migration through
  `db.migrate`, not constants in code (f02 AC10; map rule 2).
- [ ] AC2 — Given a medical, a legal, a financial and a clear topic, in English and in Hindi, when `checkTopic` runs,
  then the first three return their `kind` and are not refused, and the clear one returns neither (f02 AC11, AC13).
- [ ] AC3 — Given the text AI errors, times out, or answers with JSON that fails the schema, when `checkTopic` runs,
  then it returns `unavailable`, never clear (f02 AC10a).
- [ ] AC4 — Given the default settings, when `checkTopic` calls `ai-text.complete({purpose: 'topic-check', tier,
  prompt, schema, costRef})`, then the call goes to the provider and model ADR 0004 §Settings name (DeepSeek
  `deepseek-flash` unless set otherwise), its usage is recorded by `metering.record` against `costRef`, and the key
  appears in no log, error or test output; the tests run on the fake, with no network.
- [ ] AC5 — Given a schema keyword DeepSeek's strict mode rejects (`minLength`, `maxItems`, `allOf`, ...), when the
  adapter sends a schema in strict mode, then it sends only what strict mode accepts, or uses JSON mode and checks the
  answer against the full schema, and a test shows the topic-check schema works both ways
  (`adr/known-issues-adr.md` §ADR 0004 round 1, finding 3).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table | where this card sits |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC10, AC10a, AC11, AC13), §Open questions (D3) | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `db`, `metering`, `ai-text`, `content-policy`), §Allowed calls, §Rules every module keeps (2, 3, 4, 9) | boundaries |
| `projects/ebook-generator/adr/0004-text-ai.md` §Decision, §Settings | the port, routing and settings |
| `projects/ebook-generator/adr/0006-data-and-storage.md` §Decision (items 1 and 5: the `db` boundary) | `db`'s interface; locally Postgres 17 |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Decision (item 1(c), local Postgres) | where the database runs |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0004 round 1, findings 2-11, and round 2, findings 2-6 | loaded by the rule (`ai-text`, `metering`); finding 3 is AC5, the rest are dropped in the plan |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §p4-11-cost-model round 1 and round 2 | loaded by the rule (`metering`); nothing in them is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |

## Out of scope

- Showing the answer on the form, the public refused-topics page → `p6-f02-05`.
- Writing, judging and the other text purposes → feature 03's and 04's plans (`p5-02`, `p5-03`).
- The Anthropic-format adapter (ADR 0004 Decision 2) → the first card that needs it; none in this plan.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 2 items fixed (a paid answer failing the schema is now metered; `p6-f02-02` commit message trailers).

| AC | Evidence (app branch `card/p6-f02-02-topic-check`, head `bd28ff2`; tests `f5fede5`, code `bd28ff2`) |
|---|---|
| AC1 | `test/content-policy.test.ts`: the four categories are rows seeded by `content-policy/migrations/001-refused-topics.sql` through `db.migrate`; refused with category and reason in en and hi; a changed row changes the answer; an added row reaches the model's categories |
| AC2 | same file: medical, legal, financial and clear topics in en and hi |
| AC3 | same file: error, timeout, off-schema category or kind, missing field, non-JSON, bad lang, empty topic all give `{unavailable: true}` |
| AC4 | `test/ai-text.test.ts`: default route is `deepseek-flash` at `https://api.deepseek.com`; usage recorded through `metering.record` against `costRef`; the key is in no error, log line or record; every test uses a fake adapter or fake `fetch` |
| AC5 | `test/ai-text.test.ts` and `test/content-policy.test.ts`: strict mode sends only strict-accepted keywords (`strictSchema`) and checks the full schema after; JSON mode sends the full schema and checks it; the topic-check schema passes both ways |

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: `depends_on` now names `p6-f02-01-order-form.f1-no-word-outside-t`, the open card of the split chain, in place of the closed `p6-f02-01-order-form` (split-code-cards.md §The held scope step 2). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: built test-first in `ebook-app` worktree on `card/p6-f02-02-topic-check`, head `bd28ff2` (tests `f5fede5`). Full suite 74 pass, `tsc` clean, `build` ok, `AGENTS.md` untouched. Decisions for the reviewer: (1) added `pg` and, as a dev dependency, `embedded-postgres@17.12.0-beta.19` (ADR 0002 Decision 6, ADR 0006 Decision 1) with `@types/pg`; tests start a real Postgres 17. (2) `db` keeps a ledger table `db_migrations` although the map says `db` owns no table; the map needs a one-line change. (3) New setting `AI_SCHEMA_MODE` (`json` default, or `strict`) and `AI_USD_INR` (default 93.5) are not in ADR 0004 §Settings; ADR needs a line. (4) `checkTopic` returns `{unavailable: true}` as a third shape and takes an optional third argument `costRef`; the map row says `{refused, reason?, kind?}` and needs both. (5) `metering.record` takes an optional `at` and a null `costMinor` for an unknown price; cost is rounded up to whole paise. (6) Nothing on screen, so `rendered-words` needs no new state. Not merged; released to review.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). built test-first; app head bd28ff2
