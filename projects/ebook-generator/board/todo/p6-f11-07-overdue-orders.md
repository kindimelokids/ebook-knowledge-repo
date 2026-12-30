---
id: p6-f11-07-overdue-orders
title: "See every accepted order not ended 30 minutes after acceptance, with its user, book, start, time elapsed and attempt"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/admin/overdue, ebook-app/src/app/admin/page.tsx, ebook-app/src/modules/admin, ebook-app/src/modules/orders, ebook-app/src/modules/languages/catalogue/f11]
depends_on: [p6-f11-06-owner-refund-calls, p6-languages-catalogue-per-feature]
milestone: E
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f11-07-overdue-orders — See every accepted order not ended 30 minutes after acceptance, with its user, book, start, time elapsed and attempt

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

The admin sees, on opening or reloading the overdue list, every accepted order that has not ended 30 minutes or more
after it was accepted, and it leaves the list once it ends (f11 AC17, orders part; SPEC N4's "the admin view lists any
order not yet ended after 30 minutes"). It adds `orders.notEnded(ageMinutes, {now})` exactly as
`plans/feature-11-admin.md` §Admin interface, the attempt read through `generation.status(jobId)`.

## Why these dependencies

`p6-f11-06-owner-refund-calls`: the card before this one on `src/app`, `admin` and `languages`; through it this card
follows `p6-f11-05` (the last card on `orders`), `p6-f02-14` (deadlines) and `p6-f03-12` (`generation.status`).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/admin/overdue`, `src/app/admin/page.tsx`; `languages` is now `catalogue/f11`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f11-06-owner-refund-calls` (`admin`, `languages/catalogue/f11`, `src/app/admin/page.tsx`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given an accepted order not ended and accepted 30 minutes or more before now, when the admin opens or reloads
  the overdue list (B18), then it is listed with the user's contact, the book's topic, the start time, the time elapsed
  and the current attempt of its maximum, each row linking to the order's page (`p6-f11-04`) (f11 AC17).
- [ ] AC2 — Given `notEnded(30, {now})`, when fixtures set an order's `acceptedAt` and pass `now`, then an order 29 minutes
  59 seconds old is not listed and one 30 minutes old is; no test relies on the database clock
  (`known-issues-f03.md` §p5-02-plan-f03-generation round 2, finding 5).
- [ ] AC3 — Given a delivered, failed or `refunded-by-admin` order, then it never appears; an order that ends leaves the
  list on the next load; with none, the list says it is empty (B18 `#s-empty`).
- [ ] AC4 — Given the list, then it offers no action on an order and changes nothing; `notEnded` answers exactly as
  §Admin interface, times as ISO 8601 UTC strings.
- [ ] AC5 — Given English or Hindi and a 360 px window, when the list shows, then its words come from `languages` and the
  phone view has no sideways scroll (B18 `#s-phone`).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Per-card-kind gates (**Code — an implementation card**) | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-11-admin.md` §Admin interface (rows `orders.notEnded`, `orders.order`) | the shape |
| `projects/ebook-generator/specs/features/feature-11-admin.md` §Acceptance criteria (AC17), §States and edge cases | the behaviour |
| `projects/ebook-generator/specs/SPEC.md` §Non-functional requirements (N4) | why the list exists |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface (row `generation.status`) | the attempt |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `orders`, `admin`), §Rules every module keeps (2) | boundaries |
| `projects/ebook-generator/design/app/direction-2/b18-admin-overdue-list.html` (the orders rows) | the screen |
| `projects/ebook-generator/specs/features/known-issues-f11.md` whole; `known-issues-f12.md` whole; `known-issues-f02.md` whole | by the rule (`admin`, `languages`, `orders`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7 | by the rule (tagged `admin`, `languages`, `orders`; recorded issues, not this card's criteria) |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9; round 2, findings 3-7 | by the rule (`app`; `orders`); round 2 finding 5 is AC2 |
| `projects/ebook-generator/specs/features/known-issues-f01.md` §p5-07-plan-f01-accounts round 1, findings 4-6 and round 2, findings 3-6; `known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-10 and round 2, findings 11-15 | by the rule (tagged `app`, `orders`, `languages`); accounted in the plan |

## Out of scope

- Fixes not ended (f11 AC17's other half) → feature 10. A file remake not ready at 30 minutes (F8.13 on B18) → `p6-f08-10-admin-files-not-made` (f08 plan Risk 16).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-09-plan-f11-admin` (plan `plans/feature-11-admin.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator-delegated loading edit after `p5-09-plan-f11-admin` round 1 (PASS): Files to load gains `known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7, the section the rule selects for this card's modules. Not claimed.
- 2026-12-29 p5-10-pre-build-coordinator-edits: Out of scope pointer: F8.13 is `p6-f08-10` (f08 plan Risk 16). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/admin/overdue`, `src/app/admin/page.tsx`; `catalogue/f11`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
