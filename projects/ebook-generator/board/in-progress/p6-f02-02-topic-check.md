---
id: p6-f02-02-topic-check
title: "Judge an order's topic: refused with a reason, sensitive with its kind, or clear, failing closed"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/package.json, ebook-app/src/modules/db, ebook-app/src/modules/metering, ebook-app/src/modules/ai-text, ebook-app/src/modules/content-policy]
depends_on: [p6-f02-01-order-form.f1-no-word-outside-t]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-29T13:27:39+0530
branch: card/p6-f02-02-topic-check
created: 2026-12-29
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: `depends_on` now names `p6-f02-01-order-form.f1-no-word-outside-t`, the open card of the split chain, in place of the closed `p6-f02-01-order-form` (split-code-cards.md §The held scope step 2). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: claimed.
