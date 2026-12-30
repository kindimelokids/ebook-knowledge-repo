---
id: p6-f01-02-google-sign-in
title: "Sign up or in with Google (a local fake): one account per address, nothing left by a cancel, a database session"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/package.json, ebook-app/src/modules/accounts]
depends_on: [p6-f01-01-sign-in-tests, p6-f03-03-placeholder-pictures]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f01-02-google-sign-in — Sign up or in with Google (a local fake): one account per address, nothing left by a cancel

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

A visitor can sign up or sign in with Google and get a real account and a database session; a second sign-in reaches
the same account, and a cancelled one leaves nothing. This card adds the real `accounts` beside `p6-f02-01`'s stand-in
user, which keeps answering until `p6-f01-06` gives local development a real sign-in (plan Risk 3): Better Auth (ADR 0007) behind `accounts/adapters/better-auth/` over `db.tx` and `db.query`, its tables under
`accounts_`, Google on a local fake that answers a configured address or a cancel (plan Risk 2; the real provider is a
setting for later). It is verified through `accounts.handle(request)` in tests; the route file and the start-up wiring
are `p6-f01-06`'s.

## Why these dependencies

`p6-f01-01-sign-in-tests` holds the suite whose AC2 group (the Google half) this card makes pass. `p6-f03-03-placeholder-pictures` is the last
open card on `ebook-app/package.json`, where `better-auth` is added. `accounts` was last held by
`p6-f03-09-notify-by-email-and-in-app`, which `p6-f01-01` already depends on.

## Acceptance criteria

- [ ] AC1 — Given the local fake Google answers a confirmed address, and the request carries the page's language (English
  or Hindi), when the Google sign-in completes through `accounts.handle` (plan §Accounts interface), then an account is
  made at first use with that address and that language (feature-01 AC3, D4), a database session starts, and
  `UserSignedUp {userId, at}` is published once on `accounts.events`; a second sign-in reaches the same account and
  publishes nothing. The provider asks only `openid`, `email`, `profile`, with offline access (ADR 0007 Decision 2).
- [ ] AC2 — Given the fake answers a cancel or a failure, then no account and no session exist and the response ends at
  `/sign-in?refused=google-cancelled` (feature-01 AC16); Google is set to link a sign-in to the account with its
  confirmed address (ADR 0007 Decision 4), which `p6-f01-04` proves against an email-link account; `p6-f01-01`'s AC2
  group (its Google half) passes unchanged, and no test of its AC1, AC3 or AC4 groups is required here (plan Risk 8 is
  the only allowed change).
- [ ] AC3 — Given the code, then only `accounts/adapters/better-auth/` imports `better-auth`, no Better Auth type is in
  `index.ts`, Better Auth reaches the database only through `db.tx` and `db.query` and passes its `testAdapter` suite,
  and the cookie cache, in-memory rate limits and Better Auth's own user deletion are off (ADR 0007 Decisions 1, 5,
  §Consequences, Constraints); the version is pinned.
- [ ] AC4 — Given the local fake Google, then it is chosen only by a local setting and refuses to start in any mode but
  local, tested; no Google key or secret is read in local mode.
- [ ] AC5 — Given a request with a valid database session, then `session(request)` returns `{userId, lang}` of that
  user; without one, it answers exactly as `p6-f02-01` left it (its stand-in user, which this card does not switch off:
  plan Risk 3, card `p6-f01-06`); `profile(userId)` returns a real user's verified address, the language kept on
  `accounts_users` and the name Google gave at sign-up as `name` (null for an account with none: feature-02 D4) (known-issues-f02 §4 round 2 finding 1); the full suite, every earlier card's tests included,
  passes with no change to them.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Per-card-kind gates (**Code — an implementation card**) | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §No premature abstraction | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-01-accounts.md` §Phase table, §Accounts interface, §Risks rows 2, 3, 6, 8 | where this card sits; the shapes |
| `projects/ebook-generator/specs/features/feature-01-accounts.md` §Acceptance criteria (AC3, AC16; AC9 for the linking setting) | the behaviour |
| `projects/ebook-generator/adr/0007-sign-in.md` §Decision, §Spec fit (rows AC2-AC4, AC9-AC10, AC16), §Consequences (Database boundary, Constraints this imposes) | the library, its boundary, its settings |
| `projects/ebook-generator/adr/0006-data-and-storage.md` §Consequences (the list of SQL a pooled connection may not use) | what the adapter may send to `db` |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `db`, `jobs`, `accounts`), §Allowed calls (row `accounts`), §Rules every module keeps | interfaces |
| `projects/ebook-generator/board/done/p6-f02-01-order-form.md` §Acceptance criteria (AC3, AC4) | the stand-in this card leaves as it is |
| `projects/ebook-generator/board/done/p6-f01-01-sign-in-tests.md` §Acceptance criteria and its handoff log | the suite and its command |
| `projects/ebook-generator/specs/features/known-issues-f01.md` whole | by the rule (its header names `accounts`); every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 (and its round 2 finding 1) | by the rule (tagged `accounts`); round 2 finding 1 is AC5 |

Known-issues lists by the rule for `accounts` and `package.json` (re-run 2026-12-29): the two above.

## Out of scope

- The route file, migrations at start-up, the screens and switching the stand-in off in local development → `p6-f01-06`.
  The email link and the cross-method proof of AC9 → `p6-f01-04`. Admin → `p6-f01-03`.
- The real Google client and brand verification (ADR 0007 OQ2) → when the owner gives the account (plan Risk 2).
- Sign-up credits (`ledger` subscribes to `UserSignedUp` later); `isErasing`/`isClosing` stay as `p6-f03-09` left them → the deletion plan.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (app code, not payment, refund or deletion). Author: `implementer`,
  Sonnet 5.5 at `medium` (HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: written by `p5-07-plan-f01-accounts` (plan `plans/feature-01-accounts.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names these 2 upstream cards in `board/done/`, not `board/todo/` (`p6-f01-01`, `p6-f02-01`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2 (planner, `p5-author-name-on-the-book`; owner-delegated 2026-12-30: recommended option): AC5's `profile` returns `name`, the name Google gives (null for none), the order form's default author name (feature-02 D4).
