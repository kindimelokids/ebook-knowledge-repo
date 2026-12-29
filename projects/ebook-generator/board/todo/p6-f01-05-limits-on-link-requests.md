---
id: p6-f01-05-limits-on-link-requests
title: "Sign-in link requests pass a bot check and per-address and per-requester limits, even all at once"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/accounts]
depends_on: [p6-f01-04-email-link-sign-in]
milestone: M3
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f01-05-limits-on-link-requests — Sign-in link requests pass a bot check and per-address and per-requester limits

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

Nobody can use the link request to flood an address or the mail sender: every request passes a bot check (L1, a local
stand-in until Turnstile, plan Risk 7) and the counts L2 (per address and requester) and L3 (per requester, new
addresses only) of ADR 0007 §Limits, kept in the database so that requests arriving together cannot pass a limit
together. A refusal names its limit and when it lifts. ADR 0007: no link route without L1, so this card comes before the
route goes live in `p6-f01-06`.

## Why these dependencies

`p6-f01-04-email-link-sign-in` makes the link request this card limits, and holds `accounts` before it.

## Acceptance criteria

- [ ] AC1 — Given a link request whose bot-check token fails, when it arrives, then it gets `403 bot-check` and nothing is
  sent or counted; the local stand-in verifier passes every token, is chosen only by a local setting, and refuses to
  start in any mode but local, tested (ADR 0007 L1; plan Risk 7).
- [ ] AC2 — Given one address and one requester (an IP address past L1), when a second request comes within a minute or
  a fourth within a day (a resend counts, whether by address or by `{resendOf}`, as a request for its record's
  address: plan §Accounts interface), then it gets `429 {error: 'limit', limit: 'L2', retryAt}` and nothing is
  sent; a different requester for the same address is still served (ADR 0007 L2).
- [ ] AC3 — Given one requester, when it asks for an eleventh address with no account within an hour, then it gets
  `429 limit L3` with `retryAt`; requests for addresses that have an account are never counted or stopped by L3 (ADR
  0007 L3).
- [ ] AC4 — Given 100 concurrent requests from one requester for one address, then exactly one email is sent: each check
  and its count are one conditional update in one `db.tx` (ADR 0007 §Limits), and `accounts_rate_limits` holds counts
  and keys only, never an address in clear (module map row `accounts`: counts only).
- [ ] AC5 — Given `p6-f01-01`'s AC4 group (the limits, a resend by reference included), then it passes unchanged, and
  the full suite passes, its AC1-AC3 groups unchanged too (01's group rule keeps them inside L1-L3 and passes the bot
  check outside the AC4 group).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Per-card-kind gates (**Code — an implementation card**) | the gate |
| `factory/standards/design-principles.md` §Tests first, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-01-accounts.md` §Accounts interface (row `POST /api/auth/link`), §Risks row 7 | the refusals' shapes; the stand-in |
| `projects/ebook-generator/adr/0007-sign-in.md` §Limits on sending codes (the paragraph above the first table; rows L1, L2, L3), §Consequences (Constraints this imposes) | the limits and their storage |
| `projects/ebook-generator/architecture/module-map.md` §Modules (row `accounts`, its owned `accounts_rate_limits`) | what the table may hold |
| `projects/ebook-generator/board/done/p6-f01-01-sign-in-tests.md` §Acceptance criteria (AC4) and its handoff log | the suite and its command |
| `projects/ebook-generator/specs/features/known-issues-f01.md` whole | by the rule (its header names `accounts`); every entry is accounted in the plan; §6 (`.f1-resend-not-counted-yet` round 2) finding 3 is this card's: read 01's group rule and AC5's set clock too |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 (and its round 2 finding 1) | by the rule (tagged `accounts`); accounted in the plan |

Known-issues lists by the rule for `accounts` (re-run 2026-12-29): the two above.

## Out of scope

- The refusal's words on screen → `p6-f01-07`. Cloudflare Turnstile → when the owner gives the account (plan Risk 7).
- L4-L7 (texts' money pools) and L5 (per number) → feature 01's phone part.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code; HANDOFF
  §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: written by `p5-07-plan-f01-accounts` (plan `plans/feature-01-accounts.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: Files to load row for `known-issues-f01.md` names §6 (`.f1-resend-not-counted-yet` round 2, findings 1-3), a loading edit delegated by the coordinator.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f01-01`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
