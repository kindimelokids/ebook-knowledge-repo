---
id: p6-f04-01-dated-disclaimer-wording.m2-gathered
title: "Draft-wording start-up guard, leap second, AC8 window recorded, draftsInForce boundary test, pre-flight figure"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/content-policy, ebook-app/src/instrumentation.ts, ebook-app/test/content-policy-disclaimer.test.ts, ebook-app/test/instrumentation.test.ts, ebook-app/test/startup-refusal.test.ts]
depends_on: [p6-f04-01-dated-disclaimer-wording.m1-gathered, p6-f02-05a-order-draft-kept.f1-language-cas-proven]
milestone: M1
repo: ebook-app
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-2f0ca3a9
claimed_at: 2026-12-29T22:19:48+0530
branch: card/p6-f04-01-dated-disclaimer-wording.m2-gathered
---

# p6-f04-01-dated-disclaimer-wording.m2-gathered — Draft-wording start-up guard and pins

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p6-f04-01-dated-disclaimer-wording.m1-gathered` round 1 (PASS, 2026-12-29, `reviewer-code` Opus 5.5 at `high`): findings 1, 3, 4, 5 and 6, each row word for word (the verdict is on that card's `## Review`). Finding 2's map part goes to `p6-f02-map-sync-2` AC4 and its owner part to the HANDOFF owner line. Models: implementer Sonnet 5.5 at `medium`, reviewer `reviewer-code` Opus 5.5 at `high`.

## Acceptance criteria

- [ ] AC1 — Round 1 finding 1 (Medium), word for word, with the coordinator's decision of 2026-12-29 (owner-delegated, recommended option). Done when, at app start-up (`src/instrumentation.ts` `register`), `draftsInForce(now)` is called; in local and dev mode it prints one loud warning naming each draft in force, and when the production flag is set it refuses to start, naming them. The existing convention is `APP_MODE` (`refuseUnlessLocal` in `accounts/adapters/stand-in.ts` refuses any mode but `local`); the implementer checks what "production" means there and uses the same env, without adding a new variable if it can be avoided. Local work is never blocked, and launch cannot ship drafts. Tests: warning in local, refusal in production, silence once every wording in force is approved.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/content-policy/index.ts:128-138 (`draftsInForce`); card AC1 row | AC1's guard is built but nothing uses it. `draftsInForce` has no caller in `src/`. The card says start-up or B20 "must call it", but no card in `todo/` names `draftsInForce`, and no HANDOFF line does either. `status` is now read, but only when someone asks. | Finding 3's failure is unchanged. If launch goes ahead with the HANDOFF owner item missed, every medical, legal or financial book ships the draft wording, and no code check fails. |

- [ ] AC2 — Round 1 finding 3 (Low), word for word. Done when `disclaimer` and `setDisclaimer` accept `23:59:60` UTC (as `schema-check.ts` does), or the test name stops claiming "every" and the card records the limit.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Low | src/modules/content-policy/index.ts:75; test/content-policy-disclaimer.test.ts:112 (AC4 test name) | AC4 asks that every RFC 3339 date-time the schema allows is accepted, and the test name claims "every RFC 3339 date-time is accepted". Leap seconds are not: `instant` refuses `second > 59`, but the project's own checker (`ai-text/schema-check.ts:197-206`) accepts `23:59:60` UTC. | `disclaimer('medical','en','2016-12-31T23:59:60Z')` (and the lowercase form) returns `{error:'invalid-input', field:'at'}` for a schema-valid `orderedAt`. `orders` writes `toISOString()`, so real data never holds this value. |

