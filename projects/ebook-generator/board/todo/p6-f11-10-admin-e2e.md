---
id: p6-f11-10-admin-e2e
title: "End to end: the admin sets Standard, a user buys one, the admin sees it, its cost and refunds it; anyone else is refused"
phase: 6
agent: e2e-tester
reviewer: reviewer-code
status: todo
modules: [ebook-app/tests/f11-e2e]
depends_on: [p6-f11-09-admin-billing-country]
milestone: M4
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f11-10-admin-e2e — End to end: the admin sets Standard, a user buys one, the admin sees it, its cost and refunds it; anyone else is refused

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

A walk through the running app on this Mac, on the local stand-ins (the fake payment provider, email to the local log,
the text AI's fake): the owner runs the core from the admin view, a user's order goes through it, and nobody else gets in.
It is the evidence that the core part of feature 11 works as one, written as a suite in `ebook-app/tests/f11-e2e/`.

## Why these dependencies

`p6-f11-09-admin-billing-country`: the last card of this plan; through it every admin card and every core card it walks.

## Acceptance criteria

- [ ] AC1 — Given the app started locally with the owner address set as `p6-f01-03` reads it, when the owner signs in by
  the email link in the local log, sets Standard's prices, maximum pages, image count and chapter cap, and a new user
  signs in, orders a Standard book in English and pays on the fake provider, then the book is delivered (f11 AC5).
- [ ] AC2 — Given that order, when the admin opens the orders list, the order's page and its cost, then the record,
  the version with its check record and the total cost show; an order made late as `p6-f03-16` makes one is on the
  overdue list and leaves it once it ends (f11 AC14, AC16, AC17, core parts).
- [ ] AC3 — Given the delivered book, when the admin refunds it, then the user is told (local log and in the app), the
  payment ends `refunded` on the fake provider, a second refund is refused, and the book stays in the user's library
  (f11 AC23, AC25).
- [ ] AC4 — Given every admin page and request, when opened as the user and as a visitor, then each is refused (f11
  AC1-AC3); no admin step creates a payment or a debit for any user (f11 AC27); a refund counts only once `billing` shows
  `refunded`, never `delivered` (`known-issues-f09.md` §p5-05-plan-f09-payments round 1, finding 3).
- [ ] AC5 — Given the finished run, then the exact command, its result and the time it took are in this card's handoff
  log, and the run reads no key and makes no network call outside this Mac.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/e2e-tester.md` | role |
| `factory/standards/definition-of-done.md` §Per-card-kind gates (**End-to-end card**) | the gate |
| `projects/ebook-generator/plans/feature-11-admin.md` §Phase table, §Feature criteria covered, §Risks row 15 | what the walk covers; signing in as the admin |
| `projects/ebook-generator/specs/features/feature-11-admin.md` §Acceptance criteria | the behaviour |
| `projects/ebook-generator/specs/SPEC.md` §Non-functional requirements (N4) | every order ends delivered or refunded |
| `projects/ebook-generator/board/done/p6-f03-16-every-order-ends-e2e.md` §Acceptance criteria | how a late order is made |
| `projects/ebook-generator/specs/features/known-issues-f11.md` whole | the feature's list; accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-10 | finding 3 is AC4 |

## Out of scope

- Packs, the plan, credits, fixes, wording and findings → later (plan Risk 11). Razorpay test mode → its switch-in card
  (f09 plan Risk 2).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `e2e-tester`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-09-plan-f11-admin` (plan `plans/feature-11-admin.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f03-16`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
