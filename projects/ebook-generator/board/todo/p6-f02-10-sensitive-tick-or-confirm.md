---
id: p6-f02-10-sensitive-tick-or-confirm
title: "Tick the sensitive box, or confirm the book is not sensitive, before paying for a topic judged so"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app, ebook-app/src/modules/languages, ebook-app/src/modules/orders, ebook-app/test]
depends_on: [p6-f02-09-price-shown-and-held]
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f02-10-sensitive-tick-or-confirm — Tick the box, or confirm the book is not sensitive, before paying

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

When the topic check judged an unticked order medical, legal or financial, payment is not offered until the user
ticks the box or confirms the book is not; the choice is recorded with the order. Otherwise nothing is asked. No path
reaches payment past this step (N7).

## Why these dependencies

`p6-f02-09-price-shown-and-held` (the summary this step sits on, and the same modules). The check's kind is stored on
the draft by `p6-f02-05`.

## Acceptance criteria

- [ ] AC1 — Given an unticked order whose check found a kind (medical, legal or financial), when the user tries to pay,
  then payment is not offered until they tick the box or confirm the book is not medical, legal or financial (A08
  `#s-summary`, F2.13; f02 AC11).
- [ ] AC2 — Given the user ticks or confirms on the summary, when they go on, then the choice and its time are recorded
  on the order (f02 AC11).
- [ ] AC3 — Given the box ticked on the form, when the user goes on, then no confirmation is asked and the tick is
  recorded on the order (f02 AC12; the disclaimer page in the book is feature 04's and 05's).
- [ ] AC4 — Given an unticked order whose check found no kind, when the user goes on to pay, then no tick or
  confirmation is asked (f02 AC13).
- [ ] AC5 — Given an order whose check found a kind, when every route to the pay step is tried (button, direct link,
  back and forward), then none reaches it without a recorded tick or confirmation (N7); words from `languages`, phone
  view as `p6-f02-01` AC5.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table | where this card sits |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC11-AC13, AC24's last sentence), §Assumptions (A3) | the behaviour |
| `projects/ebook-generator/specs/SPEC.md` §Non-functional requirements (N7), §Constraints and decisions (C6) | the target |
| `projects/ebook-generator/design/app/direction-2/a08-order-summary-and-price.html` (`#s-summary`) | the screen |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); no entry is this card's criterion, each is accounted in the plan |

Known-issues lists by the rule for `orders`, `languages`, `app` (re-run 2026-12-29): `known-issues-f12.md` above; no section of any other list is tagged with them.

## Out of scope

- The disclaimer page and its wording → feature 04's and 05's plans (`p5-03`, `p5-04`).
- Spending credits after the tick → later (credits).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
- 2026-12-29 coordinator edit 2026-12-29 (m1 round 2 finding 3): `ebook-app/test` appended to `modules:`. A card that adds a conditional that draws words must add it to `KNOWN` in `ebook-app/test/helpers/conditionals.ts` (and sometimes extend `test/helpers/explore.ts`), or the suite stays red. This serialises it with the other screen cards until `p6-f02-01-order-form.m2-gathered` moves `KNOWN` into the modules; that card removes this entry.
