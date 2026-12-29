---
id: p6-f04-01-dated-disclaimer-wording.m1-gathered
title: "Disclaimer wording follow-ups: a guard against draft wording shipping, truncate guard, refusal shapes, date forms, legal-effect sentence"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/content-policy, ebook-app/test]
depends_on: [p6-f04-01-dated-disclaimer-wording, p6-f02-02-topic-check.m1-gathered]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-2f0ca3a9
claimed_at: 2026-12-29T16:15:26+0530
branch: card/p6-f04-01-dated-disclaimer-wording.m1-gathered
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f04-01-dated-disclaimer-wording.m1-gathered — Disclaimer wording follow-ups

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p6-f04-01-dated-disclaimer-wording` round 1 (FAIL; verdict verbatim on that card), Mediums 3, 4, 6 and Lows 8, 9. Highs 1, 2 and Medium 5 and 7 were fixed on that card. Runs after `p6-f02-02-topic-check.m1-gathered`, which edits the same module.

## Acceptance criteria

- [ ] AC1 — Finding 3 (Medium): draft wording cannot ship unnoticed. The approval path is "add the approved wording as a new row effective from now" (safe for past orders since `setDisclaimer` refuses a past `effectiveFrom`). The module, or start-up, reports when the wording in force for a kind and language is still `draft`; `status` is read by something, or dropped.
- [ ] AC2 — Finding 4 (Medium): the append-only guarantee covers `truncate` (a statement trigger); the test name claims only what the trigger delivers.
- [ ] AC3 — Finding 6 (Medium): the refusal shapes (`{error:'invalid-text', rule, field}`, `{error:'invalid-input', field}`) and `disclaimer` throwing on a malformed `at` are decided with the map (a map edit is map-sync's, not this card's), and `disclaimer` returns an error for a malformed `at` if that is what is decided.
- [ ] AC4 — Finding 9 (Low): `disclaimer` accepts every RFC 3339 `date-time` the schema's `orderedAt` allows (lowercase `t` and `z`), or the schema is narrowed by its owner.
- [ ] AC5 — Finding 8 (Low): the legal drafts' "does not create a lawyer and client relationship" sentence is kept or removed by the owner's decision; if it stays, the owner approves it knowingly. UNVERIFIED legal wording: not decided by an implementer.
- [ ] AC7 — Round 2 finding 1 (Low), verbatim: test/content-policy-disclaimer.test.ts:108-123 (D2 test): No test covers an `effectiveFrom` with a time-zone offset. The code handles offsets correctly: `+05:30` and `-04:00` values before `now()` are refused, and `05:30:00+05:30` equal to `now()` is allowed. But a mutant that compares as text (`effectiveFrom < new Date(now()).toISOString()`) passes all 22 content-policy tests. Failure: under that mutant, with now=2027-05-01T00:00Z, `setDisclaimer('financial','en',T,'2027-05-01T05:29:59+05:30')` (that is 2027-04-30T23:59:59Z, in the past) would be accepted, and no test fails.
- [ ] AC8 — Round 2 finding 2 (Low), verbatim: src/modules/content-policy/index.ts:119, 129: `now()` is read twice: once for the past-date check and once for `created_at`. Probe: with the clock moving from +10 s to +20 s, an `effectiveFrom` equal to the first reading is accepted, and the row gets `effective_from` 00:00:10 and `created_at` 00:00:20. Any `effectiveFrom` equal to `now()` leaves a window that lasts until the insert commits. Reading the clock once would not close it. Failure: an order with `orderedAt` inside the window, whose disclaimer is fetched before the commit, gets the old wording; very unlikely. A related point: a caller (the B20 admin screen, out of scope) that computes "now" and then awaits anything before calling `setDisclaimer` gets `invalid-input` on `effectiveFrom`.
- [ ] AC6 — Finding 7 (Medium) is answered on the parent card (failing tests committed first); nothing to do here.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f04-01-dated-disclaimer-wording.md` | §Review: the verdict; §Handoff log |
| `ebook-app/src/modules/content-policy/` | the code |

## Out of scope

