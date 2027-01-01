---
id: p6-f08-05-book-page.m1-ended-at
title: "An ended order's endedAt: generation.status answers the job's end time, and orders.listFor and order pass it on"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/generation, ebook-app/src/modules/orders, ebook-app/test/orders-ended-at.test.ts]
depends_on: [p6-f08-05-book-page]
milestone: C
repo: ebook-app
source: p6-f08-05-book-page scope discovery, 2027-01-02 (coordinator decision, owner-delegated 2027-01-02: recommended option)
created: 2027-01-02
claimed_by:
claimed_at:
branch:
---

# p6-f08-05-book-page.m1-ended-at — An ended order's endedAt: generation.status answers the job's end time, and orders.listFor and order pass it on

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`orders.listFor(userId)` answers `endedAt` (f08 plan §Library interface row 6: "`endedAt` `null` until ended"; times are ISO 8601
UTC strings), but it is `null` for every order: the only true end time is `generation_jobs.finished_at`, which `generation` writes when a
job succeeds or ends (`src/modules/generation/job.ts` `markSucceeded`, `end`) and which `generation.status` does not answer.
`p6-f08-05-book-page` could not reach `generation` (not in its modules; its handoff log, 2027-01-02). This card makes
`generation.status(jobId)` answer `endedAt`: `finished_at` as an ISO 8601 UTC string, absent or `null` while the job runs; and
`orders.listFor` and `orders.order` pass it on, so a delivered or failed order carries its end time and a running one `null`.

This is a follow-up card (`.m<n>`, `review-loop.md` §Follow-up cards) of `p6-f08-05-book-page`. It is not a member of a split-code
chain: its branch starts from main.

## Acceptance criteria

- [ ] AC1 — Given a job that succeeded and one that ended (attempts failed), then `generation.status` answers each one's `finished_at` as
      `endedAt`, an ISO 8601 UTC string (the same instant, to the millisecond); a running job's `endedAt` is `null` or absent, by the
      shape the module map's `generation` row is given (map edit named in the handoff log).
- [ ] AC2 — Given a delivered order and a failed order, then `orders.listFor(userId)` answers each one's `endedAt` as that end time (ISO
      8601 UTC, ending in `Z`), and a running order `null`; `orders.order(orderId, {userId})` answers the same `endedAt` for each. Tested
      in `test/orders-ended-at.test.ts`, written first and failing first.
- [ ] AC3 — Given the tests `p6-f03-15` wrote (`test/library-being-made.test.ts`) and `p6-f08-05-book-page`'s
      (`test/library-book-page.test.ts`), then each passes unchanged; the commands and results are in this card's handoff log.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `projects/ebook-generator/plans/feature-08-library.md` §Library interface (row 6), §Risks row 13 | `listFor`'s shape |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface (row `generation.status`) | `status`'s shape |
| `projects/ebook-generator/architecture/module-map.md` (rows `generation`, `orders`) | interfaces; the rows to sync |
| `projects/ebook-generator/board/review/p6-f08-05-book-page.md` §Handoff log (2027-01-02) | the discovery |

## Out of scope

- The `JobSucceeded`/`JobEnded` events and their `at` → C's `p6-f03-12`; this card reads the job's row, as `status` does.
- `refunded-by-admin` and its end → E's `p6-f11-05`.
- Any change to the book page or My Library (`p6-f08-05`, `p6-f08-06`).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: filed by `p6-f08-05-book-page` on the coordinator's decision (option (a), owner-delegated 2027-01-02: recommended option). `generation` was held by `p6-f03-10-attempt-makes-book.m8-first-plan-pages.m1-long-chapter-words`, since merged (ebook-app `bcc49a8`), so this card can start at once. Not claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: added by `p6-f08-05-book-page` at its close, on the coordinator's instruction (2027-01-02): that card's round 1 finding 4 (Low) is this card's, as it edits `orders.ts`; fix the comment with the code. Verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Low | `src/modules/orders/orders.ts:34-37`; card Goal | The `OrderListing` comment still says `endedAt` is null "until `p6-f08-05` completes `listFor` with it". The Goal says the card "adds `orders.listFor`", but it already existed (p6-f03-15). The module map now names `.m1-ended-at`. | The next reader of `orders.ts` is sent to a card that is done and did not fill `endedAt`. `.m1-ended-at` edits this file and can fix the comment. |
