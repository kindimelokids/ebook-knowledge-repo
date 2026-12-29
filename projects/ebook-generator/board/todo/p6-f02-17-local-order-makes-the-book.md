---
id: p6-f02-17-local-order-makes-the-book
title: "In local mode, make the book of a complete order with no payment, and follow it to ready or failed"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app, ebook-app/src/modules/orders, ebook-app/src/modules/languages, ebook-app/test/orders-local-make.test.ts, ebook-app/test/orders-draft.test.ts, ebook-app/test/orders-form.test.ts, ebook-app/test/order-form-app.test.ts, ebook-app/test/languages.test.ts, ebook-app/test/helpers/conditionals.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: [p6-f03-17-one-attempt-in-the-worker, p6-f08-12-download-the-pdf-locally]
milestone: A
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-30
---

# p6-f02-17-local-order-makes-the-book — Local mode: order, book made, ready or failed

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

In local mode the owner fills the order form, chooses "Make my book", and the order goes straight to generation with
no price and no payment; the order's page shows the book being made, then a download link when it is ready or the
failure in plain words when it is not. Outside local mode the step does not exist and is refused if called, so
production can never skip payment. This is the last card of milestone A.

## Why these dependencies

`p6-f03-17-one-attempt-in-the-worker` gives `generation.start` and `status`. `p6-f08-12-download-the-pdf-locally` gives
the download this page links to, and is the card before this one on `src/app` and the shared screen test files (after
`p6-f02-16` on `orders` and `languages`). `library.createBook` and `catalog.tier` exist (done).

## Acceptance criteria

- [ ] AC1 — Given `APP_MODE=local` and a complete course-book order that passed the topic check (`p6-f02-08`,
  `p6-f02-16`), when the user chooses "Make my book" (shown where the price step will be), then in one `db.tx` `orders`
  accepts the order as made locally and not paid, `library.createBook(userId, profile)` makes its book, and
  `generation.start(jobSpec, {maxAttempts: 1, lateAt: +30 min, endAt: +24 h})` starts it, `imageCount` and
  `chapterCap` read from `catalog.tier(id)`; the user lands on the order's page. Asking again for the same order starts
  nothing more.
- [ ] AC2 — Given any `APP_MODE` but `local` (`production`, unset), then no page offers "Make my book", and the action
  called directly, or `orders`' accept-without-payment called by any route, is refused and records nothing: no order
  accepted, no book, no job. The check is in `orders`, not only in the page; a test shows each mode refused.
- [ ] AC3 — Given an order being made, when its owner opens its page, then it shows the stage and counts
  `generation.status` returns ("chapters 3 of 8", "pictures 2 of 5"), refreshed while it runs; succeeded, "Your book is
  ready" and a link to the version's PDF (`p6-f08-12`); ended, "Your book could not be made" with the failure in plain
  words (the stage; the check and the part when a check failed), and no retry offered or started.
- [ ] AC4 — Given another user's order id, then its page answers as not found and shows nothing of it (SPEC §Users and
  roles); given an order still open, the form, as entered.
- [ ] AC5 — Given English or Hindi as the page's language and a 360 px window, then the page's words come from
  `languages` in both and its phone view has no sideways scroll, as `p6-f02-01` AC5; the web process enqueues through a
  `web` `jobs` instance built where `src/app`'s glue builds its instances, not in `src/instrumentation.ts`
  (`known-issues-f02.md` §p6-f02-recut-05 round 2, finding 6 (a)).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/plans/milestones.md` §A My first book, locally | the demo this card completes |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface | `start`'s `jobSpec` and policy, `status` |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `orders`, `library`, `catalog`, `generation`, `jobs`, `app`), §Files no module owns | interfaces; test files |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Progress | what the page shows |
| `projects/ebook-generator/specs/SPEC.md` §Users and roles | AC4 |
| `projects/ebook-generator/board/done/p6-f02-08-form-complete-and-pages.md` §Acceptance criteria | the complete order |
| `projects/ebook-generator/board/todo/p6-f03-17-one-attempt-in-the-worker.md` §Acceptance criteria (in `done/` by claim time) | `status` and its failure record |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p6-f02-recut-05 round 2, findings 5-7 | AC5's web `jobs` instance |
| `projects/ebook-generator/architecture/known-issues-architecture-part2.md` §11, §14 | `orders`' map row is behind; this card's accept joins that map sync |

## Out of scope

- The price, the sensitive tick, payment, the order record of a paid order → `p6-f02-09` to `-12` (C).
- Deadlines, the delay notice, retries, refunds, emails → `p6-f02-13` to `-15`, `p6-f03-09` to `-14` (C).
- The map's `orders` row gains the local accept → the next card that holds `architecture/module-map.md`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (AC2 guards the payment: a hole sells books unpaid). Author:
  `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): seeded for milestone A (owner
  decision 2026-12-30: in local mode the order goes straight to generation, with no payment step). Not claimed.
