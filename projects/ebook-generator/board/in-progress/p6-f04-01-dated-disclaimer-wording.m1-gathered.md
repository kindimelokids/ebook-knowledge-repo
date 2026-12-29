---
id: p6-f04-01-dated-disclaimer-wording.m1-gathered
title: "Disclaimer wording follow-ups: a guard against draft wording shipping, truncate guard, refusal shapes, date forms, legal-effect sentence"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/content-policy, ebook-app/test]
depends_on: [p6-f04-01-dated-disclaimer-wording, p6-f02-02-topic-check.m1-gathered]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-2f0ca3a9
claimed_at: 2026-12-29T16:15:26+0530
branch: card/p6-f04-01-dated-disclaimer-wording.m1-gathered
created: 2026-12-29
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

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 implementer: seeded at the closure of `p6-f04-01-dated-disclaimer-wording`. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: claimed.