- [ ] AC3 — Round 1 finding 4 (Low), word for word. Done when the card records that the check-to-commit window of round-2 finding 2 is accepted (very unlikely) and that the B20 await-then-refuse case is carried to the B20 admin screen card (name it), or a fix closes it.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Low | card AC table, AC8 row ("yes") | Round-2 finding 2's failure was the window between the check and the commit, plus the B20 caller that awaits before calling and then gets `invalid-input`. That finding itself says "Reading the clock once would not close it." The card marks AC8 met because `now()` is now read once. The window is unchanged, and the card does not record it as accepted. | A later reader takes AC8 as resolved. The B20 await-then-refuse case is carried nowhere. |

- [ ] AC4 — Round 1 finding 5 (Low), word for word. Done when a test calls `draftsInForce(T)` at the exact instant an approved wording takes effect and sees it agree with `disclaimer(kind, lang, T)`; the `<` mutant then fails.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Low | src/modules/content-policy/index.ts:133 (`effective_from <= $1`) | No test covers `draftsInForce` at the exact instant a wording takes effect: the mutant `<` survives all 20 content-policy tests. | Under that mutant, `draftsInForce(T)` at an approval instant T still lists the draft, while `disclaimer(kind, lang, T)` returns the approved wording. The two disagree and no test fails. The current code is correct. |

- [ ] AC5 — Round 1 finding 6 (Low), word for word. Done when the parent card's pre-flight figure reads "5 of 15 failing", or this card records the correction.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Low | card Pre-flight ("151 tests, 7 failing before the code") | The number is wrong. At 1ec084f (only the test file changed) the disclaimer file fails 5 of 15 tests (the AC1, AC2, AC3, AC4 and AC8 (m1) tests), and no other file changed. AC7 passes on the old code, which is right for a regression guard. | A stated figure does not match a re-run (pre-flight's "re-run every number"). |

- [ ] AC6 — Coordinator edit 2026-12-29 (from `p6-f02-map-sync-2` round 1 finding 3). The worker process needs the same guard, but no worker entry exists in the app yet. Done when the start-up check is one exported `content-policy` function (for example `guardDraftsAtStart({mode, now})`) that `register` calls, with tests, so the card that creates the worker entry calls the same function; the card records which card that is (grep the board for the worker entry) and adds a dated note to that card's handoff log.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f04-01-dated-disclaimer-wording.m1-gathered.md` §Review | the verdict these rows come from |
| `ebook-app/src/modules/content-policy/index.ts` | `draftsInForce`, `instant` |
| `ebook-app/src/instrumentation.ts` | start-up |
| `ebook-app/src/modules/accounts/adapters/stand-in.ts` | the `APP_MODE` convention |
| `ebook-app/test/content-policy-disclaimer.test.ts` | tests to extend |

## Out of scope

- Any module but `content-policy` and `instrumentation.ts`. The wording text and the legal sentence (owner's).

## Pre-flight

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 implementer: seeded at the closure of `p6-f04-01-dated-disclaimer-wording.m1-gathered`. Not claimed.
- 2026-12-29 coordinator: added AC6 (worker-process half of the start-up guard, from `p6-f02-map-sync-2` round 1 finding 3).
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (planner, `p6-f02-recut-05`): now depends on `p6-f02-05a-order-draft-kept`. AC1 calls `draftsInForce` in `register`, which needs `db.connect` and `content-policy`'s `setup()` there first; on master `register` connects nothing (it only refuses the stand-in). 05a adds the connect and every module's `setup()` to `register` (its AC5); this card calls the check after them. It holds `content-policy` as `p6-f02-05b-refused-topics-read` does, and `ebook-app/test` as most open code cards do: `claim.sh` keeps them apart. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (planner, `p6-f02-recut-05` round 1 fixes): 05a's start-up AC is now AC4: under `APP_MODE=local` with no `DATABASE_URL` it starts `embedded-postgres` (ADR 0002 D1, D6), so AC1's "local work is never blocked" holds: `register` reaches `draftsInForce` in local mode without any setting, and only a mode other than local without `DATABASE_URL` is refused, before this card's check. `register` closes its pool after the four `setup()` calls: put the check before that `db.close()`. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: claimed.
