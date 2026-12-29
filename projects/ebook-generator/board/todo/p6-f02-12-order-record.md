---
id: p6-f02-12-order-record
title: "See an accepted order's full record"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app, ebook-app/src/modules/languages, ebook-app/src/modules/orders, ebook-app/test]
depends_on: [p6-f02-11-pay-accepts-order]
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f02-12-order-record — See an accepted order's full record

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

The owner of an accepted order can open it and see everything the order recorded: what was asked for, the reader
level and whether it was the default, the sensitive tick or confirmation, and the price paid and how. The record is
stored on the order when it is accepted, so it never changes with later prices. No one else can see it.

## Why these dependencies

`p6-f02-11-pay-accepts-order`: an accepted order exists only after it; the same modules.

## Acceptance criteria

- [ ] AC1 — Given an accepted order, when its owner opens it, then it shows topic, type, language, tier, pages, every
  extra, the reader level and whether it was chosen or the default, the sensitive tick or the confirmation, "not
  previewed", and the price paid and that it was paid in money (f02 AC29, core part; A10 record, F2.29).
- [ ] AC2 — Given another user's order id, when a user opens it, then it is refused as not found and nothing of it is
  shown (SPEC §Users and roles).
- [ ] AC3 — Given an order not yet accepted, when its owner opens it, then they see the form or the summary, not a
  record.
- [ ] AC4 — Given the admin changes a price after an order was accepted, when the owner opens the order, then the price
  shown is the one paid, read from `orders`' own table (map rule 2).
- [ ] AC5 — Given English or Hindi and a 360 px window, when the record shows, then its words come from `languages`
  and its phone view has no sideways scroll, as `p6-f02-01` AC5.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table, §Risks row 6 | where this card sits; the admin's view later |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC29), §Data in / data out | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (row `orders`), §Rules every module keeps (2) | own table only |
| `projects/ebook-generator/design/app/direction-2/a10-order-progress.html` (the order record section, F2.29) | the screen |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); no entry is this card's criterion, each is accounted in the plan |

Known-issues lists by the rule for `orders`, `languages`, `app` (re-run 2026-12-29): `known-issues-f12.md` above; no section of any other list is tagged with them.

## Out of scope

- The progress stages on A10 → feature 03's plan (`p5-02`). The admin's view → `p6-f11-04-orders-and-order-page` (plan Risk 6; f11 plan Risk 10).
- "Previewed and kept the preview", "paid in credits" → later (previews, credits). The failed order's refund beside
  the record → `p6-f02-15`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
- 2026-12-29 p5-10-pre-build-coordinator-edits: Out of scope pointer: the admin's view of an order is `p6-f11-04` (f11 plan Risk 10). No criterion changed.
- 2026-12-29 coordinator edit 2026-12-29 (m1 round 2 finding 3): `ebook-app/test` appended to `modules:`. A card that adds a conditional that draws words must add it to `KNOWN` in `ebook-app/test/helpers/conditionals.ts` (and sometimes extend `test/helpers/explore.ts`), or the suite stays red. This serialises it with the other screen cards until `p6-f02-01-order-form.m2-gathered` moves `KNOWN` into the modules; that card removes this entry.
