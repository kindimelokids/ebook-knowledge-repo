---
id: p6-f01-03-owner-is-admin
title: "The owner's configured address is the admin; nobody else becomes admin by any request"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/accounts]
depends_on: [p6-f01-02-google-sign-in]
milestone: M3
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f01-03-owner-is-admin — The owner's configured address is the admin; nobody else becomes admin by any request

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

The owner, signed in with the address set as the owner's in the app's configuration, is recognised as the admin by
`accounts.isAdmin(userId)`; every other account is not, and nothing a user sends can change that (SPEC §Users and roles:
the admin is the owner; plan Risk 4). Feature 11's admin screens guard on it later.

## Why these dependencies

`p6-f01-02-google-sign-in` makes real accounts with verified addresses, which this card compares, and holds `accounts`
before it.

## Acceptance criteria

- [ ] AC1 — Given an owner address set in the configuration, when the account whose verified address equals it (compared
  without regard to letter case) is checked, then `isAdmin` is true; for every other account, and for a user id that
  does not exist, it is false.
- [ ] AC2 — Given the configuration changes the owner address, when `isAdmin` is next asked, then the answer follows the
  new address: no admin mark is stored anywhere, so no table row, profile field, sign-up or sign-in request can make an
  account admin (a test sends such a request and finds `isAdmin` still false).
- [ ] AC3 — Given no owner address is set, then nobody is admin, and in any mode but local, start-up refuses to run
  without one, tested.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Per-card-kind gates (**Code — an implementation card**) | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-01-accounts.md` §Phase table, §Accounts interface (row `isAdmin`), §Risks row 4 | the rule chosen |
| `projects/ebook-generator/specs/SPEC.md` §Users and roles | the admin is the owner |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `accounts`, `admin`) | who calls `isAdmin` |
| `projects/ebook-generator/specs/features/known-issues-f01.md` whole | by the rule (its header names `accounts`); every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 (and its round 2 finding 1) | by the rule (tagged `accounts`); accounted in the plan |

Known-issues lists by the rule for `accounts` (re-run 2026-12-29): the two above.

## Out of scope

- Admin screens and actions, and the admin gate screen B10 → feature 11 (`p5-09`).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code; HANDOFF
  §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: written by `p5-07-plan-f01-accounts` (plan `plans/feature-01-accounts.md`). Not claimed.
