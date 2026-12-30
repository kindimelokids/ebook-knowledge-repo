---
id: p6-f01-04-email-link-sign-in
title: "Ask for a sign-in link by email (to the local log) and, opening it within an hour, be signed in"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/accounts, ebook-app/src/modules/messaging, ebook-app/src/modules/languages/catalogue/f01]
depends_on: [p6-f01-01-sign-in-tests, p6-f01-03-owner-is-admin, p6-languages-catalogue-per-feature]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f01-04-email-link-sign-in — Ask for a sign-in link by email and, opening it within an hour, be signed in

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

A person gives their email address and gets a sign-in link, worded in their language and written to the local email log
(ADR 0008, local first); opening it within an hour signs them in to the account for that address, made at first use.
A link works once: `accounts` keeps its own one-time record (ADR 0007 Decision 4). The email is tried at once inside
the request; a refused or timed-out send waits on `messaging.signin` until sent or until the link expires (ADR 0008
Decision 4). Verified through `accounts.handle(request)` in tests; the route and the screens are `p6-f01-06`'s.

## Why these dependencies

`p6-f01-01-sign-in-tests` holds the suite this card makes pass. `p6-f01-03-owner-is-admin` holds `accounts` before it
(and reaches `p6-f01-02`, which made the real accounts, and `p6-f03-09`, which made `messaging`).
`p6-f03-14-ready-notice` no longer comes first (README §Edge list, ADR 0013): it was here only as the card before this one on `languages`, where this card adds the email's words (plan Risk 1), and those words now go in `catalogue/f01`, which `p6-f03-14` does not hold. B's `p6-f03-15` stays upstream (`p5-reorder-milestones-b-to-e` round 2: B before C before D before E).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `languages` is now `catalogue/f01`. Where a sentence above says `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f01-01-sign-in-tests` (no shared entry: the need above); `p6-f01-03-owner-is-admin` (`accounts`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given a well-formed address and the page's language, when a link is requested (`POST /api/auth/link`, plan
  §Accounts interface), then one `signInLink` email in that language (English or Hindi) is handed to `messaging.send`
  within the request and appears in the local log, with a link valid for 1 hour; the answer is `200 {status: 'sent'}`
  whether or not the address has an account (known-issues-f01 m4; plan Risk 5); a malformed address gets
  `400 malformed-email` and nothing is sent (known-issues-f01 m8); `{resendOf: <reference>}` instead of an address sends
  a new link to the address its record holds, or gets `400 resend-unknown` once its address is blanked, 24 hours after issue (plan Risks 16, 17); no
  limit or bot check is applied here (the request's `captchaToken` and the bot-check port are accepted and ignored):
  `p6-f01-05` adds L1-L3 and counts a resend against L2.
- [ ] AC2 — Given that link opened within the hour, then a database session starts for the account with that address,
  made at first use with the request's language (feature-01 AC3, D4) and `UserSignedUp` published once; an address that
  already has a Google account reaches it, and Google signing in with an email-link account's address reaches that
  account; no second account either way (feature-01 AC9).
- [ ] AC3 — Given a link opened after its hour, a second time, or with an unknown token, then it is refused as `expired`,
  `used` or `invalid` by `accounts`' own record before Better Auth sees the token, and nothing else changes. The record
  holds the token's hash, kind, issue time, used or voided time, and the address, language and return path the link was
  asked with. At issue, in the same `db.tx`, it enqueues `accounts.links` `{recordId}` for 24 hours on (key
  `<recordId>:blank`); the queue's handler, exported for `p6-f01-06` to register, blanks the address, language and
  return path and keeps the rest, so a link opened after 24 hours is still refused `expired` or `used`, never
  `invalid`; past 24 hours by the clock those fields are never read, even if the entry has not run. `expired` and
  `used` redirect with the record's unguessable `resend` reference, never the address or the token; `invalid` with none. Two opens of one link at once
  give one session (feature-01 AC13; ADR 0007 Decision 4; plan Risks 16, 17).
- [ ] AC4 — Given the email provider refuses or times out, then the send goes to `messaging.signin` (sign-in kinds only,
  ADR 0002's settings for that queue) and is retried until sent or until its link's hour ends, when the entry and its
  `messaging_queued` row are dropped unsent and its address deleted; an entry found past its hour on the first run after
  the worker was down is dropped the same way, never sent (adr known-issues §5 finding 3). Registering the queue in the
  worker entry is `p6-f01-06`'s.
- [ ] AC5 — Given `languages`, then `signInLink`'s subject and body exist in English and Hindi with the link as a
  parameter, and a test fails a sign-in kind with no wording; `p6-f01-01`'s AC1 and AC3 groups pass unchanged, a link's
  hour and the record's 24 hours measured by the clock `accounts` is given (`p6-f01-01` AC5).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Per-card-kind gates (**Code — an implementation card**) | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-01-accounts.md` §Phase table, §Accounts interface, §Risks rows 1, 5, 16, 17 | where this card sits; the shapes; `accounts.links` |
| `projects/ebook-generator/specs/features/feature-01-accounts.md` §Acceptance criteria (AC3, AC9, AC13) | the behaviour |
| `projects/ebook-generator/adr/0007-sign-in.md` §Decision (items 3, 4), §What this means for p4-18, §Spec fit (rows AC8-AC13, AC9-AC10) | the one-time record, the kinds sent |
| `projects/ebook-generator/adr/0008-email-and-sms.md` §Decision (items 1, 4, 5, 6) | the port, the sign-in queue, failure |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Queues, capacity and the scheduler (row `messaging.signin`; `accounts.links`' settings are plan Risk 17's) | the queues' settings |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `messaging`, `accounts`, `languages`), §Allowed calls | interfaces |
| `projects/ebook-generator/board/done/p6-f03-09-notify-by-email-and-in-app.md` §Acceptance criteria | the `messaging` and local log this card extends |
| `projects/ebook-generator/board/done/p6-f01-01-sign-in-tests.md` §Acceptance criteria and its handoff log | the suite and its command |
| `projects/ebook-generator/specs/features/known-issues-f01.md` whole | by the rule (its header names `accounts`); m4 and m8 are AC1, every other entry is accounted in the plan; §7 (`.f2-link-reason-after-24h` round 1) findings 1, 3 and 5: who defines `accounts.links`, its handler and table shape, which clock `runAt` uses |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 (and its round 2 finding 1) | by the rule (tagged `accounts`, `languages`); accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0002 fix card .f1-retention-sweep, round 1, findings 1-6 | by the rule (tagged `messaging`); finding 3 is AC4 |

Known-issues lists by the rule for `accounts`, `messaging`, `languages` (re-run 2026-12-29): the four above.

## Out of scope

- Limits and the bot check on link requests → `p6-f01-05`. The screens and the route file → `p6-f01-06`, `-07`.
- Verification and reset links, codes by text → feature 01's later part. Amazon SES → when the owner gives the account (ADR 0008).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code; HANDOFF
  §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: written by `p5-07-plan-f01-accounts` (plan `plans/feature-01-accounts.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: Files to load row for `known-issues-f01.md` names §7 (`.f2-link-reason-after-24h` round 1, findings 1-6), a loading edit delegated by the coordinator.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names these 2 upstream cards in `board/done/`, not `board/todo/` (`p6-f01-01`, `p6-f03-09`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): re-cut into `p5-reorder-milestones-b-to-e`'s `modules:` (round 2): depends_on `p6-f03-15` (B) → `p6-f03-14` (C's card before it on `languages`). Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `languages` → `catalogue/f01`. depends_on: − `p6-f03-14-ready-notice` (README §Edge list, ADR 0013); + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
