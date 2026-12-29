---
id: p6-f01-01-sign-in-tests
title: "Failing tests: an email link works once within an hour, one account per address, and the link-request limits hold"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: todo
modules: [ebook-app/tests/f01-signin]
depends_on: [p6-f03-09-notify-by-email-and-in-app]
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f01-01-sign-in-tests — Failing tests: an email link works once within an hour, one account per address, and the limits hold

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

Before any sign-in code exists, a failing suite in `ebook-app/tests/f01-signin` pins the invariants that are easy to
get wrong: a sign-in link works once and for one hour only, refused with its reason otherwise; Google and the email
link reach one account per address; and the link-request limits L1-L3 hold even under many requests at once. Cards
`p6-f01-02`, `-04` and `-05` must make it pass unchanged (plan Risk 8 names the one allowed exception).

## Why these dependencies

`p6-f03-09-notify-by-email-and-in-app` creates `messaging` with its local-log adapter, whose fake the suite reads to see
the link sent (known-issues-f02 §4 finding 5: no tests ahead of their interfaces). It reaches `p6-f02-01`, which made the
app and its test runner, through its chain.

## Acceptance criteria

- [ ] AC1 — Given `accounts` built with its ports given (plan §Accounts interface: a fake Google, `messaging`'s fake, a
  set clock, a bot-check double), when the suite runs, then it holds one named test per criterion of `p6-f01-04` AC1-AC3:
  a link requested for a known and a new address gets the same `200 {status: 'sent'}` and one `signInLink` email in
  the request's language; a malformed address gets `400 malformed-email` and no email; a link opened at 59:59 signs in
  (the account made at first use, with the request's language), at 60:01 is refused `expired`, a second time `used`,
  an unknown token `invalid`; two opens of one link at once give exactly one session (feature-01 AC3, AC13; ADR 0007
  Decision 4).
- [ ] AC2 — Given an account made by Google, when an email link for its address is opened, then it reaches that account,
  and the reverse; no second account, and `UserSignedUp` once per account, never on a later sign-in or a redelivery;
  given the fake Google answers a cancel, then no account and no session (feature-01 AC9, AC16).
- [ ] AC3 — Given limits L1-L3 (ADR 0007 §Limits), then: a failing bot check gets `403 bot-check`, nothing sent; per
  address and requester, a second request within a minute and a fourth in a day get `429 limit L2` with `retryAt`, while
  another requester for the same address is served; per requester, an eleventh new address in an hour gets `429 limit L3`
  while a known address is never counted; and 100 concurrent requests from one requester for one address send exactly
  one email.
- [ ] AC4 — Given no implementation yet, when the suite runs, then every test fails with a message naming the missing
  behaviour, not an import error, and the requests, responses and calls used are exactly those of plan §Accounts
  interface (the fixtures include an empty, an overlong and an upper-case address, and the realistic middle case).
- [ ] AC5 — Given the suite, then it runs offline, in one command written in the handoff log with the expected
  failures, and leaves nothing behind (no file in the local email log outside its temporary folder); the clock it sets
  is the one `accounts` is given and measures a link's hour and every limit window by, so no check may read the
  database's `now()` instead (known-issues-f03 §5 finding 5).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `factory/standards/definition-of-done.md` §Per-card-kind gates (**Code — a test-first card**) | the gate |
| `factory/standards/design-principles.md` §Tests first, §Determinism over cleverness | how the tests are written |
| `projects/ebook-generator/plans/feature-01-accounts.md` §Phase table, §Accounts interface, §Risks rows 5, 6, 8 | the shapes the tests use |
| `projects/ebook-generator/specs/features/feature-01-accounts.md` §Acceptance criteria (AC3, AC9, AC13, AC16) | the behaviour |
| `projects/ebook-generator/adr/0007-sign-in.md` §Decision (items 3, 4), §Limits on sending codes (rows L1, L2, L3; the paragraph above the table), §Spec fit (rows AC8-AC13, AC16) | one-time links and the limits |
| `projects/ebook-generator/board/todo/p6-f03-09-notify-by-email-and-in-app.md` §Acceptance criteria | `messaging`'s fake and local log |
| `projects/ebook-generator/specs/features/known-issues-f01.md` whole | by the rule (the feature's list); m4 and m8 are AC1, every other entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 2, findings 3-7 | finding 5 (a test clock the code does not read) is AC5; the rest is f03's, accounted in the plan |

Known-issues lists by `review-loop.md` §Finding every list (re-run 2026-12-29): the suite tests feature 01, so its list;
no section of any list is tagged with a test suite; the f03 section is loaded for the lesson AC5 carries.

## Out of scope

- Any code under `src/` → `p6-f01-02`, `-04`, `-05`. The screens' tests → `p6-f01-06`, `-07`, written there first.
- Password, phone code, L4-L7 → feature 01's later part (plan §Feature criteria covered).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `test-writer`, Sonnet 5.5 at `medium` (tests; HANDOFF
  §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: written by `p5-07-plan-f01-accounts` (plan `plans/feature-01-accounts.md`). Not claimed.