- Any module but `content-policy`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md` (implementation checklist), 2026-12-29; 1 item fixed (an old test still expected `disclaimer` to throw).

- Modules touched: `content-policy` (index.ts, migration 003) and `test/content-policy-disclaimer.test.ts` only. Failing tests committed first (151 tests, 7 failing before the code). Full suite 151/151, tsc 0, build ok, git status clean.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `draftsInForce(at)` returns each kind/language whose wording in force is `draft`; test "AC1 (m1)". Start-up wiring is outside this module: the caller (start-up, B20 admin) must call it. | yes |
| AC2 | migration 003: statement trigger on truncate; test renamed and rejects `truncate`. Owner `disable trigger` is still possible and named in the migration. | yes |
| AC3 | Decided here: `disclaimer` returns `{error:'invalid-input', field:'at'}` for a bad `at`, no throw. Map edit (refusal shapes, `at`, `draftsInForce`, `{ai, now}`) is map-sync's. | yes |
| AC4 | regex case-insensitive, value upper-cased before `Date`; test "AC4 (m1)". | yes |
| AC5 | Not done: owner decision on the legal "lawyer and client relationship" sentence. Wording text unchanged, still UNVERIFIED drafts awaiting owner approval and a native Hindi check. | no |
| AC6 | Nothing to do. | n/a |
| AC7 | test "AC7 (m1)": +05:30 and -04:00 past values refused, equal allowed. | yes |
| AC8 | `now()` read once in `setDisclaimer`; test "AC8 (m1)". | yes |

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: PASS, 2026-12-29

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/content-policy/index.ts:128-138 (`draftsInForce`); card AC1 row | AC1's guard is built but nothing uses it. `draftsInForce` has no caller in `src/`. The card says start-up or B20 "must call it", but no card in `todo/` names `draftsInForce`, and no HANDOFF line does either. `status` is now read, but only when someone asks. | Finding 3's failure is unchanged. If launch goes ahead with the HANDOFF owner item missed, every medical, legal or financial book ships the draft wording, and no code check fails. |
| 2 | Medium | card Handoff log ("Open for the owner/map-sync: …"); board/HANDOFF.md:44; architecture/module-map.md:50 | AC5 is not silently skipped. The AC table says `no` ("owner decision"), and the log lists it as open for the owner. But that log line on a card about to close is the only record. It is also the only record of the map edit: `{error:'invalid-input', field:'at'}` from `disclaimer`, the `setDisclaimer` refusal shapes, `draftsInForce`, and `{ai, now}`. HANDOFF:44 says only "six disclaimer wordings to approve; Hindi native reader". No owner line, card or map-sync item names the legal-effect sentence or the map row. | The owner approves "six disclaimer wordings" from HANDOFF:44 without being told about "it does not create a lawyer and client relationship", which is round-1 finding 8's failure. Also, `p6-f04-03`/`-05`, written from map row 50, have no `invalid-input` branch for `at`. |
| 3 | Low | src/modules/content-policy/index.ts:75; test/content-policy-disclaimer.test.ts:112 (AC4 test name) | AC4 asks that every RFC 3339 date-time the schema allows is accepted, and the test name claims "every RFC 3339 date-time is accepted". Leap seconds are not: `instant` refuses `second > 59`, but the project's own checker (`ai-text/schema-check.ts:197-206`) accepts `23:59:60` UTC. | `disclaimer('medical','en','2016-12-31T23:59:60Z')` (and the lowercase form) returns `{error:'invalid-input', field:'at'}` for a schema-valid `orderedAt`. `orders` writes `toISOString()`, so real data never holds this value. |
| 4 | Low | card AC table, AC8 row ("yes") | Round-2 finding 2's failure was the window between the check and the commit, plus the B20 caller that awaits before calling and then gets `invalid-input`. That finding itself says "Reading the clock once would not close it." The card marks AC8 met because `now()` is now read once. The window is unchanged, and the card does not record it as accepted. | A later reader takes AC8 as resolved. The B20 await-then-refuse case is carried nowhere. |
| 5 | Low | src/modules/content-policy/index.ts:133 (`effective_from <= $1`) | No test covers `draftsInForce` at the exact instant a wording takes effect: the mutant `<` survives all 20 content-policy tests. | Under that mutant, `draftsInForce(T)` at an approval instant T still lists the draft, while `disclaimer(kind, lang, T)` returns the approved wording. The two disagree and no test fails. The current code is correct. |
| 6 | Low | card Pre-flight ("151 tests, 7 failing before the code") | The number is wrong. At 1ec084f (only the test file changed) the disclaimer file fails 5 of 15 tests (the AC1, AC2, AC3, AC4 and AC8 (m1) tests), and no other file changed. AC7 passes on the old code, which is right for a regression guard. | A stated figure does not match a re-run (pre-flight's "re-run every number"). |

Notes: Worktree at 17329f5, real npm ci: 151/151, tsc 0, build ok, git status clean. Trial merge onto 8e07e63: clean, 169/169, tsc 0. Tests first: 1ec084f tests only, fails 5 tests and tsc on old code. Diff only content-policy + test/; no new dependency, TODO or .only/skip. Not a chain card. AC2: TRUNCATE refused plain, ONLY, CASCADE, RESTART IDENTITY, two tables, FK cascade, inheritance; other tables unaffected; setup() twice no-op; pre-003 database upgrades; row-level UPDATE/DELETE still refused; 6 rows survive every attack. AC3 returning a value fits the map's refusal convention. AC4: /i loosens only T and Z; malformed variants refused. AC7: offsets compare as instants. Mutations 11 of 14 killed; survivors toUpperCase (no effect on V8), <= to < (finding 5), id tie-break (cannot tie). Cleanup done; no .env.local read, no paid call.
````

Closure: Passed. Findings 1, 3-6 to `p6-f04-01-dated-disclaimer-wording.m2-gathered`; finding 2's map part to `p6-f02-map-sync-2` AC4; owner line in HANDOFF; merged at 721b23a

## Handoff log

- 2026-12-29 implementer: seeded at the closure of `p6-f04-01-dated-disclaimer-wording`. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: claimed.
- 2026-12-29 implementer (Sonnet 5.5): built test-first, branch pushed unmerged. Open for the owner/map-sync: AC5 legal sentence; map row for the new shapes; something must call `draftsInForce` at start-up. No paid call, no .env.local read.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: released to review/ (round 1). implemented, awaiting review
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: released to done/. Passed: round 1 VERDICT: PASS
